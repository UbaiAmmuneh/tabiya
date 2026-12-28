import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

/// Colours of the printed map: paper, ink, and a flat colour for every line.
@immutable
class MapColors extends ThemeExtension<MapColors> {
  const MapColors({
    required this.paper,
    required this.panel,
    required this.ink,
    required this.inkSoft,
    required this.rule,
    required this.right,
    required this.wrong,
    required this.note,
  });

  static const light = MapColors(
    paper: Color(0xFFFFFFFF),
    panel: Color(0xFFEDF1F5),
    ink: Color(0xFF16293D),
    inkSoft: Color(0xFF52667A),
    rule: Color(0xFFCBD5DF),
    right: Color(0xFF14764A),
    wrong: Color(0xFFB3261E),
    note: Color(0xFF7A5200),
  );

  static const dark = MapColors(
    paper: Color(0xFF13212F),
    panel: Color(0xFF1D3042),
    ink: Color(0xFFF1F5F9),
    inkSoft: Color(0xFFA9BACB),
    rule: Color(0xFF36495C),
    right: Color(0xFF6FD3A1),
    wrong: Color(0xFFFF9A91),
    note: Color(0xFFF2C063),
  );

  final Color paper;
  final Color panel;
  final Color ink;
  final Color inkSoft;
  final Color rule;
  final Color right;
  final Color wrong;

  /// For moves that are good but not the one being taught.
  final Color note;

  @override
  MapColors copyWith() => this;

  @override
  MapColors lerp(MapColors? other, double t) => t < 0.5 || other == null ? this : other;
}

/// The colour and code of an opening or a group of lessons, like a line on a transit map.
@immutable
class LineStyle {
  const LineStyle(this.code, this.color, {this.onColor = const Color(0xFFFFFFFF)});

  /// One or two letters, so lines can be told apart without seeing colour.
  final String code;
  final Color color;

  /// Text drawn on [color].
  final Color onColor;

  static const puzzles = LineStyle('Pu', Color(0xFFA62C6E));

  static const _ink = Color(0xFF16293D);
  static const _known = {
    'italian-game': LineStyle('It', Color(0xFFC62A35)),
    'ruy-lopez': LineStyle('Rl', Color(0xFF1C5FB8)),
    'queens-gambit': LineStyle('Qg', Color(0xFF17794A)),
    'london-system': LineStyle('Lo', Color(0xFF6B3FA8)),
    'open-games-black': LineStyle('E5', Color(0xFFF2B11C), onColor: _ink),
    'sicilian-najdorf': LineStyle('Na', Color(0xFFE8792B), onColor: _ink),
    'caro-kann': LineStyle('Ck', Color(0xFF0F7F86)),
    'queens-gambit-declined': LineStyle('Qd', Color(0xFF7C4A2D)),
    // The groups of lessons.
    'rules': LineStyle('Ru', Color(0xFF1C5FB8)),
    'first-skills': LineStyle('Fs', Color(0xFF17794A)),
    'tactics': LineStyle('Ta', Color(0xFFC62A35)),
    'mates': LineStyle('Ma', Color(0xFFF2B11C), onColor: _ink),
    'strategy': LineStyle('St', Color(0xFF6B3FA8)),
    'endgames': LineStyle('En', Color(0xFF0F7F86)),
    'calculation': LineStyle('Ca', Color(0xFFE8792B), onColor: _ink),
    'vision': LineStyle('Vi', Color(0xFF7C4A2D)),
  };

  /// The line of a course or of a group of lessons.
  static LineStyle of(String id) => _known[id] ?? const LineStyle('?', Color(0xFF52667A));
}

const _family = 'Barlow';

ThemeData buildTheme(Brightness brightness) {
  final colors = brightness == Brightness.light ? MapColors.light : MapColors.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: MapColors.light.ink,
    brightness: brightness,
    surface: colors.paper,
    onSurface: colors.ink,
    primary: colors.ink,
    onPrimary: colors.paper,
    error: colors.wrong,
    outlineVariant: colors.rule,
  );
  TextStyle style(double size, FontWeight weight, double height, {Color? color}) => TextStyle(
    fontFamily: _family,
    fontSize: size,
    fontWeight: weight,
    height: height,
    // Material's defaults add spacing meant for Roboto.
    letterSpacing: 0,
    color: color ?? colors.ink,
  );
  final text = TextTheme(
    headlineMedium: style(30, FontWeight.w700, 1.1),
    titleLarge: style(23, FontWeight.w600, 1.2),
    titleMedium: style(18, FontWeight.w600, 1.25),
    bodyLarge: style(17, FontWeight.w400, 1.4),
    bodyMedium: style(15, FontWeight.w400, 1.4, color: colors.inkSoft),
    labelLarge: style(17, FontWeight.w600, 1.2),
  );
  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: colors.paper,
    fontFamily: _family,
    textTheme: text,
    extensions: [colors],
    splashFactory: InkRipple.splashFactory,
    appBarTheme: AppBarTheme(
      backgroundColor: colors.paper,
      foregroundColor: colors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: text.titleMedium,
      systemOverlayStyle: brightness == Brightness.light
          ? SystemUiOverlayStyle.dark
          : SystemUiOverlayStyle.light,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: colors.paper,
      elevation: 0,
      indicatorColor: colors.panel,
      labelTextStyle: WidgetStatePropertyAll(style(13, FontWeight.w500, 1.2)),
    ),
  );
}

extension ThemeShortcuts on BuildContext {
  MapColors get colors => Theme.of(this).extension<MapColors>()!;
  TextTheme get text => Theme.of(this).textTheme;
  Strings get strings => Strings.of(this);
}

const _lightSquare = Color(0xFFDCE5ED);
const _darkSquare = Color(0xFF7D99B3);

/// The board: blue-grey, so that line-coloured arrows stand out on it.
const boardColors = ChessboardColorScheme(
  lightSquare: _lightSquare,
  darkSquare: _darkSquare,
  background: SolidColorChessboardBackground(lightSquare: _lightSquare, darkSquare: _darkSquare),
  whiteCoordBackground: SolidColorChessboardBackground(
    lightSquare: _lightSquare,
    darkSquare: _darkSquare,
    coordinates: true,
  ),
  blackCoordBackground: SolidColorChessboardBackground(
    lightSquare: _lightSquare,
    darkSquare: _darkSquare,
    coordinates: true,
    orientation: Side.black,
  ),
  lastMove: HighlightDetails(solidColor: Color(0x80F2C94C)),
  selected: HighlightDetails(solidColor: Color(0x9916794A)),
  validMoves: Color(0x5916293D),
  validPremoves: Color(0x59203085),
);
