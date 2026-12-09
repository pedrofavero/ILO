#!/usr/bin/env bash
# Uso: tools/build.sh [device]   (sem device: compila todos os do manifest)
source "$(dirname "$0")/sdk.sh"
exigir_chave
"$(dirname "$0")/checar-cores.sh"
cd "$RAIZ"
mkdir -p bin

compilar() {
    "$SDK_BIN/monkeyc" -f monkey.jungle -d "$1" -o "bin/$1.prg" \
        -y "$CIQ_KEY" -l 3 -w
}

if [ $# -ge 1 ]; then
    compilar "$1"
    exit $?
fi

declare -a linhas=()
falhou=0
for device in $(devices_do_manifest); do
    echo "== $device"
    log="bin/$device.log"
    if compilar "$device" >"$log" 2>&1; then
        status="OK"
    else
        status="ERRO"
        falhou=1
    fi
    cat "$log"
    avisos=$(grep -c "^WARNING" "$log" || true)
    linhas+=("$(printf '| %-20s | %-5s | %6s |' "$device" "$status" "$avisos")")
done

echo
printf '| %-20s | %-5s | %6s |\n' "device" "build" "avisos"
printf '| %-20s | %-5s | %6s |\n' "--------------------" "-----" "------"
printf '%s\n' "${linhas[@]}"
exit $falhou
