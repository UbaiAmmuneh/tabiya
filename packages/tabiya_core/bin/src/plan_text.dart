import 'package:tabiya_core/tabiya_core.dart';

/// Whether [plan] says what to do about the reply [san]. A square with the same name does not count.
bool speaksOf(String plan, String san) {
  final reply = RegExp(
    '(?<![A-Za-z0-9])${RegExp.escape(san.replaceAll(RegExp('[+#]'), ''))}(?![a-z0-9])',
  );
  return Chapter.sentencesOf(plan).any(
    (sentence) =>
        sentence.contains(
          RegExp(r'\b(if|when|after|against|once|answer)\b', caseSensitive: false),
        ) &&
        reply.hasMatch(sentence),
  );
}
