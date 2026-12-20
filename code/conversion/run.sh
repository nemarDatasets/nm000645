#!/usr/bin/env bash
# Re-run the BIDS conversion of figshare_29979421 from a caller-supplied source directory
# (converter commit ef0f536838).
# usage: bash code/conversion/run.sh <dataset root> <new output dir> [work dir] [source directory]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/). Archives are staged (extracted) into the work dir. Output is a new BIDS tree;
# compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}; SOURCE=${4:-$ROOT/source}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id figshare_29979421 --source "$SOURCE" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/figshare_29979421.json" --commit ef0f536838
