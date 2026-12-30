import 'dart:ui' show PlatformDispatcher;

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

  static const puzzles = LineStyle('Pu', _pink);

  static const _ink = Color(0xFF16293D);
  static const _red = Color(0xFFC62A35);
  static const _blue = Color(0xFF1C5FB8);
  static const _green = Color(0xFF17794A);
  static const _violet = Color(0xFF6B3FA8);
  static const _yellow = Color(0xFFF2B11C);
  static const _orange = Color(0xFFE8792B);
  static const _teal = Color(0xFF0F7F86);
  static const _brown = Color(0xFF7C4A2D);
  static const _pink = Color(0xFFA62C6E);
  static const _slate = Color(0xFF52667A);
  static const _olive = Color(0xFF5E6B1E);

  /// Colours come back, because there are more lines than colours that can be told apart. The letters
  /// never do.
  static const _known = {
    'italian-game': LineStyle('It', _red),
    'ruy-lopez': LineStyle('Rl', _blue),
    'scotch-game': LineStyle('Sc', _green),
    'vienna-game': LineStyle('Vn', _violet),
    'four-knights': LineStyle('4k', _teal),
    'evans-gambit': LineStyle('Ev', _orange, onColor: _ink),
    'danish-goring': LineStyle('Dg', _blue),
    'scotch-gambit': LineStyle('Sg', _yellow, onColor: _ink),
    'halloween-cochrane': LineStyle('Ha', _brown),
    'kings-gambit': LineStyle('Kg', _pink),
    'queens-gambit': LineStyle('Qg', _green),
    'london-system': LineStyle('Lo', _violet),
    'catalan': LineStyle('Ct', _blue),
    'jobava-london': LineStyle('Jo', _orange, onColor: _ink),
    'colle-zukertort': LineStyle('Cz', _brown),
    'trompowsky': LineStyle('Tr', _red),
    'blackmar-diemer': LineStyle('Bd', _olive),
    'english-opening': LineStyle('Eo', _teal),
    'reti-opening': LineStyle('Re', _pink),
    'kings-indian-attack': LineStyle('Ka', _blue),
    'open-sicilian': LineStyle('Os', _red),
    'alapin': LineStyle('Al', _green),
    'rossolimo-moscow': LineStyle('Rm', _violet),
    'closed-sicilian': LineStyle('Cs', _yellow, onColor: _ink),
    'smith-morra': LineStyle('Sm', _pink),
    'wing-and-tennison': LineStyle('Wt', _orange, onColor: _ink),
    'caro-kann-gambits': LineStyle('Cg', _teal),
    'e4-other-defences': LineStyle('Od', _olive),
    'open-games-black': LineStyle('E5', _yellow, onColor: _ink),
    'stafford-gambit': LineStyle('Sf', _violet),
    'elephant-gambit': LineStyle('El', _green),
    'latvian-gambit': LineStyle('Lv', _violet),
    'traxler-schliemann': LineStyle('Tx', _red),
    'caro-kann': LineStyle('Ck', _teal),
    'french-defence': LineStyle('Fr', _blue),
    'sicilian-najdorf': LineStyle('Na', _orange, onColor: _ink),
    'sicilian-dragon': LineStyle('Dr', _red),
    'accelerated-dragon': LineStyle('Ad', _pink),
    'sicilian-sveshnikov': LineStyle('Sv', _green),
    'sicilian-taimanov': LineStyle('Tv', _violet),
    'sicilian-kan': LineStyle('Kn', _teal),
    'scandinavian-defence': LineStyle('Sd', _brown),
    'scandinavian-gambits': LineStyle('Sb', _orange, onColor: _ink),
    'petrov-defence': LineStyle('Pe', _olive),
    'philidor-defence': LineStyle('Ph', _yellow, onColor: _ink),
    'pirc-modern': LineStyle('Pm', _blue),
    'alekhine-defence': LineStyle('Ak', _red),
    'queens-gambit-declined': LineStyle('Qd', _brown),
    'slav-defence': LineStyle('Sl', _blue),
    'semi-slav': LineStyle('Ss', _green),
    'queens-gambit-accepted': LineStyle('Qa', _orange, onColor: _ink),
    'nimzo-indian': LineStyle('Ni', _violet),
    'queens-indian': LineStyle('Qi', _pink),
    'kings-indian': LineStyle('Ki', _red),
    'grunfeld-defence': LineStyle('Gr', _teal),
    'benoni': LineStyle('Bn', _yellow, onColor: _ink),
    'benko-gambit': LineStyle('Bk', _olive),
    'dutch-defence': LineStyle('Du', _orange, onColor: _ink),
    'budapest-gambit': LineStyle('Bu', _blue),
    'albin-countergambit': LineStyle('Ac', _pink),
    'englund-gambit': LineStyle('Eg', _brown),
    'against-london': LineStyle('Vl', _violet),
    'against-english-reti': LineStyle('Ve', _green),
    'from-gambit': LineStyle('Fg', _red),
    'survival-black': LineStyle('Tb', _red),
    'survival-white': LineStyle('Tw', _blue),
    'survival-white-d4': LineStyle('Td', _green),
    // The learner's own lines.
    'own-white': LineStyle('Yw', _slate),
    'own-black': LineStyle('Yb', _slate),
    // The groups of lessons.
    'rules': LineStyle('Ru', _blue),
    'first-skills': LineStyle('Fs', _green),
    'tactics': LineStyle('Ta', _red),
    'mates': LineStyle('Ma', _yellow, onColor: _ink),
    'strategy': LineStyle('St', _violet),
    'endgames': LineStyle('En', _teal),
    'calculation': LineStyle('Ca', _orange, onColor: _ink),
    'vision': LineStyle('Vi', _brown),
  };

  /// Every line there is, by the id of its course or group.
  static Iterable<MapEntry<String, LineStyle>> get all => _known.entries;

  /// The line of a course or of a group of lessons.
  static LineStyle of(String id) => _known[id] ?? const LineStyle('?', Color(0xFF52667A));
}

