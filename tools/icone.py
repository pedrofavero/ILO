#!/usr/bin/env python3
# Uso: python3 -I tools/icone.py
# Ícone do launcher: copia os ícones prontos de design/icone/ILO_Icone_<px>.png
# (ou ILO_Icone_<L>x<A>.png, quando não é quadrado)
# (sem redimensionar) para os recursos de cada tamanho pedido pelos devices do
# manifest (launcherIcon no compiler.json) e reescreve, no monkey.jungle e no
# medir.jungle, o bloco de resourcePath por device.
#   - 40 px: resources/drawables/launcher_icon.png (base, sem linha no jungle);
#   - outros: resources-icone/<px>/drawables/ (ou <L>x<A>).
# Falha, sem mudar nada, se algum device pedir tamanho que não existe em design/icone/.
import json, os, platform, re, shutil, sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = 40
INICIO = "# Ícone do launcher por tamanho: gerado por tools/icone.py, não edite à mão."
FIM = "# Fim do ícone."
DRAWABLES = """<drawables xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="https://developer.garmin.com/downloads/connect-iq/resources.xsd">
    <bitmap id="LauncherIcon" filename="launcher_icon.png" dithering="none" />
</drawables>
"""


def pasta_devices():
    if platform.system() == "Darwin":
        conf = os.path.expanduser("~/Library/Application Support/Garmin/ConnectIQ")
    else:
        conf = os.path.expanduser("~/.Garmin/ConnectIQ")
    return os.path.join(conf, "Devices")


def devices_do_manifest():
    texto = open(os.path.join(RAIZ, "manifest.xml")).read()
    return re.findall(r'<iq:product\s+id="([^"]+)"', texto)


def tamanho(device):
    c = json.load(open(os.path.join(pasta_devices(), device, "compiler.json")))
    li = c["launcherIcon"]
    return li["width"], li["height"]


def nome(t):
    w, h = t
    return str(w) if w == h else f"{w}x{h}"


def origem(t):
    return os.path.join(RAIZ, "design", "icone", f"ILO_Icone_{nome(t)}.png")


def reescrever_bloco(jungle, linhas):
    caminho = os.path.join(RAIZ, jungle)
    texto = open(caminho).read()
    bloco = "\n".join([INICIO] + linhas + [FIM]) + "\n"
    padrao = re.compile(re.escape(INICIO) + r".*?" + re.escape(FIM) + r"\n?", re.S)
    if padrao.search(texto):
        texto = padrao.sub(lambda _: bloco, texto)
    else:
        texto = texto.rstrip("\n") + "\n\n" + bloco
    open(caminho, "w").write(texto)


def main():
    por_device = {d: tamanho(d) for d in devices_do_manifest()}
    faltando = sorted({(w, h) for w, h in por_device.values()
                       if not os.path.isfile(origem((w, h)))})
    if faltando:
        for w, h in faltando:
            quem = ", ".join(d for d, t in por_device.items() if t == (w, h))
            print(f"ERRO: não há ícone {w}x{h} em design/icone/ (pedido por: {quem}).",
                  file=sys.stderr)
        sys.exit(1)

    shutil.copyfile(origem((BASE, BASE)), os.path.join(RAIZ, "resources", "drawables", "launcher_icon.png"))
    pasta = os.path.join(RAIZ, "resources-icone")
    if os.path.isdir(pasta):
        shutil.rmtree(pasta)
    linhas = []
    for t in sorted({t for t in por_device.values() if t != (BASE, BASE)}):
        destino = os.path.join(pasta, nome(t), "drawables")
        os.makedirs(destino)
        shutil.copyfile(origem(t), os.path.join(destino, "launcher_icon.png"))
        open(os.path.join(destino, "drawables.xml"), "w").write(DRAWABLES)
    for d, t in sorted(por_device.items()):
        if t != (BASE, BASE):
            linhas.append(f"{d}.resourcePath = $({d}.resourcePath);resources-icone/{nome(t)}")
    for jungle in ("monkey.jungle", "medir.jungle"):
        reescrever_bloco(jungle, linhas)
    for d, (w, h) in sorted(por_device.items()):
        print(f"{d}: {w}x{h}")


main()
