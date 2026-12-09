# ILO — teste no relógio real (Forerunner 245 Music)

Um dia inteiro com o ILO no pulso, mais um dia com um mostrador padrão da
Garmin para comparar a bateria. Marque `[x]` e anote o que viu.

## a. Instalação por cabo (macOS)

**Arquivo:** `bin/release/fr245m.prg`, gerado por `tools/release.sh`.
Use só este. Não use `bin/fr245m.prg` (debug) nem `bin/fr245m-demo.prg`
(demonstração): eles não são o que vai para a loja.

1. Rode `tools/release.sh` e confira que terminou sem `ERRO`.
2. Feche o Garmin Express, se estiver aberto (ele prende o relógio).
3. Ligue o relógio ao Mac pelo cabo de carga/dados da Garmin.
4. Abra o relógio:
   - Se ele aparecer no Finder como disco `GARMIN`, use o Finder.
   - O Forerunner 245 Music costuma se conectar como dispositivo de música
     (MTP), que o macOS não mostra no Finder. Nesse caso use o OpenMTP
     (gratuito, openmtp.ganeshrvel.com) ou o Android File Transfer.
5. Copie `fr245m.prg` para a pasta `GARMIN/APPS/` do relógio (crie `APPS` se
   não existir). Não renomeie para nada com espaço.
6. Desconecte: ejete o disco no Finder ou feche o OpenMTP e só então tire o
   cabo. O relógio instala o app ao sair do modo USB.
7. No relógio: segure **UP** (menu) → **Mostrador do relógio** → passe até
   o ILO → **START** → **Aplicar**.

**Se o relógio não aparecer no Mac:**
- [ ] Garmin Express e qualquer outro app que fale com o relógio fechados
- [ ] Use o cabo original da Garmin (cabo só de carga não transfere dados)
- [ ] Troque de porta USB; evite hub; com USB-C, teste outro adaptador
- [ ] Reinicie o relógio (segure **LIGHT** até desligar) e reconecte
- [ ] Use o OpenMTP ou o Android File Transfer (o Finder não mostra MTP)
- [ ] Desbloqueie o relógio e aceite a conexão, se ele perguntar

**Remover depois:**
- No relógio: menu → **Mostrador do relógio** → escolha outro mostrador.
- Apague `GARMIN/APPS/fr245m.prg` pelo mesmo caminho da instalação (Finder
  ou OpenMTP). Se ainda aparecer na lista, remova pelo app Garmin Connect
  (Dispositivo → Mostradores do relógio).

## b. Roteiro de um dia

**Ao instalar**
- [ ] Mostrador aparece sem travar; hora e data certas
- [ ] Formato 12/24 h igual ao do relógio
- [ ] Passos e batimento iguais aos do mostrador anterior
- [ ] Pinguim na fase certa para os passos atuais (tabela em docs/SPEC.md)

**Durante uma caminhada**
- [ ] Passos sobem a cada minuto
- [ ] Ao cruzar 1.000, 2.500, 4.000, 6.000 e 8.000 passos (meta 10.000), o
      pinguim muda de fase no minuto seguinte
      (com outra meta: 10%, 25%, 40%, 60%, 80%)
- [ ] Ponto de milhar aparece a partir de 1.000

**Em exercício**
- [ ] Batimento acima do topo da zona 3 (ou 150 sem zonas): pinguim ofegante
- [ ] Ao baixar, continua ofegante até 10 bpm abaixo do limite, depois volta
- [ ] Batimento de 3 dígitos sem corte

**Fora do pulso**
- [ ] Batimento vira dois traços vermelhos (ou mostra a última amostra válida)
- [ ] Nada trava; ao voltar ao pulso, o número volta

**Ao bater a meta**
- [ ] Pinguim meta batida exatamente ao chegar na meta
- [ ] Passos de 5 dígitos (10.000 ou mais) sem corte

**À noite**
- [ ] Não perturbe ligado (ou horário de dormir do perfil): pinguim dormindo
- [ ] Tela continua legível no escuro com a luz de fundo

**Na virada da meia-noite**
- [ ] Hora `0:00` (24 h) ou `12:00` (12 h) sem corte
- [ ] Data avança; passos voltam a 0 e o pinguim volta para sonolento
      (ou dormindo, se ainda no horário de dormir)

**Na manhã seguinte**
- [ ] No horário de acordar (ou ao desligar o não perturbe), sai do dormindo
- [ ] Bateria em 15% ou menos (se acontecer): pinguim sem bateria; em 16%,
      volta à fase

## c. Bateria

| | ILO | Mostrador padrão da Garmin |
| --- | --- | --- |
| Data e hora do início | | |
| Bateria no início (%) | | |
| Data e hora 24 h depois | | |
| Bateria 24 h depois (%) | | |
| Consumo em 24 h (pontos) | | |
| Atividades gravadas, música, GPS no dia | | |

Compare dias parecidos: mesmas notificações, mesma luz de fundo, uso de GPS
e música parecidos. Anote qualquer diferença de uso.

## d. Fluidez

- [ ] Tempo entre levantar o pulso e a tela atualizar: ______ s
      (compare com o mostrador padrão: ______ s)
- [ ] Sem piscar ao acender a luz de fundo
- [ ] Sem desenho pela metade ou atraso visível ao trocar de minuto
- [ ] Sem atraso ao voltar de um widget ou do menu

## e. Legibilidade (64 tons do MIP)

- [ ] Sol forte: hora legível de relance, nas 7 cores do sorteio
- [ ] Sol forte: passos (azul-bebê) e batimento (vermelho) legíveis
- [ ] Sol forte: pinguim reconhecível
- [ ] Escuro com luz de fundo: cores distintas entre si, nenhuma some
- [ ] Escuro com luz de fundo: rabisco da barriga não aparece no fr245m
      (pinguim com menos de 90 px, SPEC)
- Cor que ficou ruim e onde: ______

## f. Critério de aprovação

**Bloqueiam a publicação** (corrigir antes de enviar à loja):
- Travamento, tela preta ou mostrador que some da lista.
- Hora, data, passos ou batimento errados, ou número cortado.
- Pinguim em fase errada para os passos, batimento, bateria ou não perturbe.
- Dado ausente que trava em vez de mostrar traços.
- Virada de minuto que não atualiza a hora, ou virada do dia que não zera os
  passos.
- Consumo de bateria em 24 h claramente maior que o do mostrador padrão
  (mais de 1,5 vez o consumo dele em dias parecidos).
- Algo ilegível de forma que impede ler a hora.

**Viram ajuste para a versão seguinte:**
- Tom de cor que poderia ser melhor sob sol ou no escuro, sem impedir a leitura.
- Espaçamento, alinhamento ou espessura de traço.
- Atraso pequeno ao levantar o pulso, sem desenho pela metade.
- Consumo um pouco maior que o do mostrador padrão (até 1,5 vez).
