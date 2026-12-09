# ILO — especificação do produto

Fontes: `design/LEIA-ME.md`, `design/dados/`, `docs/etapas/`. Onde uma regra
vem de uma etapa, a etapa está indicada entre parênteses.

## Produto

- Watch face gratuito para Garmin (Connect IQ, Monkey C), telas redondas.
- Números em letra de criança, ícones de canetinha e um pinguim que muda de
  fase conforme os passos do dia.
- Dados na tela: hora (HH:MM), data (dia/mês), passos, batimento.
- Sem texto na tela: só números e ícones aprovados.
- Nome do app: "ILO" (M5). Idiomas no manifest: eng, por.
- Devices (M5): todos os redondos com watch face, Connect IQ ≥ 3.2.0 e tela
  AMOLED ou MIP de 64 cores (105 hoje). Lista por resolução, excluídos e
  motivos em docs/RELEASE.md.
- Ícone do launcher: os ícones prontos de `design/icone/`
  (`ILO_Icone_<px>.png`, ou `<L>x<A>` quando não é quadrado), no tamanho do
  `launcherIcon` de cada device. `tools/icone.py` copia sem redimensionar e
  reescreve o bloco de `resourcePath` nos dois jungles; falha se faltar um
  tamanho. Rodar de novo ao mudar a lista de devices.

## Layout

Fundo preto. Posições em proporção do diâmetro `d` da tela; cada linha
centralizada na horizontal (M1).

| Elemento | Centro em y | Altura |
| --- | --- | --- |
| Data: ícone de calendário + DD/MM | 0,17 d | 0,09 d |
| Hora HH:MM (números + dois pontos) | 0,41 d | 0,27 d (números) |
| Pinguim | 0,662 d | 0,27 d |
| Rodapé: pegada + passos, coração + batimento | 0,84 d | 0,065 d |

- Pinguim: centro no meio do vão entre a base dos números da hora (0,510 d) e
  o topo da pegada (0,810 d), descontada a margem do viewBox; folga de cerca de
  0,020 d de cada lado.
- Rabisco da barriga (traços `#949084`): não é desenhado quando o pinguim tem
  menos de 90 px de altura (fr245m); acima disso, aparece.
- Pegada: desenhada em traços, como o coração, com a mesma altura dele e
  centrada na vertical com os números do rodapé.
- Nada essencial fora de um círculo de 92% do diâmetro.
- Barra da data: traço inclinado. Ponto de milhar: bolinha. Ambos com a
  mesma regra de espessura dos números.
- Formato da data: sem letras, ícone de calendário e dia/mês (assumido pela
  M1; decisão do humano em COMECE-AQUI.md).
- Hora em 12 ou 24 h conforme `is24Hour` do aparelho (M2). A hora não tem
  zero à esquerda: 1 dígito abaixo de 10 (9:23), 2 a partir de 10 (10:23), nos
  dois modos; em 24 h, meia-noite é 0:05. Minutos sempre com 2 dígitos. A
  linha da hora é centralizada pela largura real (3 ou 4 números + dois
  pontos); com 1 dígito na hora, ele usa o modelo e a cor da 2ª posição.
- Data sempre com 2 dígitos em dia e mês (08/12).
- Dado ausente: dois traços curtos no lugar do número, cada um numa célula de
  número, traço horizontal na meia altura dos números, com 0,30 da altura e a
  cor do dado (M2).
- Espaçamento horizontal, em fração da altura do próprio glifo (constantes em
  `source/Layout.mc`, ajustáveis após o simulador):
  - cada número avança 0,60 da altura;
  - os dois pontos avançam 0,30; barra da data e ponto de milhar usam o mesmo
    avanço;
  - ícone até o primeiro número: 1,10; vão entre os dois grupos do rodapé:
    0,60 (assumidos na M1).
  - Cada glifo fica centrado na sua célula de avanço.

## Desenhos (formato dos traços)

