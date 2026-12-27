import 'package:tabiya_core/tabiya_core.dart';

/// A one-chapter course with every required header, around [moves].
String courseText(
  String moves, {
  String id = 't',
  String chapter = 'a',
  String side = 'white',
  int order = 1,
  String headers = '',
}) =>
    '''
[CourseId "$id"]
[Course "Test $id"]
[Side "$side"]
[Order "$order"]
[Summary "s"]
[ChapterId "$chapter"]
[Chapter "Chapter $chapter"]
[Tier "starter"]
[Idea "i"]
[Plan "p"]
[PlanMoves "${side == 'white' ? 'h3' : 'h6'}"]
[NotPlan1 "${side == 'white' ? 'a3' : 'a6'} | wrong plan one | because"]
[NotPlan2 "${side == 'white' ? 'b3' : 'b6'} | wrong plan two | because"]
[Structure "x"]
$headers
$moves *
''';

/// A true reason and two false ones, which fit the moves used in tests.
const wrongs =
    '[%right safe | It is safe.] '
    '[%wrong mate | It is mate. | It is not.] [%wrong castles | It castles. | It does not.]';

Course openingAsWhite(String id, String third, {int order = 1}) => parseCourse(
  courseText(
    '1. e4 { Why. $wrongs } e5 2. Nf3 { Why. } Nc6 3. $third { Why $third. $wrongs }',
    id: id,
    chapter: '$id-a',
    order: order,
  ),
).course!;
