# M5 — mais aparelhos e pacote de release

Leia docs/SPEC.md antes de começar.

1. Liste, a partir dos devices instalados no SDK, todos os relógios de tela
   redonda que aceitam watch face e a API que usamos. Agrupe por resolução
   e por tecnologia de tela (AMOLED, MIP de 64 cores). Deixe de fora telas
   retangulares e monocromáticas.
2. Para cada resolução nova, adicione um device ao manifest, compile e diga
   o que conferir. Só depois do OK do humano adicione os outros devices da
   mesma resolução.
   Obrigatório para cada device novo: leia o compiler.json dele em
   `Devices/<device>/` (caminho em docs/SDK_PATHS.md). Se a paleta tiver 64
   cores, adicione `<device>.excludeAnnotations = coresCheias` ao
   monkey.jungle. O tools/build.sh chama tools/checar-cores.sh e falha se
   faltar essa linha.
3. MIP de 64 cores: mostre, para cada cor da paleta, a cor que o device vai
   exibir. Se duas cores ficarem iguais, proponha substitutas.
4. Device cuja memória de pico passe de 60% do limite fica fora, com o
   motivo anotado.
5. Ícone do app: gere a partir de
   design/png/pinguim/ILO_Pinguim_04_no_ritmo.png, no tamanho pedido por
   cada device.
6. Nome do app "ILO" em resources/strings (inglês, padrão) e
   resources-por.
7. Gere o build de release (-r) para todos os devices e o pacote .iq (-e).
   Escreva docs/RELEASE.md: versão, devices, permissões com motivo, tamanho
   do .iq e limitações conhecidas.

Aceite: .iq gerado sem avisos; RELEASE.md completo; tabela com cada device
como dentro ou fora, e o motivo.