- Todo desenho é feito só de linhas retas curtas com ponta redonda; sem curva
  nem preenchimento.
- Recursos em `design/garmin/jsonData/` (44 arquivos, com `ILO_Pegada`)
  declarados em `resources/jsonData.xml`. Cada arquivo é uma lista de traços na ordem de
  pintura: `[cor, espessura × 10, x0, y0, x1, y1, ...]`, inteiros.
  - `cor`: RGB em inteiro.
  - Coordenadas em décimos de unidade do viewBox, origem no canto (sem
    negativos).
  - Traço com um único par x, y é uma bolinha de diâmetro = espessura.
- Para desenhar: `escala = altura desejada ÷ altura do viewBox`; cada segmento
  com largura `w` = espessura × escala, arredondada (mínimo 2 px, M1), e um
  círculo cheio em cada vértice que ocupa os mesmos `w` px da linha, nunca
  mais: `fillCircle` de raio r ocupa 2r + 1 px, então r = (w − 1) ÷ 2
  (`Traco.largura` e `Traco.raio`, testados de 2 a 12 px).
- Traço fino nos MIP (etapa 6, bug do fr245m): nos builds `(:cores64)`, traço
  com largura de 3 px ou menos (`Traco.FINO_MAX`) não tem círculo nos
  vértices, só as linhas, com as coordenadas arredondadas para pixel inteiro
  (`Traco.pixel`); traço de um ponto só vira um quadrado de w × w px
  (`Traco.canto`). Motivo: sem anti-alias, o `fillCircle` de raio 0,5 (w = 2)
  pinta mais largo que a linha e a data e o rodapé saíam com bolinhas. A regra
  vai pela largura: nos MIP pega data, rodapé, ícones e os traços finos do
  pinguim; a hora (4 px ou mais) fica de fora. `Traco.FINO_NO_PINGUIM` (true)
  desliga só a parte do pinguim. Nos `(:coresCheias)` (AMOLED) nada muda, nem
  no ativo nem no always-on (`Traco.comCirculo`).

| Família | viewBox (L × A) | Observação |
| --- | --- | --- |
| Números | 76 × 112 | 0–9, modelos A, B, C; espessura 7,5 |
| Ícones | 100 × 100 | coração A, calendário 5, pegada |
| Pinguim | 120 × 140 | 10 poses |

- Dois pontos: duas bolinhas rosa de diâmetro 14 (`ILO_Dois_Pontos`).
- Nos números, a cor gravada é só sugestão: troca pela cor do sorteio.
- Carregar só o que está na tela e soltar o que saiu.
- Pinguim: só o JSON da fase atual fica carregado; troca quando a fase muda (M2).

Sorteio (M3): a cada troca de minuto, cada um dos 4 números da hora recebe
modelo (A, B ou C) e cor entre as 7 de `coresDosNumeros`; números vizinhos
não repetem cor; o resultado vale até o minuto seguinte. Números pequenos
sempre no modelo A.
- Vizinhos: posições 1-2, 2-3 e 3-4 de H H M M, inclusive atravessando os
  dois pontos.
- Os números colados aos dois pontos (2ª e 3ª posições) nunca são rosa; com
  hora de 1 dígito, ele é a 2ª posição e segue a mesma regra.
- Escolha uniforme entre as cores permitidas em cada posição.
- Determinístico: semente = minuto absoluto (`Time.now().value() / 60`)
  embaralhado por multiplicação inteira (`Sorteio.semente`); recriar o watch
  face no mesmo minuto dá o mesmo resultado.
- As 7 cores continuam distintas depois de `Cores.mapear` (teste em cada
  device).
- Dois pontos sempre rosa, com a cor passada explicitamente.

## Fases do pinguim

Sete fases pela razão passos ÷ meta (meta 0 ou null → 10.000):

