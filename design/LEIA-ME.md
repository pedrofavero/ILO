# ILO — pacote de design para desenvolvimento

Gerado em 08/12/2026. Reúne tudo o que foi aprovado: números (3 modelos de cada), dois pontos, coração, calendário, pegada e o pinguim com suas 10 poses.

## O que tem em cada pasta

| Pasta | Conteúdo | Para que serve |
| --- | --- | --- |
| `dados/` | `numeros.json`, `icones.json`, `pinguim.json`, `paleta.json` | Fonte da verdade: cada desenho como listas de pontos, com cor e espessura |
| `garmin/` | `jsonData/` (43 arquivos compactos) e `jsonData.xml` | Recursos prontos para copiar para `resources/` do projeto Connect IQ |
| `svg/` | Um SVG por desenho | Conferência visual e uso em site ou loja |
| `png/` | Um PNG com fundo transparente por desenho; pegada em 24, 32, 48, 64, 96 e 512 px | Imagens de referência e recurso de bitmap da pegada |
| `originais/` | As peças aprovadas como foram enviadas, mais a pegada em azul-bebê | Arquivo |
| `codigo/` | Os três geradores (`Numero`, `Icone`, `Pinguim`) e `gerar_pacote.js` | Referência do algoritmo; `node codigo/gerar_pacote.js` regenera `dados/`, `svg/` e `garmin/` |

## Como os desenhos estão guardados

Todo desenho é feito só de linhas retas curtas com ponta redonda. Não há curva nem preenchimento.

- **Linha:** lista de pontos `[x, y]` ligados em sequência.
- **Ponto:** bolinha cheia, com diâmetro igual à espessura da camada.
- **Espessura:** está na unidade do viewBox e escala junto com o desenho.
- **Para desenhar:** `escala = altura desejada ÷ altura do viewBox`. Trace cada segmento com a espessura × escala e pinte um círculo desse diâmetro em cada vértice, para imitar a ponta redonda da canetinha.

| Família | viewBox (largura × altura) | Origem |
| --- | --- | --- |
| Números | 76 × 112 | (-8, -6) |
| Ícones | 100 × 100 | (0, 0) |
| Pinguim | 120 × 140 | (0, 0) |

## Números

- Cada número de 0 a 9 tem três modelos: A, B e C. Espessura 7,5.
- Cores dos números: verde-menta `#8AFAC0`, rosa `#FB6EBA`, amarelo `#FFD94A`, azul `#62C8FF`, laranja `#FF9A1F`, roxo `#B690FF`, vermelho `#FD5044`.
- Sugestão de uso: na hora grande, sortear modelo e cor de cada número a cada troca de minuto. Nos números pequenos (passos, data, batimento), fixar o modelo A, que é o mais legível.
- Dois pontos: duas bolinhas rosa de diâmetro 14.
- Ponto de milhar e barra da data: continuam os originais (`originais/`). No relógio são uma bolinha e um traço inclinado.

## Ícones

| Ícone | Arquivo de dados | Cor |
| --- | --- | --- |
| Coração, modelo A | `garmin/jsonData/ILO_Coracao_A.json` | Vermelho `#FD5044` |
| Calendário, opção 5 | `garmin/jsonData/ILO_Calendario_5.json` | Laranja `#FF9A1F` (cor única, pode ser trocada) |
| Pegada | `png/icones/ILO_Pegada_<tamanho>.png` | Azul-bebê `#89CFF0` |

A pegada é o desenho original, mantido como imagem. Os outros dois são pontos, como os números.

## Pinguim

Sete fases seguem os passos do dia. Os limites valem para a meta de 10.000; para outra meta, use a coluna de porcentagem.

| Arquivo | Fase | Passos a partir de | % da meta |
| --- | --- | --- | --- |
| `ILO_Pinguim_01_sonolento` | Sonolento | 0 | 0% |
| `ILO_Pinguim_02_acordando` | Acordando | 1.000 | 10% |
| `ILO_Pinguim_03_aquecendo` | Aquecendo | 2.500 | 25% |
| `ILO_Pinguim_04_no_ritmo` | No ritmo | 4.000 | 40% |
| `ILO_Pinguim_05_empolgado` | Empolgado | 6.000 | 60% |
| `ILO_Pinguim_06_quase_la` | Quase lá | 8.000 | 80% |
| `ILO_Pinguim_07_meta_batida` | Meta batida | 10.000 | 100% |

Três estados especiais entram por cima da fase enquanto a condição durar. Ordem de prioridade sugerida: dormindo (modo sono), ofegante (batimento muito alto), sem bateria (bateria baixa).

Cores do pinguim: contorno creme `#F6F0DC`, rabisco da barriga `#949084`, bico e pés laranja `#FF9A1F`, acessórios vermelho `#FF5548`, suor e lágrima azul `#6EC6FF`. A camada `brilhoOculos` usa a cor do fundo (preto) por cima das lentes.

## Pasta `garmin/`

- Um arquivo JSON por desenho. Cada arquivo é uma lista de traços, na ordem em que devem ser pintados.
- Cada traço é `[cor, espessura × 10, x0, y0, x1, y1, ...]`, tudo em números inteiros.
- `cor` é o RGB em inteiro (por exemplo, 16711680 = `#FF0000`).
- As coordenadas estão em décimos de unidade, já com a origem no canto do viewBox (sem negativos).
- Um traço com um único par `x, y` é uma bolinha.
- Nos números, a cor gravada é só a sugerida: troque pela cor sorteada na hora de desenhar.
- `jsonData.xml` declara os 43 recursos. Carregue só o que está na tela (os números da hora e a pose atual do pinguim) para poupar memória.
- Confirme a sintaxe de `jsonData` e de carregamento de recurso na documentação do SDK instalado antes de usar.

## Prompt sugerido para o Codex

```text
Leia LEIA-ME.md deste pacote. Copie garmin/jsonData/ e garmin/jsonData.xml para
resources/ do projeto e os PNG da pegada para resources/drawables/.
Crie source/Rabisco.mc com uma função desenhar(dc, tracos, x, y, altura,
alturaViewBox, corOpcional): para cada traço [cor, espessura10, pontos...],
ajuste setPenWidth pela escala, ligue os pontos com drawLine e pinte um
fillCircle em cada vértice. Traço de um ponto só é uma bolinha.
Carregue cada recurso só quando ele entrar na tela e solte os que saíram.
A fase do pinguim vem de passos ÷ meta, pela tabela do LEIA-ME; os estados
especiais têm prioridade. Confirme cada API na documentação local do SDK.
```
