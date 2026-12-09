#!/usr/bin/env python3
# Uso: python3 -I tools/checar-release.py <arquivo.prg.debug.xml>...
# Falha se o código compilado tiver medição, teste ou demonstração: alguma linha
# de código (pcToLineNum) num bloco (:medir), (:test) ou (:debug) de source/, num
# *Test.mc, em source-demo/ ou no UnitTests.mcgen gerado pelo -t. Vai pela
# linha, não pelo nome, porque
# Rabisco.desenhar tem o mesmo nome nas versões (:medir) e (:semMedir).
import os, re, sys
import xml.etree.ElementTree as ET

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ANOTACAO = re.compile(r"^\s*\(:[^)]*\b(medir|test|debug)\b[^)]*\)")


def sem_strings_e_comentarios(linha):
    linha = re.sub(r'"(\\.|[^"\\])*"', '""', linha)
    linha = re.sub(r"'(\\.|[^'\\])*'", "''", linha)
    return linha.split("//", 1)[0]


def blocos_proibidos():
    """{caminho absoluto: [(primeira, última linha)]} dos blocos (:medir) e (:test)."""
    blocos = {}
    pasta = os.path.join(RAIZ, "source")
    for nome in sorted(os.listdir(pasta)):
        if not nome.endswith(".mc"):
            continue
        caminho = os.path.join(pasta, nome)
        linhas = [sem_strings_e_comentarios(l) for l in open(caminho, encoding="utf-8")]
        i = 0
        while i < len(linhas):
            m = ANOTACAO.match(linhas[i])
            if not m:
                i += 1
                continue
            inicio, nivel, aberto, j = i + 1, 0, False, i
            while j < len(linhas):
                for ch in linhas[j]:
                    if ch == "{":
                        nivel += 1
                        aberto = True
                    elif ch == "}":
                        nivel -= 1
                if aberto and nivel == 0:
                    break
                if not aberto and ";" in linhas[j] and j > i:
                    break  # declaração sem bloco (const, var)
                j += 1
            blocos.setdefault(caminho, []).append((inicio, j + 1))
            i = j + 1
    return blocos


def checar(xml, blocos):
    erros = set()
    for e in ET.parse(xml).getroot().iter("entry"):
        arq, linha = e.get("filename"), e.get("lineNum")
        if arq is None or linha is None:
            continue
        base = os.path.basename(arq)
        if base.endswith("Test.mc") or base == "UnitTests.mcgen":
            erros.add(f"{base} (teste)")
            continue
        if os.sep + "source-demo" + os.sep in os.path.realpath(arq):
            erros.add(f"{base} (demonstração)")
            continue
        n = int(linha)
        for a, b in blocos.get(os.path.realpath(arq), []):
            if a <= n <= b:
                erros.add(f"{base}:{a}-{b} ({e.get('parent')}.{e.get('symbol')})")
    return sorted(erros)


def main():
    if len(sys.argv) < 2:
        sys.exit("Uso: tools/checar-release.py <arquivo.prg.debug.xml>...")
    blocos = {os.path.realpath(k): v for k, v in blocos_proibidos().items()}
    falhou = False
    for xml in sys.argv[1:]:
        erros = checar(xml, blocos)
        if erros:
            falhou = True
            print(f"ERRO: {xml}: código de medição, teste ou demonstração no build:", file=sys.stderr)
            for e in erros:
                print(f"      {e}", file=sys.stderr)
    sys.exit(1 if falhou else 0)


main()
