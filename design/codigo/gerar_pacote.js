const fs=require('fs'),path=require('path');
// Regenera dados/, svg/ e garmin/ a partir dos três componentes desta pasta. Uso: node codigo/gerar_pacote.js
const P=__dirname+'/', OUT=path.join(__dirname,'..')+'/';
const mk=d=>fs.mkdirSync(OUT+d,{recursive:true});
['dados','svg/numeros','svg/icones','svg/pinguim','png/numeros','png/icones','png/pinguim','garmin/jsonData','originais','codigo'].forEach(mk);
function load(name){const src=fs.readFileSync(P+name+'.dc.html','utf8');const code=src.match(/<script type="text\/x-dc"[^>]*>([\s\S]*?)<\/script>/)[1];class DCLogic{constructor(p){this.props=p||{};}}return new Function('DCLogic',code+';return Component;')(DCLogic);}
const Numero=load('Numero'),Icone=load('Icone'),Pinguim=load('Pinguim');
const r1=n=>Math.round(n*10)/10;
function parse(d){const res={linhas:[],pontos:[]};if(!d||d==='M0 0')return res;
 for(const s of d.split('M').filter(Boolean)){
  if(/l0\.1 0$/.test(s)){const [x,y]=s.replace('l0.1 0','').trim().split(/\s+/).map(Number);res.pontos.push([r1(x),r1(y)]);continue;}
  const closed=/Z$/.test(s),parts=s.replace(/Z$/,'').split(/(?=[LQ])/);
  let cur=parts[0].trim().split(/\s+/).map(Number);const pts=[cur];
  for(const pp of parts.slice(1)){const n=pp.slice(1).trim().split(/\s+/).map(Number);
   if(pp[0]==='L'){cur=[n[0],n[1]];pts.push(cur);}
   else{const c=[n[0],n[1]],e=[n[2],n[3]];for(const t of [0.34,0.67,1]){const u=1-t;pts.push([u*u*cur[0]+2*u*t*c[0]+t*t*e[0],u*u*cur[1]+2*u*t*c[1]+t*t*e[1]]);}cur=e;}}
  if(closed)pts.push(pts[0].slice());
  if(pts.length===1){res.pontos.push([r1(pts[0][0]),r1(pts[0][1])]);continue;}
  res.linhas.push(pts.map(q=>[r1(q[0]),r1(q[1])]));}
 return res;}
// camada = {nome, cor, espessura, linhas:[[ [x,y].. ]], pontos:[[x,y]] (pontos = bolinhas de diâmetro = espessura)}
function camada(nome,d,cor,esp){const g=parse(d);return {nome,cor,espessura:esp,linhas:g.linhas,pontos:g.pontos};}
function svg(vb,camadas,px){let s=`<svg xmlns="http://www.w3.org/2000/svg" viewBox="${vb.join(' ')}" width="${px[0]}" height="${px[1]}" fill="none" stroke-linecap="round" stroke-linejoin="round">`;
 for(const c of camadas){let d='';for(const l of c.linhas)d+='M'+l.map(q=>q[0]+' '+q[1]).join('L');for(const q of c.pontos)d+='M'+q[0]+' '+q[1]+'l0.1 0';if(d)s+=`<path d="${d}" stroke="${c.cor}" stroke-width="${c.espessura}"/>`;}
 return s+'</svg>';}
