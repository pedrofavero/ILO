# M4 — energia, always-on e memória

Leia docs/SPEC.md antes de começar.

1. Baixo consumo: um redesenho por minuto, sem timers. A v1 não tem
   animação.
2. AMOLED always-on: se System.getDeviceSettings() tiver
   requiresBurnInProtection e ele for true, em sleep desenhe só a hora, com
   a espessura mínima e em cinza-claro (#AAAAAA), e a camada "corpo" do
   pinguim se o total ficar abaixo de 10% dos pixels acesos. Desloque tudo
   até 4 px em uma direção que muda a cada minuto.
3. MIP em sleep: a mesma tela do modo ativo.
4. Meça por device o tempo de onUpdate e a memória de pico, e compare com o
   limite de watch face do device (compiler.json na pasta Devices do
   Connect IQ). Meta: pico até 60% do limite. Se passar, reduza o que fica
   carregado.
5. Remova System.println e código morto.

Aceite (o humano confere): alternar Low Power Mode no simulador troca os
layouts; em AMOLED o always-on não dispara alerta de burn-in; a resposta traz
a tabela de tempo e memória por device.
