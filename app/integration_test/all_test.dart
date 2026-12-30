import 'package:flutter_test/flutter_test.dart';

import 'board_test.dart' as board;
import 'engines_test.dart' as engines;
import 'first_line_test.dart' as first_line;
import 'learn_test.dart' as learn;
import 'phone_test.dart' as phone;
import 'play_test.dart' as play;
import 'soak_test.dart' as soak;

/// Everything for a device in one app, because building one app per file takes minutes.
void main() {
  group('board', board.main);
  group('engines', engines.main);
  group('first line', first_line.main);
  group('learn', learn.main);
  group('phone', phone.main);
  group('play', play.main);
  group('soak', soak.main);
}
