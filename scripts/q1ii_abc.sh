#!/usr/bin/env bash
# =============================================================================
#  scripts/q1ii_abc.sh - Q1(ii) Replace every occurrence of 'abc' with 'ABC'
#
#  What it does, step by step:
#    1. flex  src/abc.l           -> build/abc.yy.c   (Lex rules -> C source)
#    2. gcc   build/abc.yy.c      -> build/abc        (C source  -> program)
#    3. runs  build/abc on an input file and shows input + output
#    4. saves everything to results/abc.txt (for your submission)
#
#  Usage (from the repo root):
#    ./scripts/q1ii_abc.sh                 # use the sample input tests/inputs/abc.txt
#    ./scripts/q1ii_abc.sh myfile.txt      # use your own input file instead
#    ./scripts/q1ii_abc.sh -               # type input live; finish with Ctrl+D
#
#  Expected on the sample input: 'ABC is easy as ABCd.' / 'The fABCab and Abc stay?'
# =============================================================================

set -e                       # stop on the first error

# If you passed your own file, turn it into a full path NOW, before we
# change folder below (otherwise "myfile.txt" would no longer be found).
if [ -n "$1" ] && [ "$1" != "-" ]; then
    INPUT="$(realpath -- "$1")"
else
    INPUT="${1:-tests/inputs/abc.txt}"   # "-" for live mode, or the sample file
fi

# Work from the repo root (one level above this scripts/ folder), so the
# script behaves the same wherever it is called from.
cd "$(dirname "$0")/.."
OUT="results/abc.txt"         # where the transcript is saved

# --- 0. make sure the tools exist -------------------------------------------
if ! command -v flex >/dev/null || ! command -v gcc >/dev/null; then
    echo "flex/gcc not found. Run ./scripts/setup.sh first." >&2
    exit 1
fi

mkdir -p build results       # build/ = generated files, results/ = transcripts
                             # (both are git-ignored: never commit them)

# --- 1 & 2. generate the scanner and compile it -----------------------------
echo ">> flex src/abc.l  ->  build/abc.yy.c"
flex -o build/abc.yy.c src/abc.l

echo ">> gcc build/abc.yy.c  ->  build/abc"
gcc build/abc.yy.c -o build/abc
echo

# --- live mode: read from the keyboard, nothing is saved --------------------
if [ "$INPUT" = "-" ]; then
    echo "Type your input, then press Enter and Ctrl+D:"
    ./build/abc
    exit 0
fi

if [ ! -f "$INPUT" ]; then
    echo "Input file '$INPUT' not found." >&2
    exit 1
fi

# --- 3 & 4. run it, show it, save it ----------------------------------------
# Everything inside { } is printed AND copied into $OUT by "tee".
{
    echo "============================================="
    echo "Q1(ii) Replace every occurrence of 'abc' with 'ABC'"
    echo "Run on: $(date)"
    echo "============================================="
    echo "--- INPUT ($INPUT) ---"
    cat "$INPUT"
    echo "--- OUTPUT ---"
    ./build/abc "$INPUT"
} | tee "$OUT"

echo
echo "Saved to $OUT"
