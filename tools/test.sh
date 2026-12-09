#!/usr/bin/env bash
# Uso: tools/test.sh <device> [nome_do_teste]   compila com -t e roda os testes
source "$(dirname "$0")/sdk.sh"
exigir_chave
if [ $# -lt 1 ]; then echo "Uso: tools/test.sh <device> [teste]" >&2; exit 1; fi
device="$1"; shift
cd "$RAIZ"
mkdir -p bin
"$SDK_BIN/monkeyc" -f monkey.jungle -d "$device" -o "bin/$device-test.prg" \
    -y "$CIQ_KEY" -l 3 -w -t
abrir_simulador
"$SDK_BIN/monkeydo" "bin/$device-test.prg" "$device" -t "$@"
