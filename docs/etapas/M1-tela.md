# M1 — tela com dados fixos

Leia docs/SPEC.md e design/LEIA-ME.md antes de começar.

1. Copie design/garmin/jsonData/ e design/garmin/jsonData.xml para
   resources/. Copie design/png/icones/ILO_Pegada_*.png para
   resources/drawables/ e declare-os. Confirme na documentação local a
   sintaxe de jsonData e de bitmap antes de escrever.
2. source/Rabisco.mc: função desenhar(dc, tracos, x, y, altura,
   alturaViewBox, corOpcional). Cada traço é
   [cor, espessura10, x0, y0, x1, y1, ...] em décimos de unidade.
   Escala = altura / alturaViewBox. Para cada traço: setPenWidth pela escala
   (mínimo 2 px), drawLine entre os pontos e fillCircle em cada vértice.
   Traço com um ponto só é uma bolinha. Se corOpcional vier, ela substitui
   a cor do traço.
3. source/Layout.mc: posições em proporção do diâmetro d da tela.
   - data (calendário + DD/MM): centro em y = 0,17 d; altura 0,075 d
   - hora HH:MM: centro em y = 0,41 d; altura dos números 0,27 d
   - pinguim: centro em y = 0,665 d; altura 0,22 d
   - rodapé (pegada + passos, coração + batimento): centro em y = 0,84 d;
     altura 0,065 d
   Cada linha fica centralizada na horizontal. Nada essencial fora de um
   círculo de 92% do diâmetro.
4. source/Tela.mc compõe tudo; a View só chama Tela.desenhar(dc, modelo).
   Em M1 o modelo é fixo: 10:08, 08/12, 6.240 passos, 72 bpm, pinguim na
   fase "empolgado", números da hora nos modelos A, B, C e B, em cores
   diferentes.
5. Sem texto de fonte do sistema: só números e ícones do pacote. A barra da
   data é um traço inclinado e o ponto de milhar é uma bolinha, com a mesma
   regra de espessura dos números.
6. Fundo preto. Ative anti-alias quando o device suportar (verifique com
   `has`).
7. Compile para todos os devices e corrija até zero erros.

Aceite (o humano confere no simulador): a tela bate com a referência
design/png/ em proporção, nada é cortado e cada desenho é idêntico ao PNG
correspondente.
Fora do escopo: dados reais, sorteio, always-on.
