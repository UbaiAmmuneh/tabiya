import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../data/backup.dart';
import '../data/providers.dart';
import '../phone/documents.dart';
import '../phone/reminders.dart';
import '../ui/theme.dart';
import 'settings_screen.dart';

/// Keeps a copy of everything the learner has done, and brings it back.
class DataPage extends ConsumerStatefulWidget {
  const DataPage({super.key});

  @override
  ConsumerState<DataPage> createState() => _DataPageState();
}

class _DataPageState extends ConsumerState<DataPage> {
  bool _isBusy = false;

  /// One thing at a time, and a word about how it went.
  Future<void> _run(Future<String?> Function() work) async {
    setState(() => _isBusy = true);
    final messenger = ScaffoldMessenger.of(context);
    final strings = context.strings;
    String? said;
    try {
      said = await work();
    } on NoDatabase {
      said = strings.copyIsOther;
    } on BackupException catch (error) {
      said = switch (error.trouble) {
        BackupTrouble.other => strings.copyIsOther,
        BackupTrouble.damaged => strings.copyIsDamaged,
        BackupTrouble.newer => strings.copyIsNewer,
      };
    } on Object {
      // Full storage, or a place that cannot be written to or read from.
      said = strings.copyFailed;
    }
    if (said != null) messenger.showSnackBar(SnackBar(content: Text(said)));
    if (mounted) setState(() => _isBusy = false);
  }

  Future<String?> _save() async {
    final strings = context.strings;
    final store = ref.read(backupProvider);
    try {
      final file = await store.write(ref.read(clockProvider)());
      return await Documents.keep(file.path) ? strings.copySaved : null;
    } finally {
      await store.tidy();
    }
  }

  Future<String?> _restore() async {
    final strings = context.strings;
    final (store, reminders) = (ref.read(backupProvider), ref.read(remindersProvider));
    try {
      final path = await Documents.choose(folder: await store.folderToRead());
      if (path == null) return null;
      final backup = await store.check(path);
      if (!mounted) return null;
      final sure = await showDialog<bool>(
        context: context,
        builder: (dialog) => _Sure(backup, language: context.dateLanguage),
      );
      if (!(sure ?? false)) return null;
      await store.restore(backup);
    } finally {
      await store.tidy();
    }
    // Everything is back by now. A device that has trouble with reminders does not change that.
    await reminders.afterRestore().onError<Object>((_, _) {});
    return strings.copyRestored;
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    Widget action(IconData icon, String title, String about, Future<String?> Function() work) =>
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          enabled: !_isBusy,
          leading: Icon(icon, color: context.colors.ink),
          title: Text(title, style: context.text.titleMedium),
          subtitle: Text(about, style: context.text.bodyMedium),
          onTap: () => _run(work),
        );
    return SettingsPage(
      title: strings.yourData,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Text(
            // Android leaves the app out of its cloud backups, because the manifest says so.
            defaultTargetPlatform == TargetPlatform.iOS
                ? '${strings.yourDataAbout} ${strings.yourDataInBackup}'
                : strings.yourDataAbout,
            style: context.text.bodyLarge,
          ),
        ),
        action(Icons.save_alt, strings.saveCopy, strings.saveCopyAbout, _save),
        action(
          Icons.settings_backup_restore,
          strings.restoreCopy,
          strings.restoreCopyAbout,
          _restore,
        ),
      ],
    );
  }
}

/// Says what is in the copy and what happens to the rest.
class _Sure extends StatelessWidget {
  const _Sure(this.backup, {required this.language});

  final Backup backup;
  final String language;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final lastUsed = backup.lastUsed?.toLocal();
    return AlertDialog(
      backgroundColor: context.colors.paper,
      scrollable: true,
      title: Text(strings.restoreQuestion, style: context.text.titleLarge),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            strings.copyHolds(backup.lines, backup.lessons, backup.puzzles, backup.games),
            style: context.text.bodyLarge,
          ),
          if (lastUsed != null) ...[
            const SizedBox(height: 8),
            Text(
              strings.copyLastUsed(DateFormat.yMMMMd(language).format(lastUsed)),
              style: context.text.bodyLarge,
            ),
          ],
          const SizedBox(height: 8),
          Text(strings.restoreWarning, style: context.text.bodyLarge),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(strings.cancel)),
        TextButton(onPressed: () => Navigator.of(context).pop(true), child: Text(strings.replace)),
      ],
    );
  }
}
