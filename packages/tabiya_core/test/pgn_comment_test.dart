import 'dart:io';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:tabiya_core/src/pgn_comment.dart';
import 'package:test/test.dart';

void main() {
  test('every comment of every course is read as dartchess reads it', () {
    var count = 0;
    for (final file in Directory('../../content/courses').listSync().whereType<File>()) {
      if (!file.path.endsWith('.pgn')) continue;
      final games = PgnGame.parseMultiGamePgn(
        file.readAsStringSync(),
        initHeaders: PgnGame.emptyHeaders,
      );
      final waiting = <PgnNode<PgnNodeData>>[for (final game in games) game.moves];
      while (waiting.isNotEmpty) {
        final node = waiting.removeLast();
        waiting.addAll(node.children);
        for (final raw in [for (final child in node.children) ...?child.data.comments]) {
          final (slow, fast) = (PgnComment.fromPgn(raw), readComment(raw));
          expect(fast.text, oneLine(slow.text ?? ''), reason: raw);
          expect(fast.shapes, slow.shapes, reason: raw);
          expect(fast.commands, slow.commands, reason: raw);
          count++;
        }
      }
    }
    expect(count, greaterThan(1000));
  });

  test('an arrow that cannot be read is not lost', () {
    final comment = readComment('Look. [%cal Ge2e9] [%claim attacks:e4]');
    expect(comment.text, 'Look.');
    expect(comment.shapes, isEmpty);
    expect(comment.commands, ['[%cal Ge2e9]', '[%claim attacks:e4]']);
  });

  test('a command is taken apart at its bars', () {
    final (name, parts) = readCommand('[%wrong attacks:f7 |  It attacks\n f7. | No.]');
    expect(name, 'wrong');
    expect(parts, ['attacks:f7', 'It attacks f7.', 'No.']);
    expect(readCommand('[%claim]').$2, isEmpty);
    expect(readCommand('[%claim a:b c:d]').$2, ['a:b c:d']);
  });
}
