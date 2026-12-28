import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/settings/licences.dart';

void main() {
  test('every part that is not a package has its licence in the app', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    LicenseRegistry.reset();
    registerLicences();
    final entries = {
      await for (final entry in LicenseRegistry.licenses)
        entry.packages.single: entry.paragraphs.map((p) => p.text).join('\n'),
    };
    expect(entries.keys, [
      'Tabiya',
      'Stockfish and its network',
      'Leela Chess Zero',
      'Maia Chess networks',
      'Syzygy endgame tables',
      'Lichess puzzles, openings and games',
      'Piece sets: Cburnett and Merida',
      'Piece set: Chessnut',
      'Piece set: Fantasy',
      'Piece set: RhosGFX',
      'Barlow typeface',
    ]);
    expect(entries['Tabiya'], contains('END OF TERMS AND CONDITIONS'));
    expect(entries['Piece set: Chessnut'], contains('Apache License'));
    expect(entries['Barlow typeface'], contains('SIL OPEN FONT LICENSE'));
    expect(entries.values, everyElement(isNot(isEmpty)));
  });

  test('the licence in the app is the one of the project', () {
    expect(
      File('assets/licences/gpl-3.txt').readAsStringSync(),
      File('../LICENSE').readAsStringSync(),
    );
  });

  test('every bundled piece set is named in a licence', () {
    final texts = [
      for (final file in Directory('assets/licences').listSync().whereType<File>())
        file.readAsStringSync().toLowerCase(),
    ].join();
    for (final set in Directory('../packages/chessground/assets/piece_sets').listSync()) {
      expect(texts, contains(set.uri.pathSegments.lastWhere((s) => s.isNotEmpty)));
    }
  });
}
