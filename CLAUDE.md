# ILO — watch face Connect IQ

## Projeto
Watch face gratuito para Garmin em Monkey C. Números em letra de criança,
ícones de canetinha e um pinguim que muda de fase conforme os passos do dia.
- Fonte da verdade do design: design/LEIA-ME.md, design/dados/ e design/garmin/ (pacote aprovado)
- Fonte da verdade do produto: docs/SPEC.md
- Etapas de trabalho: docs/etapas/ (uma por sessão, na ordem)
- Devices: os 105 do manifest (lista e motivos em docs/RELEASE.md); fr245m (MIP) e venu3 (AMOLED) para conferir
- Ícone: tools/icone.py, ao mudar a lista de devices
- Release: tools/release.sh (gera bin/ILO.iq)

## Comandos
- Compilar um device:   tools/build.sh <device>
- Compilar todos:       tools/build.sh
- Rodar no simulador:   tools/run.sh <device>   (o humano confere o visual)
- Testes:               tools/test.sh <device>
- Medir tempo/memória:  tools/medir.sh <device>   (sozinho; fecha o simulador e resume)
- Modo demonstração:    tools/demo.sh <device>    (debug, 10 poses; nunca para a loja)

## Regras obrigatórias
1. Depois de qualquer mudança em source/ ou resources/, compile para TODOS os
   devices. Só encerre a tarefa com zero erros e zero avisos novos.
2. Nunca invente API. Antes de usar classe ou método do Toybox que ainda não
   aparece no repositório, confirme na documentação local do SDK ou em
   bin/api.mir (caminhos em docs/SDK_PATHS.md). Se não achar, pare e pergunte.
3. Todo dado de sensor pode ser null: steps, stepGoal, currentHeartRate,
   histórico, perfil do usuário. Use `has` para APIs ausentes em algum device.
4. Proibido número fixo de pixel. Toda posição e tamanho deriva de
   dc.getWidth()/dc.getHeight() pelas proporções de docs/SPEC.md.
5. onUpdate não cria arrays, strings ou objetos em laço. Recursos e geometria
   são preparados em onLayout/onShow e guardados em campos.
6. Baixo consumo: um redesenho por minuto, sem timers.
7. AMOLED always-on: em sleep, com requiresBurnInProtection verdadeiro, desenhe
   o layout always-on da SPEC (menos de 10% dos pixels acesos, traço fino,
   deslocamento de até 4 px por minuto).
8. Lógica pura (fase do pinguim, sorteio de modelo e cor) fica em módulos sem
   Dc e sem leitura de sensor, cobertos por testes (:test).
9. Tipagem estrita do Monkey C em todo arquivo novo (compilação com -l 3).
10. Os desenhos vêm só dos arquivos de design/garmin/jsonData e dos PNG da
    pegada. Não redesenhe, não simplifique e não invente formas. Não altere
    nada dentro de design/.
11. Carregue um recurso de desenho só quando ele entrar na tela e solte o
    que saiu.
12. Sem texto na tela: só números e ícones aprovados.
13. Não altere o UUID do manifest. Não versione a chave de desenvolvedor. Nunca compile com chave
    descartável; se a chave não for encontrada, pare e avise.
14. Uma etapa por sessão, um commit por etapa, mensagem em português.

## Estilo
- Um módulo ou classe por arquivo em source/.
- Comentários curtos, só onde a intenção não é óbvia.

## Ao terminar cada etapa, responda com
- Arquivos alterados.
- Resultado da compilação por device.
- Lista objetiva do que o humano deve conferir no simulador.
- Suposições feitas e dúvidas em aberto.
