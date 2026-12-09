#!/usr/bin/env bash
# Uso: tools/release.sh   build de release (-r) de todos os devices do manifest e
# pacote bin/ILO.iq (-e). Sempre a partir do monkey.jungle, nunca do medir.jungle.
# Falha com erro, aviso, ou código de medição/teste em algum build (tools/checar-release.py).
source "$(dirname "$0")/sdk.sh"
exigir_chave
"$(dirname "$0")/checar-cores.sh"
cd "$RAIZ"
JUNGLE="monkey.jungle"
if ! grep -Eq '^base\.excludeAnnotations *=.*\bmedir\b' "$JUNGLE"; then
    echo "ERRO: $JUNGLE precisa excluir medir na linha base." >&2
    exit 1
fi
pasta="bin/release"
rm -rf "$pasta"
mkdir -p "$pasta"

compilar() {  # compilar <log> <args...>
    local log="$1"; shift
    if ! "$SDK_BIN/monkeyc" -f "$JUNGLE" -y "$CIQ_KEY" -l 3 -w "$@" >"$log" 2>&1; then
        cat "$log"; echo "ERRO: falhou: $*" >&2; exit 1
    fi
    if grep -q "WARNING" "$log"; then
        cat "$log"; echo "ERRO: aviso em: $*" >&2; exit 1
    fi
}

debug=()
for device in $(devices_do_manifest); do
    echo "== $device"
    compilar "$pasta/$device.log" -d "$device" -o "$pasta/$device.prg" -r
    xml="$pasta/$device.prg.debug.xml"
    if [ ! -f "$xml" ]; then
        # O -r não gerou o mapa de linhas: um build igual sem -r, só para a checagem.
        compilar "$pasta/$device-checagem.log" -d "$device" -o "$pasta/checagem/$device.prg"
        xml="$pasta/checagem/$device.prg.debug.xml"
    fi
    debug+=("$xml")
done
python3 -I tools/checar-release.py "${debug[@]}"

echo "== pacote"
compilar "$pasta/iq.log" -e -r -o bin/ILO.iq
echo
echo "bin/ILO.iq: $(wc -c < bin/ILO.iq | tr -d ' ') bytes, $(devices_do_manifest | wc -l | tr -d ' ') devices"
publica="$(mktemp)"
trap 'rm -f "$publica"' EXIT
openssl pkey -inform DER -in "$CIQ_KEY" -pubout -outform DER -out "$publica"
echo "SHA-256 da chave pública de assinatura: $(shasum -a 256 "$publica" | cut -d' ' -f1)"
