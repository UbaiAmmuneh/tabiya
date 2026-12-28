import 'package:dartchess/dartchess.dart';

/// A comment of a course, taken apart: its words, its arrows, and its commands such as
/// `[%claim ...]`.
///
/// Does the same as `PgnComment.fromPgn` for everything a course may contain, many times faster. The
/// app reads thousands of comments when it starts.
({String text, List<PgnCommentShape> shapes, List<String> commands}) readComment(String comment) {
  final words = StringBuffer();
  final shapes = <PgnCommentShape>[];
  final commands = <String>[];
  var at = 0;
  while (true) {
    final start = comment.indexOf('[%', at);
    final end = start < 0 ? -1 : comment.indexOf(']', start);
    if (end < 0) break;
    words
      ..write(comment.substring(at, start))
      ..write(' ');
    final command = comment.substring(start, end + 1);
    if (command.startsWith('[%cal ') || command.startsWith('[%csl ')) {
      final parts = command.substring(6, command.length - 1).split(',');
      final read = [for (final part in parts) PgnCommentShape.fromPgn(part)];
      // A shape that cannot be read stays a command, so that the check reports it.
      read.contains(null) ? commands.add(command) : shapes.addAll(read.nonNulls);
    } else {
      commands.add(command);
    }
    at = end + 1;
  }
  words.write(comment.substring(at));
  return (text: oneLine(words.toString()), shapes: shapes, commands: commands);
}

final _spaces = RegExp(r'\s+');

/// The text with every run of spaces and line ends as one space.
String oneLine(String text) {
  // Most texts are fine already, and looking is much faster than replacing.
  final isFine = !text.contains('  ') && !text.contains('\n') && !text.contains('\t');
  return (isFine ? text : text.replaceAll(_spaces, ' ')).trim();
}

/// The name and the parts of a command, such as `right`, `[attacks:f7, It attacks f7.]`.
(String name, List<String> parts) readCommand(String command) {
  final body = oneLine(command.substring(2, command.length - 1));
  final space = body.indexOf(' ');
  if (space < 0) return (body, const []);
  return (
    body.substring(0, space),
    [for (final part in body.substring(space + 1).split('|')) part.trim()],
  );
}
