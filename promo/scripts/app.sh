#!/bin/bash
# app.sh <test name regex>: records app screens into app/. The recorder is only in the app's folder while it runs.
cd "$(dirname "$0")/../../app" || exit 1; mkdir -p ../promo/build; O=../promo/build/app.txt
/bin/cp -f ../promo/scripts/film_app_test.dart test/zz_film_test.dart; trap '/bin/rm -f test/zz_film_test.dart' EXIT
GUARD_MAX_SEC=${MAX:-105} ../tools/guard.sh light "${FLUTTER:-../../flutter-3.50.4/bin/flutter}" test --no-pub test/zz_film_test.dart --name "$1" > $O 2>&1
grep -E "TAKE|PUZZLE|LOOK|rror|xpected|All tests|failed|guard|Bad state" $O | cut -c1-240 | head -${LINES_:-20}