const hex=c=>parseInt(c.slice(1),16);
function compacto(vb,camadas){const out=[];for(const c of camadas){for(const l of c.linhas){const a=[hex(c.cor),Math.round(c.espessura*10)];for(const q of l)a.push(Math.round((q[0]-vb[0])*10),Math.round((q[1]-vb[1])*10));out.push(a);}for(const q of c.pontos)out.push([hex(c.cor),Math.round(c.espessura*10),Math.round((q[0]-vb[0])*10),Math.round((q[1]-vb[1])*10)]);}return out;}
const rez=[];let nPts=0;
function salvar(grupo,nome,vb,camadas,px){fs.writeFileSync(`${OUT}svg/${grupo}/${nome}.svg`,svg(vb,camadas,px));const id=nome.replace(/[^A-Za-z0-9]/g,'_');const c=compacto(vb,camadas);c.forEach(a=>nPts+=(a.length-2)/2);fs.writeFileSync(`${OUT}garmin/jsonData/${id}.json`,JSON.stringify(c));rez.push(id);}
// ---- paleta
const PAL={verdeMenta:'#8AFAC0',rosa:'#FB6EBA',vermelho:'#FD5044',amarelo:'#FFD94A',azul:'#62C8FF',azulBebe:'#89CFF0',laranja:'#FF9A1F',roxo:'#B690FF',creme:'#F6F0DC',cremeApagado:'#949084',aguaPinguim:'#6EC6FF',bicoPinguim:'#FF9A1F',detalhePinguim:'#FF5548',fundo:'#000000'};
const coresNum=['#8AFAC0','#FB6EBA','#FFD94A','#62C8FF','#FF9A1F','#B690FF','#FD5044'];
fs.writeFileSync(OUT+'dados/paleta.json',JSON.stringify({cores:PAL,coresDosNumeros:coresNum,nota:'Cada número pode usar qualquer cor de coresDosNumeros; sorteie modelo e cor a cada troca de minuto.'},null,2));
// ---- números
const VBN=[-8,-6,76,112],numeros={viewBox:VBN,espessura:7.5,diametroDoisPontos:14,glifos:{}};
for(let dg=0;dg<10;dg++){numeros.glifos[dg]={};['A','B','C'].forEach((m,r)=>{const cor=coresNum[(dg+3*r)%7];const v=new Numero({digito:String(dg),modelo:m,cor}).renderVals();const c=[camada('traco',v.d,cor,7.5)];numeros.glifos[dg][m]={corSugerida:cor,linhas:c[0].linhas};salvar('numeros',`ILO_Numero_${dg}_${m}`,VBN,c,[304,448]);});}
{const v=new Numero({digito:':',cor:PAL.rosa}).renderVals();const c=[camada('pontos',v.dPontos,PAL.rosa,14)];numeros.glifos[':']={A:{corSugerida:PAL.rosa,pontos:c[0].pontos}};salvar('numeros','ILO_Dois_Pontos',VBN,c,[304,448]);}
fs.writeFileSync(OUT+'dados/numeros.json',JSON.stringify(numeros));
// ---- ícones
const VBI=[0,0,100,100],icones={viewBox:VBI,itens:{}};
function icone(nome,props){const v=new Icone(props).renderVals();const c=[camada('fino',v.d3,v.c3,3.6),camada('principal',v.d1,v.c1,6),camada('secundario',v.d2,v.c2,6),camada('bolinhas',v.dP,v.c2,10)].filter(x=>x.linhas.length||x.pontos.length);icones.itens[nome]={camadas:c};salvar('icones','ILO_'+nome,VBI,c,[512,512]);}
icone('Coracao_A',{tipo:'coracao',modelo:'A'});icone('Calendario_5',{tipo:'calendario',modelo:'5',cor:'#FF9A1F'});
icones.itens.Pegada={bitmap:'originais/ILO_Pegada_Azul_Bebe_APROVADA.png',nota:'Desenho original mantido; use os PNG de png/icones/ILO_Pegada_*.png como recurso de imagem.'};
fs.writeFileSync(OUT+'dados/icones.json',JSON.stringify(icones));
// ---- pinguim
const VBP=[0,0,120,140],fases=[['01','sonolento','sonolento',0],['02','acordando','acordando',1000],['03','aquecendo','aquecendo',2500],['04','no_ritmo','ritmo',4000],['05','empolgado','empolgado',6000],['06','quase_la','quaseLa',8000],['07','meta_batida','meta',10000],['08','especial_ofegante','ofegante',null],['09','especial_dormindo','dormindo',null],['10','especial_sem_bateria','semBateria',null]];
const ping={viewBox:VBP,fases:[]};
for(const [n,nome,h,min] of fases){const v=new Pinguim({humor:h}).renderVals();
 const c=[camada('rabisco',v.dRabisco,PAL.cremeApagado,2.4),camada('corpo',v.dCorpo,v.linha,5),camada('fino',v.dFino,v.linha,3.4),camada('olhos',v.dOlhos,v.linha,4.4),camada('olhosPonto',v.dPontos,v.linha,8.5),camada('oculos',v.dGrandes,v.linha,11),camada('brilhoOculos',v.dCorte,v.fundo,2.6),camada('bicoEPes',v.dBico,v.bico,4.4),camada('detalhe',v.dDetalhe,v.detalhe,4.4),camada('agua',v.dAgua,'#6EC6FF',3.6)].filter(x=>x.linhas.length||x.pontos.length);
 ping.fases.push({ordem:+n,nome,passosMinimos:min,percentualDaMeta:min==null?null:min/100,especial:min==null,camadas:c});salvar('pinguim',`ILO_Pinguim_${n}_${nome}`,VBP,c,[600,700]);}
fs.writeFileSync(OUT+'dados/pinguim.json',JSON.stringify(ping));
// ---- recursos Garmin
fs.writeFileSync(OUT+'garmin/jsonData.xml','<resources>\n'+rez.map(id=>`    <jsonData id="${id}" filename="jsonData/${id}.json"/>`).join('\n')+'\n</resources>\n');
console.log('itens',rez.length,'pontos',nPts);
