#!/usr/bin/env bash
# Uso: tools/checar-cores.sh   falha se um device de 64 cores do manifest não
# tiver "<device>.excludeAnnotations = coresCheias" no monkey.jungle.
source "$(dirname "$0")/sdk.sh"

DEVICES="$CIQ_CONF/Devices"
falhou=0
for device in $(devices_do_manifest); do
    json="$DEVICES/$device/compiler.json"
    if [ ! -f "$json" ]; then
        echo "ERRO: $device: $json não existe." >&2
        falhou=1
        continue
    fi
    cores=$(python3 -I -c 'import json,sys
p=json.load(open(sys.argv[1])).get("palette")
print(len(p.get("colors", [])) if isinstance(p, dict) else 0)' "$json")
    if [ "$cores" = "64" ] &&
        ! grep -Eq "^[[:space:]]*$device\.excludeAnnotations[[:space:]]*=.*coresCheias" "$RAIZ/monkey.jungle"; then
        echo "ERRO: $device tem tela de 64 cores e falta no monkey.jungle:" >&2
        echo "      $device.excludeAnnotations = coresCheias" >&2
        falhou=1
    fi
done
exit $falhou
