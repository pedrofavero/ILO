# ILO — release 1.0.0

Gerado na etapa M5 com `tools/release.sh` (Connect IQ SDK 9.3.1).

## Versão

- Versão: **1.0.0**. O manifest não tem campo de versão do app: o número é
  informado no envio, em apps.garmin.com/developer/upload.
- Pacote: `bin/ILO.iq`, **3.868.804 bytes (3,7 MB)**, 105 devices (170
  part numbers). Não versionado (`bin/` está no `.gitignore`).
- SHA-256 do `.iq` deste build:
  `9e37e71328019f1848180d4cff9f3bb87372cb4445d3b9c7109be7ca92daa139`.
- `minApiLevel` 3.2.0. Idiomas: eng (padrão) e por. Nome: "ILO" nos dois
  (`resources/strings` e `resources-por/strings`).

## Chave de assinatura

- Impressão digital: SHA-256 da chave **pública** em DER, derivada da chave
  de desenvolvedor (`openssl pkey -inform DER -pubout -outform DER | shasum -a 256`):
  `c988575668d8de3ecb21e876f66b6b4bc5d11d51429c8eb45119d62e5f45f62a`.
  A chave não é copiada para o repositório.
- **Todas as versões futuras precisam ser assinadas com esta mesma chave.**
  A loja só aceita uma atualização assinada pela chave da primeira versão;
  perder a chave obriga a publicar como outro app. Guarde cópia de
  segurança fora do computador. `tools/release.sh` imprime a impressão
  digital ao final: compare antes de enviar.

## Como gerar

`tools/release.sh`:
1. confere as anotações de cor e medição (`tools/checar-cores.sh`);
2. compila cada device com `-r`, sempre com `monkey.jungle` (nunca o
   `medir.jungle`); qualquer erro ou aviso interrompe;
3. `tools/checar-release.py` lê o mapa de linhas (`.prg.debug.xml`) de cada
   build e falha se houver código de medição (`(:medir)`: `Medida` de
   medição, `Rabisco.desenhar` de medição) ou de teste (`(:test)`,
   `*Test.mc`, `UnitTests.mcgen`). Verificado: passa no release e falha nos
   builds de medição e de teste do fr245m;
   desde a etapa 6, também código `(:debug)` (o modo demonstração, `Demo`)
   ou de `source-demo/ligado/`;
4. gera `bin/ILO.iq` com `-e -r` (sem avisos) e imprime tamanho e impressão
   digital da chave.

## Permissões

| Permissão | Motivo |
| --- | --- |
| `UserProfile` | Horário de dormir e acordar (pinguim dormindo) e zonas de batimento (limite do pinguim ofegante). A meta de passos vem de `ActivityMonitor`, sem permissão. |

Sem internet, sem posição, sem armazenamento, sem fundo (background).

## Devices incluídos (105)

Critério: tela redonda, aceita watch face, Connect IQ ≥ 3.2.0, AMOLED ou
MIP de 64 cores (`palette` de 64 cores ou `pixelFormat` ARGB2222). Todos
compilam sem aviso; memória de pico medida abaixo de 60% (tabela abaixo).

