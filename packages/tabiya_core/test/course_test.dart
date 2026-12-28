import 'dart:io' as io;

import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

Position after(String moves) {
  Position position = Chess.initial;
  for (final san in moves.split(' ')) {
    position = position.play(position.parseSan(san)!);
  }
  return position;
}

String? claim(String text, String moves, String san) {
  final before = after(moves);
  return checkClaim(text, before, before.parseSan(san)!);
}

String course(String body) => courseText(body);

void main() {
  group('position keys', () {
    test('two move orders reaching one position share a key', () {
      expect(
        positionKey(after('e4 e5 Nf3 Nc6 Bc4 Nf6 d3 Bc5 c3')),
        positionKey(after('e4 e5 Nf3 Nc6 Bc4 Bc5 c3 Nf6 d3')),
      );
    });
    test('an en passant square that cannot be used does not split a position', () {
      expect(positionKey(after('e4 e5')), isNot(contains('e6')));
      expect(positionKey(after('e4 a6 e5 d5')), endsWith('d6'));
    });
    test('castling uses the king\'s two-square move', () {
      final p = after('e4 e5 Nf3 Nc6 Bc4 Bc5');
      expect(standardUci(p, p.parseSan('O-O')!), 'e1g1');
      expect(sameMove(p, Move.parse('e1g1')!, Move.parse('e1h1')!), isTrue);
    });
  });

  group('claims', () {
    test('true claims pass', () {
      expect(claim('attacks:f7', 'e4 e5 Nf3 Nc6', 'Bc4'), isNull);
      expect(claim('develops', 'e4 e5 Nf3 Nc6', 'Bc4'), isNull);
      expect(claim('opens:f1,d1', 'Nf3 Nf6', 'e3'), isNull);
      expect(claim('pins:c6-e8', 'e4 e5 Nf3 d6 d4 Nc6', 'Bb5'), isNull);
      expect(claim('can-castle:king', 'e4 e5 Nf3 Nc6', 'Bc4'), isNull);
      expect(claim('castles', 'e4 e5 Nf3 Nc6 Bc4 Bc5', 'O-O'), isNull);
      expect(claim('mate', 'f3 e5 g4', 'Qh4'), isNull);
      expect(claim('forks:e8,a8', 'e4 a6 Nc3 h6 Nd5 g6', 'Nxc7'), isNull);
    });
    test('claims about lines, pawns and threats', () {
      expect(claim('attackers:f7=2', 'e4 e5 Bc4 Nc6', 'Qh5'), isNull);
      expect(claim('attackers:f7=2', 'e4 e5 Nf3 Nc6', 'Bc4'), contains('only 1'));
      expect(claim('threatens:Qxf7#', 'e4 e5 Bc4 Nc6', 'Qh5'), isNull);
      expect(claim('threatens:Qxd7', 'e4 e5 Bc4 Nc6', 'Qh5'), contains('would not be legal'));
      expect(claim('threatens:Nxe5#', 'e4 e5', 'Nf3'), isNotNull);
      expect(claim('reaches:c1-g5', 'e4 e5', 'd3'), isNull);
      expect(claim('reaches:f1-c4', 'e4 e5', 'd3'), isNotNull);
      expect(claim('blocks:h5-f7', 'e4 e5 Bc4 Nc6 Qh5', 'g6'), isNull);
      expect(claim('blocks:h5-f7', 'e4 e5 Bc4 Nc6 Qh5', 'Nf6'), isNotNull);
      expect(claim('blocks:b4-e1', 'd4 Nf6 c4 e6 Nf3 Bb4', 'Bd2'), isNull);
      expect(claim('doubled:c', 'e4 e5 Nf3 Nc6 Bb5 a6 Bxc6 dxc6', 'O-O'), isNull);
      expect(claim('doubled:c', 'e4 e5 Nf3 Nc6 Bb5 a6', 'Bxc6'), isNotNull);
      expect(claim('escapes', 'e4 e5 Nf3 Nc6 Bb5 a6', 'Ba4'), isNull);
      expect(claim('escapes', 'e4 e5 Nf3 Nc6 Bb5 a6', 'Bxc6'), contains('still attacked'));
      expect(claim('safe', 'e4 e5 Nf3 Nc6 Bb5 a6', 'Ba4'), isNull);
      expect(claim('passed:d5', 'e4 e5 d4 exd4 e5 d6 Qxd4 dxe5', 'Qxe5'), isNotNull);
    });
    test('false claims fail with a reason', () {
      expect(claim('attacks:f7', 'e4 e5 Nf3 Nc6', 'Bb5'), contains('does not attack f7'));
      expect(claim('pins:c6-e8', 'e4 e5 Nf3 Nc6', 'Bb5'), contains('not pinned'));
      expect(claim('develops', 'e4 e5', 'd4'), isNotNull);
      expect(claim('can-castle:king', 'e4 e5', 'Nf3'), isNotNull);
      expect(claim('hanging:e5', 'e4 e5 Nf3 Nc6', 'Bc4'), contains('defended'));
      expect(claim('wins', 'e4 e5', 'd4'), contains('unknown claim'));
    });
  });

  test('sentences end at a dot, but not at the dot of a move number', () {
    expect(Chapter.sentencesOf('If 12. Bf4 comes, play 12...Qe7. Then castle.'), [
      'If 12. Bf4 comes, play 12...Qe7.',
      'Then castle.',
    ]);
    expect(Chapter.sentencesOf('Put the queen on e2. Check with Qh5+. ...a5 stops b4! Wait.'), [
      'Put the queen on e2.',
      'Check with Qh5+.',
      '...a5 stops b4!',
      'Wait.',
    ]);
    expect(
      Chapter.shorten('Answer 9. Qb3 with ...Ne4. It attacks c3.'),
      'Answer 9. Qb3 with ...Ne4.',
    );
  });

  group('course files', () {
    test('a good chapter parses with no issues', () {
      final result = parseCourse(
        course('1. e4 { Why. [%claim controls:d5] $wrongs } e5 2. Nf3 { Why. }'),
      );
      expect(result.issues, isEmpty);
      expect(result.course!.cards, hasLength(2));
    });
    test('missing reasons, false claims and illegal moves are all reported', () {
      String issues(String body) => parseCourse(course(body)).issues.join('\n');
      expect(issues('1. e4 e5 2. Nf3 { Why. }'), contains('no explanation'));
      expect(issues('1. e4 { Why. [%claim attacks:e5] }'), contains('false claim'));
      expect(issues('1. e4 { Why. } e5 2. Nf6 { Why. }'), contains('illegal move'));
      expect(issues('1. e4 { ${'long ' * 40} }'), contains('limit'));
      expect(issues('1. e4 { Why. } e5'), contains('opponent\'s move'));
    });
    test('wrong answers and plans have to be really wrong and playable', () {
      String issues(String body) => parseCourse(course(body)).issues.join();
      const good = '1. e4 { Why. $wrongs }';
      expect(issues(good), isEmpty);
      expect(issues('1. e4 { Why. }'), contains('two wrong reasons'));
      expect(
        issues('1. e4 { Why. $wrongs [%wrong controls:d5 | It eyes d5. | No.] }'),
        contains('needs a false claim'),
      );
      expect(issues('1. e4 { Why. $wrongs [%oops] }'), contains('cannot read'));
      expect(
        issues('1. e4 { Why. $wrongs } e5 { [%threat Qd5 | x] } 2. Nf3 { Why. }'),
        contains('threat Qd5 cannot be played'),
      );
      expect(issues('1. e4 { Why. $wrongs 1...e4 }'), contains('cannot be played'));
    });
    test('two chapters may not recommend different moves in one position', () {
      final second = courseText('1. d4 { Why. }', chapter: 'b');
      final result = parseCourse('${course('1. e4 { Why. }')}\n$second');
      expect(result.issues.join(), contains('recommends d2d4, but a recommends e2e4'));
    });
    test('every bundled course is valid', () {
      final files = io.Directory('../../content/courses').listSync().whereType<io.File>();
      expect(files, isNotEmpty);
      final courses = <Course>[];
      for (final file in files.where((f) => f.path.endsWith('.pgn'))) {
        final parsed = parseCourse(file.readAsStringSync());
        expect(parsed.issues, isEmpty, reason: file.path);
        courses.add(parsed.course!);
      }
      expect(checkTogether(courses), isEmpty);
    });
  });
}
