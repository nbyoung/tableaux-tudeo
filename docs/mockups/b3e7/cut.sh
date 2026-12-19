#!/bin/sh
# cut.sh TUDEO OUTDIR: cut t01-plan-in-git from this workspace with the given tudeo build. Scaffolding for the b3e7 mockup.
#
# The script works on a copy of the workspace, for two seams the mockup meets (see MOCKUP.md, M7 and M8):
#   - a vector scene's images must lie inside the piece's directory, so the copy gets brand/emoji as pieces/emoji and
#     the gates source names that path;
#   - a screen-capture scene has no TUDEO_PIECE_DIR, so the copy's pieces/ directory joins the PATH for build-demo.sh.
# Set TUDEO_CONFIG to a configuration file that names the synthesiser and the browser (not kept in Git).
# The text form reads the lockup from TUDEO_TEXT_LOCKUP until a214's theme reaches it.
set -eu
TUDEO=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
OUT=$(mkdir -p "$2" && cd "$2" && pwd)
shift 2
ROOT=$(cd "$(dirname "$0")/../../.." && pwd)
STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
cp -R "$ROOT/programme.yaml" "$ROOT/motifs" "$ROOT/series" "$ROOT/pieces" "$ROOT/brand" "$ROOT/STYLE.md" "$STAGE/"
cp -R "$ROOT/brand/emoji" "$STAGE/pieces/emoji"
sed -i 's#\.\./brand/emoji/#emoji/#g' "$STAGE/pieces/diagrams/gates.dot"
cd "$STAGE"
PATH="$STAGE/pieces:$PATH" TUDEO_TEXT_LOCKUP="$STAGE/brand/logo-flat-dark.svg" \
  "$TUDEO" cut pieces/t01-plan-in-git.yaml --out "$OUT" --verbose "$@"
