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

# monkeydo -t sai com 1 mesmo com tudo passando: o resultado vem da linha PASSED.
LIMITE_SEGUNDOS=180
saida="$(mktemp)"
trap 'rm -f "$saida"' EXIT
"$SDK_BIN/monkeydo" "bin/$device-test.prg" "$device" -t "$@" > "$saida" 2>&1 &
pid=$!
inicio=$SECONDS
while kill -0 "$pid" 2>/dev/null; do
    if (( SECONDS - inicio >= LIMITE_SEGUNDOS )); then
        pkill -P "$pid" 2>/dev/null || true
        kill "$pid" 2>/dev/null || true
        { wait "$pid"; } 2>/dev/null || true
        # Depois de um teste interrompido o simulador não responde mais; só aqui ele é fechado.
        pkill -f "ConnectIQ.app/Contents/MacOS/simulator" 2>/dev/null || true
        cat "$saida"
        echo "simulador travado: o teste passou de $LIMITE_SEGUNDOS s e o simulador foi fechado" >&2
        exit 1
    fi
    sleep 1
done
wait "$pid" || true
cat "$saida"
if grep -Eq '^PASSED \(passed=[0-9]+, failed=0, errors=0\)' "$saida"; then
    exit 0
fi
exit 1
