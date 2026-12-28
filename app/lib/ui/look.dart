import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/providers.dart';

/// The colours a board can have. All leave arrows and marks easy to see.
enum BoardColors {
  slate(Color(0xFFDCE5ED), Color(0xFF7D99B3)),
  green(Color(0xFFEDEFDF), Color(0xFF7B9A6B)),
  wood(Color(0xFFF0DDBE), Color(0xFFB98A62)),
  grey(Color(0xFFE6E6E6), Color(0xFF9B9B9B));

  const BoardColors(this.light, this.dark);

  final Color light;
  final Color dark;

  ChessboardColorScheme get scheme => ChessboardColorScheme(
    lightSquare: light,
    darkSquare: dark,
    background: SolidColorChessboardBackground(lightSquare: light, darkSquare: dark),
    whiteCoordBackground: SolidColorChessboardBackground(
      lightSquare: light,
      darkSquare: dark,
      coordinates: true,
    ),
    blackCoordBackground: SolidColorChessboardBackground(
      lightSquare: light,
      darkSquare: dark,
      coordinates: true,
      orientation: Side.black,
    ),
    lastMove: const HighlightDetails(solidColor: Color(0x80F2C94C)),
    selected: const HighlightDetails(solidColor: Color(0x9916794A)),
    validMoves: const Color(0x5916293D),
    validPremoves: const Color(0x59203085),
  );
}

/// The piece sets that come with the app.
enum PieceLook {
  cburnett(PieceSet.cburnettAssets),
  merida(PieceSet.meridaAssets),
  chessnut(PieceSet.chessnutAssets),
  rhosgfx(PieceSet.rhosgfxAssets),
  fantasy(PieceSet.fantasyAssets);

  const PieceLook(this.assets);

  final PieceAssets assets;
}

/// How fast a piece slides to its square.
enum MoveSpeed {
  still(Duration.zero),
  fast(Duration(milliseconds: 110)),
  normal(Duration(milliseconds: 220)),
  slow(Duration(milliseconds: 450));

  const MoveSpeed(this.time);

  final Duration time;
}

/// How the app looks, sounds and feels to this learner.
@immutable
class Look {
  const Look({
    this.board = BoardColors.slate,
    this.pieces = PieceLook.cburnett,
    this.showsCoordinates = true,
    this.speed = MoveSpeed.normal,
    this.hasSounds = true,
    this.vibrates = true,
    this.typesMoves = false,
    this.theme = ThemeMode.system,
  });

  factory Look.from(Map<String, String> saved) {
    T choice<T extends Enum>(String name, List<T> values, T usual) =>
        values.where((value) => value.name == saved['$prefix$name']).firstOrNull ?? usual;
    bool flag(String name, {required bool usual}) => switch (saved['$prefix$name']) {
      'true' => true,
      'false' => false,
      _ => usual,
    };
    return Look(
      board: choice('board', BoardColors.values, BoardColors.slate),
      pieces: choice('pieces', PieceLook.values, PieceLook.cburnett),
      showsCoordinates: flag('coordinates', usual: true),
      speed: choice('speed', MoveSpeed.values, MoveSpeed.normal),
      hasSounds: flag('sounds', usual: true),
      vibrates: flag('vibrates', usual: true),
      typesMoves: flag('types', usual: false),
      theme: choice('theme', ThemeMode.values, ThemeMode.system),
    );
  }

  /// Stands before the name of each of these settings in the database.
  static const prefix = 'look.';

  final BoardColors board;
  final PieceLook pieces;
  final bool showsCoordinates;
  final MoveSpeed speed;
  final bool hasSounds;
  final bool vibrates;

  /// Whether boards offer to type a move. With a screen reader they always do.
  final bool typesMoves;
  final ThemeMode theme;

  @override
  bool operator ==(Object other) =>
      other is Look &&
      other.board == board &&
      other.pieces == pieces &&
      other.showsCoordinates == showsCoordinates &&
      other.speed == speed &&
      other.hasSounds == hasSounds &&
      other.vibrates == vibrates &&
      other.typesMoves == typesMoves &&
      other.theme == theme;

  @override
  int get hashCode =>
      Object.hash(board, pieces, showsCoordinates, speed, hasSounds, vibrates, typesMoves, theme);
}

final lookProvider = Provider<Look>(
  (ref) => ref.watch(settingsProvider.select((settings) => settings.value?.look)) ?? const Look(),
);