| Arquivo | Fase | Passos (meta 10.000) | % da meta |
| --- | --- | --- | --- |
| `ILO_Pinguim_01_sonolento` | Sonolento | 0 | 0% |
| `ILO_Pinguim_02_acordando` | Acordando | 1.000 | 10% |
| `ILO_Pinguim_03_aquecendo` | Aquecendo | 2.500 | 25% |
| `ILO_Pinguim_04_no_ritmo` | No ritmo | 4.000 | 40% |
| `ILO_Pinguim_05_empolgado` | Empolgado | 6.000 | 60% |
| `ILO_Pinguim_06_quase_la` | Quase lá | 8.000 | 80% |
| `ILO_Pinguim_07_meta_batida` | Meta batida | 10.000 | 100% |

Estados especiais, por cima da fase, nesta prioridade (M2):

1. `ILO_Pinguim_09_especial_dormindo`: não perturbe ligado ou hora entre
   dormir e acordar do perfil.
2. `ILO_Pinguim_08_especial_ofegante`: batimento ≥ limite alto (topo da zona
   3; sem zonas, 150 bpm); só sai abaixo de limite − 10.
3. `ILO_Pinguim_10_especial_sem_bateria`: bateria ≤ 15%.

Passos ou meta null: fase "aquecendo" (M2).

Dados (M2): sensores lidos uma vez por `onUpdate`; perfil (dormir, acordar) e
zonas de batimento em `onShow`. Batimento: `currentHeartRate`, senão a amostra
válida mais recente do histórico. Permissão no manifest: `UserProfile`.

## Cores

| Uso | Cor |
| --- | --- |
| Fundo | `#000000` |
| Números da hora (sorteio) | `#8AFAC0` `#FB6EBA` `#FFD94A` `#62C8FF` `#FF9A1F` `#B690FF` `#FD5044` |
| Dois pontos | rosa `#FB6EBA` |
| Data (números) | verde-menta `#8AFAC0` (M3) |
| Passos (números) | azul-bebê `#89CFF0` (M3) |
| Batimento (números) | vermelho `#FD5044` (M3) |
| Coração | vermelho `#FD5044` |
| Calendário | laranja `#FF9A1F` |
| Pegada | azul-bebê `#89CFF0` |
| Pinguim: contorno | creme `#F6F0DC`, como nos arquivos do pacote |
| Pinguim: rabisco da barriga | `#949084` |
| Pinguim: bico e pés | laranja `#FF9A1F` |
| Pinguim: acessórios | vermelho `#FF5548` |
| Pinguim: suor e lágrima | azul `#6EC6FF` |
| Pinguim: `brilhoOculos` | cor do fundo, por cima das lentes |

Telas de 64 cores (componentes 00, 55, AA, FF): cada cor vai para um tom
próprio da grade. Não há API que informe a profundidade de cor em tempo de
execução, então a tabela é escolhida na compilação: `Cores.mapear` tem uma
versão `(:coresCheias)` (identidade) e uma `(:cores64)`, e o `monkey.jungle`
exclui a que o device não usa. Cada device MIP de 64 cores entra no jungle
com `<device>.excludeAnnotations = coresCheias`. Conta como 64 cores o device
com `palette` de 64 cores no `compiler.json` ou, nos MIP mais novos sem
`palette`, com `pixelFormat` `ARGB2222` (M5); nos dois casos a grade é a mesma
(00, 55, AA, FF).
`tools/build.sh` chama `tools/checar-cores.sh`, que lê a paleta no
`compiler.json` de cada device do manifest e falha se a linha do device no
`monkey.jungle` ou no `medir.jungle` não excluir o conjunto certo (a linha
do device substitui a `base`, então repete também `medir` ou `semMedir`).

