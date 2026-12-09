# Etapa 6 — testes

Leia docs/SPEC.md antes de começar.

1. Gere docs/TEST_MATRIX.md: tabela device x modo (ativo, baixo consumo,
   always-on) x fase (as 10) com caixas de seleção, mais a lista de casos de
   borda de dados (nulos, limites, viradas de minuto e de dia).
2. Crie um modo demonstração só em build de debug ((:debug)): percorre as 10
   fases, uma por minuto, com dados falsos, para testar e fotografar no
   relógio real. Ele não pode existir no build de release.
3. Rode todos os testes e o build de release de todos os devices e reporte.
4. Para cada bug que o humano informar: escreva um teste que falha, corrija
   e mostre o teste passando. Em bug visual, descreva a causa antes de
   alterar.

Lista de conferência do humano:
- 00:00, 10:08, 11:11 e 23:59 sem corte em cada resolução
- formatos de 12 h e 24 h
- passos em 0, 999, 1.000, 9.999, 10.000 e 25.000 com a fase certa
- passos, meta e batimento nulos mostram traços, sem travar
- batimento no limite entra em ofegante e só sai 10 bpm abaixo
- bateria em 15% e em 16%
- não perturbe ligado mostra o pinguim dormindo
- virada do minuto muda os números; virada do dia zera os passos
- always-on em AMOLED continua visível no relógio real
- bateria em 24 horas, comparada com um watch face da Garmin
- leitura ao sol (MIP) e no escuro (AMOLED)
