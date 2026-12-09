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
- Lista de devices: a definir (M5); hoje o manifest tem `fr245m` (MIP) e
  `venu3` (AMOLED), para conferir a tela nos dois tipos.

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
  com espessura × escala (mínimo 2 px, M1) e um círculo cheio desse diâmetro
  em cada vértice.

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
com `<device>.excludeAnnotations = coresCheias` (hoje: fr245m).
`tools/build.sh` chama `tools/checar-cores.sh`, que lê a paleta no
`compiler.json` de cada device do manifest e falha se faltar essa linha.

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
  - só a hora, com a espessura mínima, em cinza-claro `#AAAAAA`;
  - a camada "corpo" do pinguim, se o total ficar abaixo de 10% dos pixels
    acesos;
  - tudo deslocado até 4 px, numa direção que muda a cada minuto.
- MIP em sleep: a mesma tela do modo ativo (M4).
- Memória de pico: até 60% do limite de watch face do device (M4).