| Cor | Original | 64 cores |
| --- | --- | --- |
| Verde-menta | `#8AFAC0` | `#AAFFAA` |
| Rosa | `#FB6EBA` | `#FF55AA` |
| Amarelo | `#FFD94A` | `#FFFF55` |
| Azul | `#62C8FF` | `#55AAFF` |
| Laranja | `#FF9A1F` | `#FFAA00` |
| Roxo | `#B690FF` | `#AA55FF` |
| Vermelho | `#FD5044` | `#FF5555` |
| Azul-bebê | `#89CFF0` | `#AAFFFF` |
| Creme (contorno do pinguim) | `#F6F0DC` | `#FFFFFF` |
| Rabisco da barriga | `#949084` | `#AAAAAA` |
| Acessórios do pinguim | `#FF5548` | `#FF5555` (igual ao vermelho) |
| Suor e lágrima | `#6EC6FF` | `#55FFFF` |

Vermelho e acessórios do pinguim dividem o mesmo tom de propósito: já são
quase a mesma cor no original.

## Always-on

- Um redesenho por minuto, sem timers, sem animação (M4).
- AMOLED com `requiresBurnInProtection` verdadeiro, em sleep (M4):
  - só a hora, com a espessura mínima (2 px, `Traco.ESPESSURA_MINIMA`) em
    todos os traços;
  - cores: a hora mantém as cores do sorteio e os dois pontos ficam rosa;
    o corpo do pinguim fica creme. Decisão do humano na M4, no lugar do
    cinza-claro `#AAAAAA` da etapa; se o verificador de burn-in acusar
    alerta por causa das cores, volta para `#AAAAAA`;
  - a camada "corpo" do pinguim (nos arquivos: traços creme `#F6F0DC` com
    espessura 5, `Layout.PINGUIM_CORPO_ESPESSURA10`), se a hora e o corpo
    juntos ficarem abaixo de 10% da área da tela redonda (estimativa de
    `Protecao.acesos`: cada segmento como retângulo e uma bolinha em cada
    vértice);
  - tudo deslocado pelos cantos de um quadrado de 4 px centrado na posição
    original, (−2,−2) → (2,−2) → (2,2) → (−2,2), um canto por minuto
    absoluto: cada minuto anda 4 px e a direção gira 90°.
- MIP, ou AMOLED sem `requiresBurnInProtection`, em sleep: a mesma tela do
  modo ativo (M4).
- Memória de pico: até 60% do limite de watch face do device (M4).
- Medição: `tools/medir.sh <device>` compila com `medir.jungle`, que liga as
  versões `(:medir)` de `Medida` e `Rabisco.desenhar` (o build normal usa as
  `(:semMedir)`; a de `Medida` é vazia). Fecha o simulador e qualquer
  `monkeydo`, roda em primeiro plano com limite de tempo e grava a saída em
  `bin/<device>-medir.txt`. O app percorre sozinho as 10 poses no modo ativo
  (um redesenho de carga e um em cada modo de desenho: tudo, só linhas, só
  círculos, nada, sem anti-alias), entra no sono por `onEnterSleep` com um
  minuto diferente por redesenho e sai com `System.exit`. O script resume
  pico de memória, tempo por modo sem carga de recurso, tempo no sono e
  pixels acesos.

## Modo demonstração (etapa 6)

- Só em build de debug, para testar e fotografar: `tools/demo.sh <device>`
  gera `bin/<device>-demo.prg` com `-f "monkey.jungle;demo.jungle"`.
- Percorre as 10 poses, uma por minuto (minuto absoluto % 10), com passos,
  batimento, bateria e não perturbe falsos passados por `Fase.fase`; hora e
  data continuam as reais. Dados em `source/Demo.mc`, testados em
  `source/DemoTest.mc`.
- Chave por pasta de código: o `monkey.jungle` e o `medir.jungle` usam
  `source;source-demo/desligado` (`ModoDemo.LIGADO` falso); o `demo.jungle`
  troca para `source-demo/ligado`. `Demo`, o `ModoDemo` ligado e a chamada em
  `ILOView` são `(:debug)`: não existem no build de release (`-r`), e
  `tools/checar-release.py` falha se aparecerem.

## Desempenho

