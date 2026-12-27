import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Unpacks engine data that has to exist as real files.
///
/// Engines are C++ code that opens files by path, and bundled assets are not files on Android.
class EngineFiles {
  EngineFiles({AssetBundle? bundle, Future<Directory> Function()? directory})
    : _bundle = bundle ?? rootBundle,
      _directory = directory ?? getApplicationSupportDirectory;

  final AssetBundle _bundle;
  final Future<Directory> Function() _directory;
  Future<String>? _tablebases;

  static const _root = 'assets/engines';

  /// The path of a Maia network.
  Future<String> network(String name) => _unpack('maia/$name');

  /// The folder holding the endgame tables.
  Future<String> tablebases() => _tablebases ??= () async {
    final manifest = await AssetManifest.loadFromAssetBundle(_bundle);
    final names = manifest.listAssets().where((a) => a.startsWith('$_root/syzygy/')).toList();
    late String path;
    for (final asset in names) {
      path = await _unpack(p.posix.relative(asset, from: _root));
    }
    return p.dirname(path);
  }();

  Future<String> _unpack(String name) async {
    final file = File(p.join((await _directory()).path, 'engines', name));
    final data = await _bundle.load('$_root/$name');
    // The size check replaces files from an older version or an interrupted copy.
    if (file.existsSync() && file.lengthSync() == data.lengthInBytes) return file.path;
    await file.parent.create(recursive: true);
    // Written under another name first, so a crash cannot leave half a file in place.
    final partial = File('${file.path}.part');
    await partial.writeAsBytes(Uint8List.sublistView(data), flush: true);
    await partial.rename(file.path);
    return file.path;
  }
}
