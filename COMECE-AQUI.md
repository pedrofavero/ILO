# ILO — comece aqui

Este kit entra na raiz do projeto do watch face. Ele traz as regras do
projeto (CLAUDE.md), as etapas de trabalho (docs/etapas/) e o design aprovado
(design/).

## Antes do Claude Code

1. Instale o Connect IQ SDK Manager, baixe o SDK mais recente e os aparelhos
   que você quer na primeira versão.
2. Instale o VS Code e a extensão Monkey C. Rode "Monkey C: Verify
   Installation" e "Monkey C: Generate a Developer Key".
3. Rode "Monkey C: New Project": Watch Face, modelo Simple, nome ILO.
   Execute com F5 e confirme que o relógio de exemplo aparece no simulador.
4. Copie o conteúdo deste kit para a pasta do projeto. CLAUDE.md, docs/ e
   design/ ficam ao lado de manifest.xml.
5. Na pasta do projeto, rode: git init
6. Coloque a sua chave de desenvolvedor (.der) em
   ~/.garmin-keys/developer_key, o caminho padrão dos scripts de tools/.
   Para usar outro caminho, defina a variável de ambiente CIQ_KEY.

## Com o Claude Code

Abra o terminal na pasta do projeto e rode: claude

Dê uma etapa por sessão, nesta ordem. Só avance quando o aceite da etapa
estiver cumprido; use /clear entre uma etapa e outra.

| Ordem | Mensagem para o Claude Code |
| --- | --- |
| 1 | Execute docs/etapas/0-preparar.md |
| 2 | Execute docs/etapas/M1-tela.md |
| 3 | Execute docs/etapas/M2-dados.md |
| 4 | Execute docs/etapas/M3-sorteio.md |
| 5 | Execute docs/etapas/M4-energia.md |
| 6 | Execute docs/etapas/M5-aparelhos.md |
| 7 | Execute docs/etapas/6-testes.md |
| 8 | Execute docs/etapas/7-loja.md |

## Pontos que você decide antes da M1

- Data sem letras (ícone de calendário e dia/mês). É o que a M1 assume.
- Cor do contorno do pinguim: creme, como está, ou verde-menta.
- Cores dos números pequenos. A M3 assume data em verde-menta, passos em
  azul-bebê e batimento em vermelho.
