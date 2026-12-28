import 'package:dartchess/dartchess.dart' show Position, Side;
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../l10n/app_localizations.dart';
import '../ui/theme.dart';

/// A score in a position, told from White's side.
class Evaluation {
  /// [score] belongs to the side to move, as engines give it.
  Evaluation(Score score, Position position)
    : white = position.turn == Side.white ? score : score.flipped,
      isExact = position.board.occupied.size <= tablePieces;

  final Score white;

  /// With so few pieces the engine reads the result from tables, so it is a fact.
  final bool isExact;

  /// Beyond any evaluation the engine makes by itself.
  bool get _isWon => white.mateIn != null || white.centipawns!.abs() >= 10000;
  Side get _better => white.value >= 0 ? Side.white : Side.black;

  /// White's winning chances, from 0 to 1.
  double get share => isExact && !_isWon ? 0.5 : winPercent(white) / 100;

  /// As chess books write it: `+1.3`.
  String short(Strings strings) {
    if (white.mateIn case final mate?) return '${mate < 0 ? '−' : ''}M${mate.abs()}';
    if (_isWon) return _better == Side.white ? '1–0' : '0–1';
    if (isExact) return '½';
    final pawns = white.centipawns! / 100;
    final text = pawns.abs().toStringAsFixed(1);
    return text == '0.0' ? text : '${pawns < 0 ? '−' : '+'}$text';
  }

  /// In words.
  String long(Strings strings) {
    if (white.mateIn case final mate?) return strings.evalMate(_better.name, mate.abs());
    if (_isWon) return strings.evalWins(_better.name);
    if (isExact) return strings.evalDraw;
    return switch ((winPercent(white) - 50).abs()) {
      < 5 => strings.evalEqual,
      < 13 => strings.evalBetter(_better.name, 'slightly'),
      < 25 => strings.evalBetter(_better.name, 'clearly'),
      _ => strings.evalBetter(_better.name, 'winning'),
    };
  }
}

/// White's and Black's chances as one bar above the board.
class EvaluationBar extends StatelessWidget {
  const EvaluationBar(this.evaluation, {super.key});

  final Evaluation evaluation;

  static const height = 24.0;
  static const _white = Color(0xFFFFFFFF);
  static const _black = Color(0xFF16293D);

  @override
  Widget build(BuildContext context) {
    final share = evaluation.share;
    return Semantics(
      label: evaluation.long(context.strings),
      child: ExcludeSemantics(
        child: Container(
          height: height,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: _black,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: context.colors.rule),
          ),
          // White's share is on the left in every language, like the board's first file.
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AnimatedFractionallySizedBox(
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : const Duration(milliseconds: 250),
                  alignment: Alignment.centerLeft,
                  widthFactor: share,
                  child: const ColoredBox(color: _white),
                ),
                Align(
                  alignment: share >= 0.5 ? Alignment.centerLeft : Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      evaluation.short(context.strings),
                      textScaler: TextScaler.noScaling,
                      style: context.text.labelLarge!.copyWith(
                        fontSize: 14,
                        color: share >= 0.5 ? _black : _white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
