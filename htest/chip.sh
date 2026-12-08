#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
O=$(realpath -m "${1:-build/chip}")
rm -rf "$O"
mkdir -p "$O"

W_DIR="../whisper"
[ -d "$W_DIR" ] || W_DIR="/tmp/ws/whisper"
python3 "$W_DIR/sw/whisper_quant.py" --out "$O" --bits 8
verilator --binary --assert -Wall -Wno-DECLFILENAME   -Mdir "$O/obj" --top-module chip_tb   "$W_DIR/rtl/whisper_core.sv" rtl/to2610_whisper.sv htest/chip_tb.sv
(cd "$O" && ./obj/Vchip_tb) | tee "$O/chip.log"
grep -q '^PASS to2610-whisper:' "$O/chip.log"
