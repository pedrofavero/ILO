#!/usr/bin/env bash
# Uso: tools/demo.sh <device>   build de debug com o modo demonstração ligado
# (as 10 poses, uma por minuto, com dados falsos) e roda no simulador.
# Só para testar e fotografar; nunca vai para a loja.
source "$(dirname "$0")/sdk.sh"
exigir_chave
if [ $# -lt 1 ]; then echo "Uso: tools/demo.sh <device>" >&2; exit 1; fi
device="$1"
cd "$RAIZ"
mkdir -p bin
prg="bin/$device-demo.prg"
"$SDK_BIN/monkeyc" -f "monkey.jungle;demo.jungle" -d "$device" -o "$prg" \
    -y "$CIQ_KEY" -l 3 -w

aviso() {
    echo
    echo "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
    echo "!!!  $prg: SÓ PARA DEMONSTRAÇÃO (dados falsos)."
    echo "!!!  NUNCA envie este arquivo à loja nem o use no teste de 24 h."
    echo "!!!  Para a loja: tools/release.sh (bin/ILO.iq)."
    echo "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
    echo
}
aviso
echo "No relógio: copie $prg para GARMIN/APPS/ (docs/TESTE-NO-RELOGIO.md, item a)."
abrir_simulador
"$SDK_BIN/monkeydo" "$prg" "$device" || true
aviso
