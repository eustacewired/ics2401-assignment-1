#!/usr/bin/env bash
# =============================================================================
#  scripts/check.sh - automatic test for ONE task.
#
#  Builds the program for the task you name, runs it on its sample input
#  (tests/inputs/<task>.txt) and compares the output, line by line, with
#  the answer we agreed on (tests/expected/<task>.txt).
#
#  Usage (from anywhere):
#    ./scripts/check.sh words     # Q1(i)
#    ./scripts/check.sh abc       # Q1(ii)
#    ./scripts/check.sh verbs     # Q2
#
#  Run it before opening a pull request. GitHub runs the same check on
#  every pull request (see .github/workflows/ci.yml); a PR can't be
#  merged while it fails.
#
#  Exit code: 0 = PASS, 1 = FAIL (the difference is printed).
# =============================================================================

set -e
cd "$(dirname "$0")/.."      # repo root

TASK="$1"
case "$TASK" in
    words|abc|verbs) ;;      # valid task names
    *)  echo "Usage: $0 words|abc|verbs" >&2
        exit 2 ;;
esac

mkdir -p build

# Lex -> C -> program. -Wall -Werror is stricter than the task scripts:
# a warning in OUR code fails the check. -Wno-unused-function hides two
# helper functions flex always generates and that we don't use.
flex -o "build/$TASK.yy.c" "src/$TASK.l"
gcc -Wall -Werror -Wno-unused-function "build/$TASK.yy.c" -o "build/$TASK"

# diff prints nothing and succeeds when the two match exactly.
# "<" lines are what we expected, ">" lines are what the program printed.
if diff "tests/expected/$TASK.txt" <(./build/"$TASK" "tests/inputs/$TASK.txt"); then
    echo "PASS: $TASK"
else
    echo "FAIL: $TASK (< expected, > actual)" >&2
    exit 1
fi
