# Funções comuns dos scripts de tools/. Use com: source "$(dirname "$0")/sdk.sh"
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

case "$(uname)" in
    Darwin) CIQ_CONF="$HOME/Library/Application Support/Garmin/ConnectIQ" ;;
    *)      CIQ_CONF="$HOME/.Garmin/ConnectIQ" ;;
esac

if [ -z "${CIQ_SDK:-}" ]; then
    if [ ! -f "$CIQ_CONF/current-sdk.cfg" ]; then
        echo "SDK não encontrado: $CIQ_CONF/current-sdk.cfg não existe (ou defina CIQ_SDK)." >&2
        exit 1
    fi
    CIQ_SDK="$(head -n 1 "$CIQ_CONF/current-sdk.cfg" | tr -d '\r')"
fi
CIQ_SDK="${CIQ_SDK%/}"
SDK_BIN="$CIQ_SDK/bin"

exigir_chave() {
    if [ -z "${CIQ_KEY:-}" ] || [ ! -f "$CIQ_KEY" ]; then
        echo "Defina CIQ_KEY com o caminho da chave de desenvolvedor (.der)." >&2
        exit 1
    fi
}

devices_do_manifest() {
    sed -n 's/.*<iq:product[[:space:]]*id="\([^"]*\)".*/\1/p' "$RAIZ/manifest.xml"
}

simulador_aberto() {
    pgrep -f "ConnectIQ.app/Contents/MacOS" >/dev/null 2>&1 || pgrep -x simulator >/dev/null 2>&1
}

abrir_simulador() {
    if ! simulador_aberto; then
        "$SDK_BIN/connectiq"
        sleep 5
    fi
}
