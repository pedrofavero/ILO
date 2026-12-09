import json,subprocess,sys
from PIL import Image
P=json.load(open('ILO pacote de design/dados/pinguim.json'))
f=[x for x in P['fases'] if x['nome']=='no_ritmo'][0]
print([ (c['nome'],c['cor'],c['espessura']) for c in f['camadas']])
cam=[c for c in f['camadas'] if c['nome']!='rabisco']
xs=[];ys=[]
for c in cam:
    for l in c['linhas']:
        for x,y in l: xs.append(x);ys.append(y)
    for x,y in c['pontos']: xs.append(x);ys.append(y)
def svg(px,eng):
    # eng = fator de engrossar o traço
    m=5*eng/2+1
    x0,x1,y0,y1=min(xs)-m,max(xs)+m,min(ys)-m,max(ys)+m
    w,h=x1-x0,y1-y0; L=max(w,h); ox=x0-(L-w)/2; oy=y0-(L-h)/2
    s=f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{ox} {oy} {L} {L}" width="{px}" height="{px}" fill="none" stroke-linecap="round" stroke-linejoin="round">'
    for c in cam:
        d=''
        for l in c['linhas']: d+='M'+'L'.join(f'{x} {y}' for x,y in l)
        for x,y in c['pontos']: d+=f'M{x} {y}l0.1 0'
        s+=f'<path d="{d}" stroke="{c["cor"]}" stroke-width="{c["espessura"]*eng}"/>'
    return s+'</svg>'
sizes=[24,30,33,35,38,40,54,56,60,61,65,70]
for px in sizes:
    eng=1.5 if px<=40 else 1.25
    open('icone/t.svg','w').write(svg(px*4,eng))
    subprocess.run(['rsvg-convert','icone/t.svg','-o','icone/t.png'],check=True)
    Image.open('icone/t.png').resize((px,px),Image.LANCZOS).save(f'icone/ILO_Icone_{px}.png')
open('icone/t.svg','w').write(svg(400,1.25)); subprocess.run(['rsvg-convert','icone/t.svg','-o','icone/ILO_Icone_400.png'],check=True)
prev=Image.new('RGB',(1000,420),'black')
prev.paste(Image.open('icone/ILO_Icone_400.png'),(10,10),Image.open('icone/ILO_Icone_400.png'))
a=Image.open('icone/ILO_Icone_40.png').resize((320,320),Image.NEAREST);prev.paste(a,(430,50),a)
x=780
for px in (70,40,30):
    i=Image.open(f'icone/ILO_Icone_{px}.png');prev.paste(i,(x,180),i);x+=px+15
prev.save('icone/previa.png')
