#!/usr/bin/env bash
# Uso: tools/medir.sh <device>
# Compila o build de medição (medir.jungle), roda no simulador até o app se
# encerrar sozinho e resume tempo de onUpdate, memória e pixels acesos.
# Fecha antes o simulador e qualquer monkeydo aberto. Saída bruta: bin/<device>-medir.txt
source "$(dirname "$0")/sdk.sh"
exigir_chave
if [ $# -lt 1 ]; then echo "Uso: tools/medir.sh <device>" >&2; exit 1; fi
device="$1"
cd "$RAIZ"
mkdir -p bin
"$SDK_BIN/monkeyc" -f medir.jungle -d "$device" -o "bin/$device-medir.prg" \
    -y "$CIQ_KEY" -l 3 -w

fechar_simulador() {
    pkill -f "$SDK_BIN/monkeydo" 2>/dev/null || true
    pkill -f "monkeybrains.jar" 2>/dev/null || true
    pkill -f "$SDK_BIN/shell" 2>/dev/null || true
    pkill -f "ConnectIQ.app/Contents/MacOS/simulator" 2>/dev/null || true
    sleep 2
}

# Um monkeydo antigo ou um app travado no simulador impede a saída.
fechar_simulador
abrir_simulador

LIMITE_SEGUNDOS=300
saida="bin/$device-medir.txt"
"$SDK_BIN/monkeydo" "bin/$device-medir.prg" "$device" > "$saida" 2>&1 &
pid=$!
inicio=$SECONDS
while kill -0 "$pid" 2>/dev/null && ! grep -q "^MEDIR fim" "$saida"; do
    if (( SECONDS - inicio >= LIMITE_SEGUNDOS )); then
        fechar_simulador
        cat "$saida"
        echo "medição passou de $LIMITE_SEGUNDOS s; simulador fechado" >&2
        exit 1
    fi
    sleep 1
done
# O app já saiu (System.exit); se o monkeydo continuar aberto, é encerrado.
sleep 2
if kill -0 "$pid" 2>/dev/null; then
    kill "$pid" 2>/dev/null || true
fi
{ wait "$pid"; } 2>/dev/null || true

python3 -I - "$device" "$saida" <<'PY'
import re, sys
from statistics import mean
device, arq = sys.argv[1], sys.argv[2]
linhas = [l.strip() for l in open(arq, errors="replace") if l.startswith("MEDIR")]
if not any(l.startswith("MEDIR fim") for l in linhas):
    sys.exit(f"{device}: a medição não terminou; veja {arq}")
kv = lambda l: dict(re.findall(r"(\w+)=(\S+)", l))
ini = kv(next(l for l in linhas if l.startswith("MEDIR inicio")))
passos_ativo = int(ini["passos_ativo"])
reg = [kv(l) | {"estado": l.split()[1]} for l in linhas if " passo=" in l]
for r in reg:
    for c in ("passo", "linhas", "circulos", "t", "pico", "total"):
        r[c] = int(r[c])
pico = max(r["pico"] for r in reg); total = reg[-1]["total"]
print(f"\n{device}  requiresBurnInProtection={ini['burn']}")
print(f"memória do app: pico {pico} B de {total} B = {100*pico/total:.1f}% (meta: até 60%)")

ativo = [r for r in reg if r["passo"] < passos_ativo]
print("\nmodo ativo, redesenhos sem carga de recurso:")
print(f"| {'modo':<12} | {'n':>3} | {'t médio ms':>10} | {'t máx ms':>8} | {'drawLine':>8} | {'fillCircle':>10} |")
print(f"| {'-'*12} | {'-'*3} | {'-'*10} | {'-'*8} | {'-'*8} | {'-'*10} |")
for modo in ("tudo", "so_linhas", "so_circulos", "nada", "sem_aa"):
    rs = [r for r in ativo if r["modo"] == modo and r["carregou"] == "false"]
    if rs:
        t = [r["t"] for r in rs]
        print(f"| {modo:<12} | {len(rs):>3} | {mean(t):>10.1f} | {max(t):>8} | "
              f"{round(mean(r['linhas'] for r in rs)):>8} | {round(mean(r['circulos'] for r in rs)):>10} |")
carga = [r["t"] for r in ativo if r["carregou"] == "true"]
if carga:
    print(f"redesenhos com carga de recurso: {len(carga)}, t médio {mean(carga):.1f} ms, máx {max(carga)} ms")

sono = [r for r in reg if r["passo"] >= passos_ativo and r["estado"] == "sono"]
if sono:
    t = [r["t"] for r in sono]
    print(f"\nsono (always-on): {len(sono)} redesenhos, t médio {mean(t):.1f} ms, máx {max(t)} ms")
    ac = [kv(l) for l in linhas if l.startswith("MEDIR acesos")]
    if ac:
        print(f"pixels acesos: hora até {max(float(x['hora']) for x in ac):.2f}%, "
              f"hora + corpo até {max(float(x['hora_corpo']) for x in ac):.2f}% (limite 10%)")
else:
    print("\nsono: sem layout always-on neste device (a tela do sono é a do modo ativo)")
PY