| Resolução | Tela | Devices |
| --- | --- | --- |
| 218×218 | MIP 64 cores | 5: fr255s (Forerunner® 255s), fr255sm (Forerunner® 255s Music), legacyherocaptainmarvel (Captain Marvel), legacysagarey (Rey™), vivoactive4s (vívoactive® 4S) |
| 240×240 | MIP 64 cores | 23: descentmk2s (Descent™ Mk2 S), fenix5plus (fēnix® 5 Plus), fenix5splus (fēnix® 5S Plus), fenix5xplus (fēnix® 5X Plus), fenix6s (fēnix® 6S / 6S Solar / 6S Dual Power), fenix6spro (fēnix® 6S Pro / 6S Sapphire / 6S Pro Solar / 6S Pro Dual Power), fenix7s (fēnix® 7S), fenix7spro (fēnix® 7S Pro), fr245 (Forerunner® 245), fr245m (Forerunner® 245 Music), fr645m (Forerunner® 645 Music), fr745 (Forerunner® 745), fr945 (Forerunner® 945), fr945lte (Forerunner® 945 LTE), marqadventurer (MARQ® Adventurer), marqathlete (MARQ® Athlete), marqaviator (MARQ® Aviator), marqcaptain (MARQ® Captain / MARQ® Captain: American Magic Edition), marqcommander (MARQ® Commander), marqdriver (MARQ® Driver), marqexpedition (MARQ® Expedition), marqgolfer (MARQ® Golfer), vivoactive3m (vívoactive® 3 Music) |
| 260×260 | MIP 64 cores | 13: fenix6 (fēnix® 6 / 6 Solar / 6 Dual Power), fenix6pro (fēnix® 6 Pro / 6 Sapphire / 6 Pro Solar / 6 Pro Dual Power / quatix® 6), fenix7 (fēnix® 7 / quatix® 7), fenix7pro (fēnix® 7 Pro), fenix7pronowifi (fēnix® 7 Pro - Solar Edition (no Wi-Fi)), fenix8solar47mm (fēnix® 8 Solar 47mm), fenix9prosolar47mm (fēnix® 9 Pro Solar 47mm), fr255 (Forerunner® 255), fr255m (Forerunner® 255 Music), fr955 (Forerunner® 955 / Solar), legacyherofirstavenger (First Avenger), legacysagadarthvader (Darth Vader™), vivoactive4 (vívoactive® 4) |
| 280×280 | MIP 64 cores | 10: descentmk2 (Descent™ Mk2 / Mk2i), enduro (Enduro™), enduro3 (Enduro™ 3), enduro4 (Enduro™ 4), fenix6xpro (fēnix® 6X Pro / 6X Sapphire / 6X Pro Solar / tactix® Delta Sapphire / Delta Solar / Delta Solar - Ballistics Edition / quatix® 6X / 6X Solar / 6X Dual Power), fenix7x (fēnix® 7X / tactix® 7 / quatix® 7X Solar / Enduro™ 2), fenix7xpro (fēnix® 7X Pro), fenix7xpronowifi (fēnix® 7X Pro - Solar Edition (no Wi-Fi)), fenix8solar51mm (fēnix® 8 Solar 51mm / tactix® 8 Solar 51mm), fenix9prosolar51mm (fēnix® 9 Pro Solar 51mm) |
| 360×360 | AMOLED | 2: fr265s (Forerunner® 265s), venu2s (Venu® 2S) |
| 390×390 | AMOLED | 22: approachs50 (Approach® S50), approachs7042mm (Approach® S70 42mm), d2air (D2™ Air), descentg2 (Descent™ G2), descentmk343mm (Descent™ Mk3 43mm / Mk3i 43mm), epix2pro42mm (epix™ Pro (Gen 2) 42mm), fr165 (Forerunner® 165), fr165m (Forerunner® 165 Music), fr170 (Forerunner® 170), fr170m (Forerunner® 170 Music), fr57042mm (Forerunner® 570 42mm), fr70 (Forerunner® 70), instinct3amoled45mm (Instinct® 3 AMOLED 45mm), instinctcrossoveramoled (Instinct® Crossover AMOLED), marq2 (MARQ® (Gen 2) Athlete / Adventurer / Captain / Golfer / Carbon Edition / Commander - Carbon Edition), marq2aviator (MARQ® (Gen 2) Aviator), venu (Venu®), venu3s (Venu® 3S), venu441mm (Venu® 4 41mm), venud (Venu® Mercedes-Benz® Collection), vivoactive5 (vívoactive® 5), vivoactive6 (vívoactive® 6) |
| 416×416 | AMOLED | 13: approachs7243mm (Approach® S72 43mm), d2airx10 (D2™ Air X10), d2mach1 (D2™ Mach 1), epix2 (epix™ (Gen 2) / quatix® 7 Sapphire), epix2pro47mm (epix™ Pro (Gen 2) 47mm / quatix® 7 Pro), fenix843mm (fēnix® 8 43mm), fenix943mm (fēnix® 9 43mm), fenix9pro43mm (fēnix® 9 Pro 43mm), fenixe (fēnix® E), fr265 (Forerunner® 265), instinct3amoled50mm (Instinct® 3 AMOLED 50mm), venu2 (Venu® 2), venu2plus (Venu® 2 Plus) |
| 454×454 | AMOLED | 16: approachs7047mm (Approach® S70 47mm), approachs7247mm (Approach® S72 47mm), d2mach2 (D2™ Mach 2), d2mach2pro (D2™ Mach 2 Pro), descentmk351mm (Descent™ Mk3i 51mm), epix2pro51mm (epix™ Pro (Gen 2) 51mm / D2™ Mach 1 Pro / tactix® 7 – AMOLED Edition), fenix847mm (fēnix® 8 47mm / 51mm / tactix® 8 47mm / 51mm / quatix® 8 47mm / 51mm), fenix8pro47mm (fēnix® 8 Pro 47mm / 51mm / MicroLED / quatix® 8 Pro 47mm / 51mm), fenix947mm (fēnix® 9 47mm / 51mm), fenix9pro47mm (fēnix® 9 Pro 47mm), fr57047mm (Forerunner® 570 47mm), fr965 (Forerunner® 965), fr970 (Forerunner® 970), marq3 (MARQ® (Gen 3) Athlete / Adventurer / Aviator / Commander / Golfer / Diver), venu3 (Venu® 3), venu445mm (Venu® 4 45mm / D2™ Air X15) |
| 466×466 | AMOLED | 1: fenix9pro51mm (fēnix® 9 Pro 51mm) |

