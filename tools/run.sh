#!/usr/bin/env bash
# Uso: tools/run.sh <device>   compila, abre o simulador se preciso e roda
source "$(dirname "$0")/sdk.sh"
if [ $# -lt 1 ]; then echo "Uso: tools/run.sh <device>" >&2; exit 1; fi
device="$1"
"$(dirname "$0")/build.sh" "$device"
abrir_simulador
"$SDK_BIN/monkeydo" "$RAIZ/bin/$device.prg" "$device"
