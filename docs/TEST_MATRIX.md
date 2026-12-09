# ILO — matriz de testes

Marque `[x]` quando a tela estiver certa: nada cortado fora do círculo de
92%, cores da SPEC, pose certa do pinguim, números do rodapé alinhados.

## Como testar

- Dados reais e simulados: `tools/run.sh <device>`; no simulador, menu
  *Simulation* para passos, meta, batimento, bateria, hora, 12/24 h, não
  perturbe e *Low Power Mode* (entra e sai do sono).
- As 10 poses em sequência, uma por minuto, com dados falsos coerentes:
  `tools/demo.sh <device>` (build de debug, só para teste e fotos).
- Lógica: `tools/test.sh <device>`.

Modos:
- **ativo**: depois do gesto de pulso (`onExitSleep`).
- **baixo consumo**: sono em MIP, ou em AMOLED sem `requiresBurnInProtection`:
  a mesma tela do ativo, redesenhada uma vez por minuto.
- **always-on**: sono em AMOLED com `requiresBurnInProtection`: só a hora e o
  corpo do pinguim, traço de 2 px, deslocamento de 4 px por minuto.

`—` = o modo não existe no device. Cada linha vale pelos outros devices da
mesma resolução e tipo de tela (lista em docs/RELEASE.md).

## Device × modo × fase

| Device | Tela | Modo | 01 sonolento | 02 acordando | 03 aquecendo | 04 no ritmo | 05 empolgado | 06 quase lá | 07 meta | 08 ofegante | 09 dormindo | 10 sem bateria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| fr255s | MIP 218, 64 cores | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fr255s | MIP 218, 64 cores | baixo consumo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fr255s | MIP 218, 64 cores | always-on | — | — | — | — | — | — | — | — | — | — |
| fr245m | MIP 240, 64 cores | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fr245m | MIP 240, 64 cores | baixo consumo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fr245m | MIP 240, 64 cores | always-on | — | — | — | — | — | — | — | — | — | — |
| fenix7s | MIP 240, ARGB2222 | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fenix7s | MIP 240, ARGB2222 | baixo consumo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fenix7s | MIP 240, ARGB2222 | always-on | — | — | — | — | — | — | — | — | — | — |
| vivoactive3m | MIP 240, CIQ 3.2.0 | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| vivoactive3m | MIP 240, CIQ 3.2.0 | baixo consumo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| vivoactive3m | MIP 240, CIQ 3.2.0 | always-on | — | — | — | — | — | — | — | — | — | — |
| fenix6 | MIP 260, 64 cores | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fenix6 | MIP 260, 64 cores | baixo consumo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fenix6 | MIP 260, 64 cores | always-on | — | — | — | — | — | — | — | — | — | — |
| enduro | MIP 280, 64 cores | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| enduro | MIP 280, 64 cores | baixo consumo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| enduro | MIP 280, 64 cores | always-on | — | — | — | — | — | — | — | — | — | — |
| venu2s | AMOLED 360 | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| venu2s | AMOLED 360 | baixo consumo | — | — | — | — | — | — | — | — | — | — |
| venu2s | AMOLED 360 | always-on | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| vivoactive5 | AMOLED 390 | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| vivoactive5 | AMOLED 390 | baixo consumo | — | — | — | — | — | — | — | — | — | — |
| vivoactive5 | AMOLED 390 | always-on | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| venu | AMOLED 390, CIQ 3.3 | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| venu | AMOLED 390, CIQ 3.3 | baixo consumo | — | — | — | — | — | — | — | — | — | — |
| venu | AMOLED 390, CIQ 3.3 | always-on | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| d2air | AMOLED 390, CIQ 3.2.1 | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| d2air | AMOLED 390, CIQ 3.2.1 | baixo consumo | — | — | — | — | — | — | — | — | — | — |
| d2air | AMOLED 390, CIQ 3.2.1 | always-on | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fr265 | AMOLED 416 | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fr265 | AMOLED 416 | baixo consumo | — | — | — | — | — | — | — | — | — | — |
| fr265 | AMOLED 416 | always-on | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| venu3 | AMOLED 454 | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| venu3 | AMOLED 454 | baixo consumo | — | — | — | — | — | — | — | — | — | — |
| venu3 | AMOLED 454 | always-on | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fenix9pro51mm | AMOLED 466 | ativo | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |
| fenix9pro51mm | AMOLED 466 | baixo consumo | — | — | — | — | — | — | — | — | — | — |
| fenix9pro51mm | AMOLED 466 | always-on | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |

No always-on, a pose aparece só pelo corpo (traços creme de espessura 5):
confira que ele muda de pose e que a hora desloca 4 px por minuto.

## Casos de borda

Meta 10.000 e limite de batimento 150 (sem zonas) quando não dito outro valor.

### Hora e data (cada resolução da tabela acima)

- [ ] 00:00 em 24 h mostra `0:00`; em 12 h mostra `12:00`
- [ ] 10:08 sem corte
- [ ] 11:11 sem corte (4 números estreitos, centralizado pela largura real)
- [ ] 23:59 em 24 h sem corte; em 12 h mostra `11:59`
- [ ] 9:23 e 0:05: hora de 1 dígito, sem zero à esquerda, centralizada
- [ ] 12:59 em 12 h e virada para `1:00`
- [ ] Troca 12 h ↔ 24 h nas configurações muda a hora no minuto seguinte
- [ ] Data 01/01 e 31/12 com 2 dígitos em dia e mês
- [ ] Virada do minuto: os números mudam e o sorteio de modelo e cor muda
- [ ] Virada do dia: data avança e os passos voltam a 0 (pose 01)

### Passos e fase

| Passos | Meta | Pose esperada | |
| --- | --- | --- | --- |
| 0 | 10.000 | 01 sonolento | [ ] |
| 999 | 10.000 | 01 sonolento | [ ] |
| 1.000 | 10.000 | 02 acordando | [ ] |
| 2.500 | 10.000 | 03 aquecendo | [ ] |
| 4.000 | 10.000 | 04 no ritmo | [ ] |
| 6.000 | 10.000 | 05 empolgado | [ ] |
| 8.000 | 10.000 | 06 quase lá | [ ] |
| 9.999 | 10.000 | 06 quase lá | [ ] |
| 10.000 | 10.000 | 07 meta batida | [ ] |
| 25.000 | 10.000 | 07 meta batida, `25.000` sem corte | [ ] |
| 800 | 8.000 | 02 acordando (outra meta) | [ ] |
| 1.000 | 0 | 02 acordando (meta 0 vale 10.000) | [ ] |
| 1.000 | null | 02 acordando (meta null vale 10.000) | [ ] |
| null | 10.000 | 03 aquecendo, traços no lugar dos passos | [ ] |

### Dados nulos (sem travar)

- [ ] Passos null: dois traços azul-bebê ao lado da pegada
- [ ] Batimento null (fora do pulso, sem histórico): dois traços vermelhos
- [ ] Meta null: fase pela meta 10.000
- [ ] Passos, meta e batimento null ao mesmo tempo
- [ ] Perfil sem horário de dormir/acordar: nunca entra em dormindo por horário
- [ ] Sem zonas de batimento: limite 150
- [ ] `currentHeartRate` null com histórico válido: mostra a última amostra
- [ ] Batimento de 3 dígitos (ex.: 185) sem corte no rodapé

### Batimento (ofegante)

- [ ] 149 bpm: fase pelos passos
- [ ] 150 bpm: 08 ofegante
- [ ] Depois de ofegante, 141 bpm: continua ofegante
- [ ] Depois de ofegante, 140 bpm: continua ofegante; 139 bpm: sai
- [ ] Com zonas no perfil: o limite é o topo da zona 3

### Bateria

- [ ] 16%: fase pelos passos
- [ ] 15%: 10 sem bateria
- [ ] Ofegante tem prioridade sobre bateria baixa

### Dormindo

- [ ] Não perturbe ligado: 09 dormindo (por cima de ofegante e bateria)
- [ ] Dentro da janela dormir–acordar do perfil: 09 dormindo
- [ ] Janela que atravessa a meia-noite (ex.: 22:30–06:30): dorme às 23:00 e
      às 05:00, acorda às 06:30
- [ ] Não perturbe desligado fora da janela: volta à fase pelos passos

### Energia e always-on

- [ ] Um redesenho por minuto no sono, sem animação
- [ ] AMOLED: always-on continua visível no relógio real e muda de posição a
      cada minuto
- [ ] Bateria em 24 horas, comparada com um watch face da Garmin
      (roteiro em docs/TESTE-NO-RELOGIO.md)
- [ ] Leitura ao sol (MIP) e no escuro (AMOLED)