Ícone do launcher: os ícones prontos de `design/icone/`, no tamanho pedido
por cada device (30 a 70 px; 40×33 no vivoactive3m), copiados por
`tools/icone.py`.

### Memória de pico (`tools/medir.sh`, simulador)

Medido um device por resolução e os de menor limite de memória; nenhum passa
de 60%.

| Device | Tela | Pico / limite |
| --- | --- | --- |
| fr255s | MIP 218 | 28,9% |
| fr245m | MIP 240 | 43,3% |
| vivoactive3m | MIP 240 (CIQ 3.2.0, ícone 40×33) | 43,2% |
| fenix7s | MIP 240 ARGB2222 | 28,8% |
| fenix6 | MIP 260 | 37,0% |
| enduro | MIP 280 | 37,1% |
| venu2s | AMOLED 360 | 28,8% |
| vivoactive5 | AMOLED 390 | 28,3% |
| venu | AMOLED 390 (CIQ 3.3) | 7,6% |
| d2air | AMOLED 390 (CIQ 3.2.1) | 7,8% |
| fr265 | AMOLED 416 | 28,9% |
| venu3 | AMOLED 454 | 28,7% |
| fenix9pro51mm | AMOLED 466 | 28,8% |

## Devices excluídos

Nenhum device ficou fora por memória.


| Motivo | Devices |
| --- | --- |
| Redonda de cor, mas Connect IQ abaixo de 3.2.0 (minApiLevel do manifest) | 16: approachs60 (2.4.9), approachs62 (3.0.12), d2charlie (3.0.0), d2delta (3.1.8), d2deltapx (3.1.8), d2deltas (3.1.8), descentmk1 (3.1.9), fenix5 (3.1.6), fenix5s (3.1.6), fenix5x (3.1.6), fr645 (3.1.8), fr935 (3.1.6), vivoactive3 (3.1.9), vivoactive3d (3.0.0), vivoactive3mlte (3.1.6), vivolife (3.0.3) |
| Redonda MIP sem 64 cores (8 ou 14 cores; fenixchronos tem paleta própria de 66 e CIQ 3.1.6). Com 8 ou 14 cores as 7 da hora não ficam distintas | 8: d2bravo, d2bravo_titanium, fenix3, fenix3_hr, fenixchronos, fr45, fr55, garminswim2 |
| Tela não redonda (retangular, semi-redonda ou semi-octogonal; inclui os monocromáticos Instinct) | 52: descentg1, edge1030, edge1030bontrager, edge1030plus, edge1040, edge1050, edge1060, edge130, edge130plus, edge520plus, edge530, edge540, edge550, edge820, edge830, edge840, edge850, edge_1000, edge_520, edgeexplore, edgeexplore2, edgeexplore3, edgeexplore3plus, edgemtb, epix, etrextouch, fr230, fr235, fr630, fr735xt, fr920xt, gpsmap66, gpsmap67, gpsmap86, gpsmaph1, instinct2, instinct2s, instinct2x, instinct3solar45mm, instinctcrossover, instincte40mm, instincte45mm, montana7xx, oregon7xx, rino7xx, venusq, venusq2, venusq2m, venusqm, venux1, vivoactive, vivoactive_hr |

## Limitações conhecidas

- Batimento: mostra o valor atual ou a amostra válida mais recente do
  histórico; pode estar atrasado. Não tem uso médico.
- MIP de 64 cores: as cores são aproximadas para a grade 00/55/AA/FF (tabela
  em docs/SPEC.md, seção Cores); vermelho e acessórios do pinguim ficam no
  mesmo tom.
- Rabisco da barriga só aparece com o pinguim a partir de 90 px de altura,
  isto é, telas de 334 px ou mais (todos os AMOLED); nos MIP (218 a 280 px)
  não aparece.
- Always-on só nos AMOLED com proteção contra burn-in; nos MIP a tela do
  sono é a do modo ativo, com um redesenho por minuto.
- Tempo de desenho e memória medidos só no simulador. O redesenho completo
  variou de 11 ms (MIP, vivoactive5, venu, d2air) a cerca de 150 ms (fenix7s,
  venu2s, fr265, venu3, fenix9pro51mm), conforme o perfil do device; no
  relógio o tempo pode ser outro.
