import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The parts of the app that are not Dart packages, which Flutter lists by itself.
///
/// Every file starts with the name of the part. The second value is a licence that follows its text.
const _parts = <(String, String?)>[
  ('tabiya', 'gpl-3'),
  ('stockfish', null),
  ('lc0', null),
  ('maia', null),
  ('syzygy', null),
  ('lichess', null),
  ('pieces-gpl', null),
  ('pieces-chessnut', 'apache-2'),
  ('pieces-fantasy', null),
  ('pieces-rhosgfx', null),
  ('barlow', null),
];

/// Adds them to the list the About page opens. To be called before Flutter starts, so that the app's
/// own licence comes first.
void registerLicences() => LicenseRegistry.addLicense(() async* {
  for (final (part, licence) in _parts) {
    final text = await _read(part);
    final end = text.indexOf('\n');
    yield LicenseEntryWithLineBreaks([
      text.substring(0, end),
    ], [text.substring(end).trim(), if (licence != null) await _read(licence)].join('\n\n'));
  }
});

Future<String> _read(String name) =>
    rootBundle.loadString('assets/licences/$name.txt', cache: false);