/// Barlow has only the Latin letters. The phone's own font has everything else, and moves look right next
/// to it because they are set in the same one.
String? _familyFor(String? language) =>
    const {'ar', 'he', 'hi', 'ru'}.contains(language) ? null : 'Barlow';

ThemeData buildTheme(Brightness brightness, {String? language}) {
  final family = _familyFor(language);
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
    fontFamily: family,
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
  final theme = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: colors.paper,
    fontFamily: family,
    textTheme: text,
    extensions: [colors],
    splashFactory: InkRipple.splashFactory,
    appBarTheme: AppBarTheme(
      backgroundColor: colors.paper,
      foregroundColor: colors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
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
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: colors.paper,
      indicatorColor: colors.panel,
      selectedIconTheme: IconThemeData(color: colors.ink),
      unselectedIconTheme: IconThemeData(color: colors.ink),
      selectedLabelTextStyle: style(13, FontWeight.w500, 1.2),
      unselectedLabelTextStyle: style(13, FontWeight.w500, 1.2),
    ),
  );
  // A bar takes its title's style as it is. Only the finished theme names the phone's own letters, for
  // the languages that Barlow does not write.
  return theme.copyWith(
    appBarTheme: theme.appBarTheme.copyWith(titleTextStyle: theme.textTheme.titleMedium),
  );
}

extension ThemeShortcuts on BuildContext {
  MapColors get colors => Theme.of(this).extension<MapColors>()!;
  TextTheme get text => Theme.of(this).textTheme;
  Strings get strings => Strings.of(this);

  /// Whether the device was told to move less. Android and iOS each have a switch of their own.
  bool get wantsNoMotion => MediaQuery.disableAnimationsOf(this) || MediaQuery.reduceMotionOf(this);

  /// How days and numbers are written: as the phone does it in the app's language. English without a
  /// country is British here, like the texts.
  /// Moves run from left to right in every language. Between words that run the other way, their numbers and
  /// signs would change sides without this.
  String moves(String text) =>
      Directionality.of(this) == TextDirection.rtl ? '\u2066$text\u2069' : text;

  String get dateLanguage {
    final language = Localizations.localeOf(this);
    final phone = PlatformDispatcher.instance.locales
        .where((locale) => locale.languageCode == language.languageCode)
        .firstOrNull;
    if (phone?.countryCode != null && phone!.languageCode == 'en') return phone.toLanguageTag();
    return language.languageCode == 'en' ? 'en-GB' : language.toLanguageTag();
  }
}
