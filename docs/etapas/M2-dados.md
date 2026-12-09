# M2 — dados reais e fases do pinguim

Leia docs/SPEC.md e design/LEIA-ME.md antes de começar.

1. source/Dados.mc devolve o modelo preenchido. Confirme cada símbolo em
   bin/api.mir antes de usar:
   - hora: System.getClockTime(); 12 ou 24 h por
     System.getDeviceSettings().is24Hour
   - data: dia e mês de Time.Gregorian.info(Time.now(), ...)
   - passos e meta: ActivityMonitor.getInfo().steps e .stepGoal
   - batimento: Activity.getActivityInfo().currentHeartRate; se null, a
     amostra mais recente de ActivityMonitor.getHeartRateHistory(1, true),
     descartando ActivityMonitor.INVALID_HR_SAMPLE
   - bateria: System.getSystemStats().battery
   - não perturbe: System.getDeviceSettings().doNotDisturb
   - horário de dormir e acordar: UserProfile.getProfile()
   - batimento alto: topo da zona 3 em UserProfile.getHeartRateZones(...);
     reserva de 150 bpm
   Liste na resposta as permissões que entraram no manifest e o motivo.
2. source/Fase.mc, função pura fase(passos, meta, batimento, limiteAlto,
   bateria, dormindo, faseAnterior), nesta ordem de prioridade:
   - "dormindo" se não perturbe estiver ligado ou a hora estiver entre
     dormir e acordar
   - "ofegante" se batimento >= limiteAlto; só sai abaixo de limiteAlto - 10
   - "semBateria" se bateria <= 15
   - senão, pela razão passos / meta, com os limites do LEIA-ME:
     0%, 10%, 25%, 40%, 60%, 80% e 100%
   - passos ou meta null: fase "aquecendo"; meta 0 ou null: use 10.000
3. Testes (:test) para cada limite exato, cada null e a histerese do
   ofegante. tools/test.sh roda todos.
4. Dado ausente aparece como dois traços curtos no lugar do número.
5. Leia sensores uma vez por onUpdate; zonas e perfil em onShow.
6. Carregue só o JSON da fase atual e solte o anterior quando a fase mudar.

Aceite: os testes passam; no simulador, mudar passos, batimento, bateria e
não perturbe troca a pose conforme a tabela do LEIA-ME.