Medido na M4 com `tools/medir.sh`, no simulador (o tempo no relógio pode ser
outro; a proporção entre as partes é o que orienta as decisões). Tela típica:
10:23, 14/03, 6.789 passos, 72 bpm.

| | venu3 (AMOLED 454 px) | fr245m (MIP 240 px) |
| --- | --- | --- |
| Pico de memória do app (build de medição) | 36.416 B de 126.784 B = 28,7% | 40.736 B de 94.016 B = 43,3% |
| Redesenho completo, sem carga de recurso | 185 ms | 12 ms |
| Só linhas / só círculos / nenhum dos dois | 57 / 160 / 13 ms | 10 / 11 / 9 ms |
| Tudo sem anti-alias | 89 ms | 13 ms |
| Redesenho com carga de recurso | 187 ms | 16 ms |
| Always-on (sono), redesenho | 73 ms | sem layout always-on |
| Pixels acesos no always-on | hora até 1,24%; hora + corpo até 2,06% | — |
| Chamadas por redesenho | ~725 `drawLine`, ~782 `fillCircle` | ~709 `drawLine`, ~766 `fillCircle` |

Representantes das resoluções novas (M5, `tools/medir.sh`, mesma tela típica):

| Device | Tela | Pico de memória | Redesenho completo | Always-on: tempo / pixels acesos |
| --- | --- | --- | --- | --- |
| fr255s | MIP 218 px | 36.632 B de 126.784 B = 28,9% | 11 ms | — |
| fenix6 | MIP 260 px | 40.896 B de 110.400 B = 37,0% | 13 ms | — |
| enduro | MIP 280 px | 40.984 B de 110.400 B = 37,1% | 13 ms | — |
| venu2s | AMOLED 360 px | 36.536 B de 126.784 B = 28,8% | 135 ms | 54 ms / hora + corpo até 2,78% |
| vivoactive5 | AMOLED 390 px | 35.824 B de 126.784 B = 28,3% | 13 ms | 8 ms / hora + corpo até 2,57% |
| fr265 | AMOLED 416 px | 36.600 B de 126.784 B = 28,9% | 145 ms | 55 ms / hora + corpo até 2,34% |
| fenix9pro51mm | AMOLED 466 px | 36.544 B de 126.784 B = 28,8% | 149 ms | 55 ms / hora + corpo até 1,93% |
| vivoactive3m | MIP 240 px, CIQ 3.2.0 | 40.592 B de 94.016 B = 43,2% | 12 ms | — |
| fenix7s | MIP 240 px, ARGB2222 | 36.576 B de 126.784 B = 28,8% | 110 ms | — |
| venu | AMOLED 390 px, CIQ 3.3 | 39.696 B de 519.872 B = 7,6% | 13 ms | 9 ms / hora + corpo até 2,47% |
| d2air | AMOLED 390 px, CIQ 3.2.1 | 40.344 B de 519.872 B = 7,8% | 13 ms | 9 ms / hora + corpo até 2,49% |

- No venu3 o custo está nos `fillCircle` com anti-alias (~0,2 ms cada no
  simulador); no fr245m o anti-alias não muda o tempo.
- BufferedBitmap (`Graphics.createBufferedBitmap`, desenhar a tela num
  bitmap só quando ela muda e copiar nos outros redesenhos): testado e
  descartado. A cópia levou ~15 ms, mas o redesenho dentro do bitmap levou
  ~1.160 ms, cerca de 6 vezes o desenho direto, e o redesenho de cada minuto
  sempre muda a hora.
- Reserva, não aplicada: pular o círculo em vértices quase colineares. Com
  limite de 10°, ~309 `fillCircle` a menos por tela (estimativa: 185 → ~125 ms
  no venu3). Muda o traço definido em "Desenhos" (círculo em cada vértice) e
  pode deixar um entalhe de até ~0,7 px nas juntas da hora do venu3; só com
  aprovação do humano.
