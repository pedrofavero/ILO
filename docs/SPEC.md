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
- Lista de devices: a definir (M5); hoje o manifest tem só `fr245m`.

## Layout

Fundo preto. Posições em proporção do diâmetro `d` da tela; cada linha
centralizada na horizontal (M1).

| Elemento | Centro em y | Altura |
| --- | --- | --- |
| Data: ícone de calendário + DD/MM | 0,17 d | 0,075 d |
| Hora HH:MM (números + dois pontos) | 0,41 d | 0,27 d (números) |
| Pinguim | 0,665 d | 0,22 d |
| Rodapé: pegada + passos, coração + batimento | 0,84 d | 0,065 d |

- Nada essencial fora de um círculo de 92% do diâmetro.
- Barra da data: traço inclinado. Ponto de milhar: bolinha. Ambos com a
  mesma regra de espessura dos números.
- Formato da data: sem letras, ícone de calendário e dia/mês (assumido pela
  M1; decisão do humano em COMECE-AQUI.md).
- Hora em 12 ou 24 h conforme `is24Hour` do aparelho (M2).
- Dado ausente: dois traços curtos no lugar do número (M2).
- Espaçamento horizontal entre glifos e entre ícone e número: a definir.

## Desenhos (formato dos traços)

- Todo desenho é feito só de linhas retas curtas com ponta redonda; sem curva
  nem preenchimento.
- Recursos em `design/garmin/jsonData/` (43 arquivos) declarados em
  `design/garmin/jsonData.xml`. Cada arquivo é uma lista de traços na ordem de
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
| Ícones | 100 × 100 | coração A, calendário 5 |
| Pinguim | 120 × 140 | 10 poses |

- Dois pontos: duas bolinhas rosa de diâmetro 14 (`ILO_Dois_Pontos`).
- Pegada: PNG de `design/png/icones/ILO_Pegada_<24|32|48|64|96|512>.png`,
  não é traço.
- Nos números, a cor gravada é só sugestão: troca pela cor do sorteio.
- Carregar só o que está na tela e soltar o que saiu.

Sorteio (M3): a cada troca de minuto, cada um dos 4 números da hora recebe
modelo (A, B ou C) e cor entre as 7 de `coresDosNumeros`; números vizinhos
não repetem cor; o resultado vale até o minuto seguinte. Números pequenos
sempre no modelo A.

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
| Pinguim: contorno | creme `#F6F0DC` (creme ou verde-menta: a definir pelo humano) |
| Pinguim: rabisco da barriga | `#949084` |
| Pinguim: bico e pés | laranja `#FF9A1F` |
| Pinguim: acessórios | vermelho `#FF5548` |
| Pinguim: suor e lágrima | azul `#6EC6FF` |
| Pinguim: `brilhoOculos` | cor do fundo, por cima das lentes |

Mapeamento das cores em MIP de 64 cores: a definir (M5).

## Always-on

- Um redesenho por minuto, sem timers, sem animação (M4).
- AMOLED com `requiresBurnInProtection` verdadeiro, em sleep (M4):
  - só a hora, com a espessura mínima, em cinza-claro `#AAAAAA`;
  - a camada "corpo" do pinguim, se o total ficar abaixo de 10% dos pixels
    acesos;
  - tudo deslocado até 4 px, numa direção que muda a cada minuto.
- MIP em sleep: a mesma tela do modo ativo (M4).
- Memória de pico: até 60% do limite de watch face do device (M4).
