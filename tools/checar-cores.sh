#!/usr/bin/env bash
# Uso: tools/checar-cores.sh   confere, pelo compiler.json de cada device do manifest,
# as anotações excluídas no monkey.jungle e no medir.jungle:
#   - tela de 64 cores (palette de 64 ou pixelFormat ARGB2222) exclui coresCheias; as outras, cores64;
#   - monkey.jungle exclui medir; medir.jungle, semMedir.
# A linha "<device>.excludeAnnotations" substitui a "base", então leva o conjunto todo.
source "$(dirname "$0")/sdk.sh"

python3 -I - "$CIQ_CONF/Devices" "$RAIZ" $(devices_do_manifest) <<'PY'
import json, os, re, sys
pasta, raiz, devices = sys.argv[1], sys.argv[2], sys.argv[3:]

def linhas(jungle):
    r = {}
    for l in open(os.path.join(raiz, jungle)):
        m = re.match(r"\s*([\w-]+)\.excludeAnnotations\s*=\s*(.*)", l)
        if m:
            r[m.group(1)] = {a.strip() for a in m.group(2).split(";") if a.strip()}
    return r

falhou = False
for jungle, medir in (("monkey.jungle", "medir"), ("medir.jungle", "semMedir")):
    regras = linhas(jungle)
    for d in devices:
        arq = os.path.join(pasta, d, "compiler.json")
        if not os.path.isfile(arq):
            print(f"ERRO: {d}: {arq} não existe.", file=sys.stderr); falhou = True; continue
        c = json.load(open(arq))
        p = c.get("palette")
        # ARGB2222 (MIP mais novos, sem "palette") também dá 64 cores: 00, 55, AA, FF.
        cores64 = (isinstance(p, dict) and len(p.get("colors", [])) == 64) or c.get("pixelFormat") == "ARGB2222"
        esperado = {"coresCheias" if cores64 else "cores64", medir}
        atual = regras.get(d, regras.get("base", set()))
        if atual != esperado:
            origem = d if d in regras else "base"
            print(f"ERRO: {jungle}: {d} ({'64 cores' if cores64 else 'cor cheia'}) precisa excluir {';'.join(sorted(esperado))}; "
                  f"a linha {origem} exclui {';'.join(sorted(atual)) or 'nada'}.", file=sys.stderr)
            print(f"      {d}.excludeAnnotations = {';'.join(sorted(esperado))}", file=sys.stderr)
            falhou = True
sys.exit(1 if falhou else 0)
PY
