#!/usr/bin/env bash
# =============================================================================
#  scripts/q2_verbs.sh - Q2     Recognise the 20 verbs
#
#  What it does, step by step:
#    1. flex  src/verbs.l           -> build/verbs.yy.c   (Lex rules -> C source)
#    2. gcc   build/verbs.yy.c      -> build/verbs        (C source  -> program)
#    3. runs  build/verbs on an input file and shows input + output
#    4. saves everything to results/verbs.txt (for your submission)
#
#  Usage (from the repo root):
#    ./scripts/q2_verbs.sh                 # use the sample input tests/inputs/verbs.txt
#    ./scripts/q2_verbs.sh myfile.txt      # use your own input file instead
#    ./scripts/q2_verbs.sh -               # type input live; finish with Ctrl+D
#
#  Expected on the sample input: is, being, been, was, were, will, go, can, do, has, had are verbs; island, going, gone are not
# =============================================================================

set -e                       # stop on the first error

# If you passed your own file, turn it into a full path NOW, before we
# change folder below (otherwise "myfile.txt" would no longer be found).
if [ -n "$1" ] && [ "$1" != "-" ]; then
    INPUT="$(realpath -- "$1")"
else
    INPUT="${1:-tests/inputs/verbs.txt}"   # "-" for live mode, or the sample file
fi

# Work from the repo root (one level above this scripts/ folder), so the
# script behaves the same wherever it is called from.
cd "$(dirname "$0")/.."
OUT="results/verbs.txt"         # where the transcript is saved

# --- 0. make sure the tools exist -------------------------------------------
if ! command -v flex >/dev/null || ! command -v gcc >/dev/null; then
    echo "flex/gcc not found. Run ./scripts/setup.sh first." >&2
    exit 1
fi

mkdir -p build results       # build/ = generated files, results/ = transcripts
                             # (both are git-ignored: never commit them)

# --- 1 & 2. generate the scanner and compile it -----------------------------
echo ">> flex src/verbs.l  ->  build/verbs.yy.c"
flex -o build/verbs.yy.c src/verbs.l

echo ">> gcc build/verbs.yy.c  ->  build/verbs"
gcc build/verbs.yy.c -o build/verbs
echo

# --- live mode: read from the keyboard, nothing is saved --------------------
if [ "$INPUT" = "-" ]; then
    echo "Type your input, then press Enter and Ctrl+D:"
    ./build/verbs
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
    echo "Q2     Recognise the 20 verbs"
    echo "Run on: $(date)"
    echo "============================================="
    echo "--- INPUT ($INPUT) ---"
    cat "$INPUT"
    echo "--- OUTPUT ---"
    ./build/verbs "$INPUT"
} | tee "$OUT"

echo
echo "Saved to $OUT"
