import Toybox.Lang;

// Proporções da tela (docs/SPEC.md). Posições e alturas em fração do diâmetro d;
// avanços horizontais em fração da altura do próprio glifo.
module Layout {

    const DATA_Y = 0.17;
    const DATA_ALTURA = 0.09;
    const HORA_Y = 0.41;
    const HORA_ALTURA = 0.27;
    // Centro no meio do vão entre a base dos números da hora (0,510 d) e o topo
    // da pegada (0,810 d), contando a tinta do pinguim (y 1,7 a 136,3 de 140).
    const PINGUIM_Y = 0.662;
    const PINGUIM_ALTURA = 0.27;
    // Abaixo desta altura em px, o rabisco da barriga não é desenhado.
    const PINGUIM_RABISCO_MIN_PX = 90;
    // Espessura x10 da camada "corpo" do pinguim; só ela é creme com essa espessura.
    const PINGUIM_CORPO_ESPESSURA10 = 50;
    const RODAPE_Y = 0.84;
    const RODAPE_ALTURA = 0.065;

    // Ajustáveis depois de ver no simulador.
    const AVANCO_NUMERO = 0.60;
    const AVANCO_DOIS_PONTOS = 0.30;

    // Barra da data e ponto de milhar usam o mesmo avanço dos dois pontos.
    const AVANCO_SEPARADOR = AVANCO_DOIS_PONTOS;
    // Ícone (100 x 100) até o primeiro número, e vão entre os dois grupos do rodapé.
    const AVANCO_ICONE = 1.10;
    const VAO_RODAPE = 0.60;

    // viewBox de cada família, em unidades.
    const NUMERO_VB_L = 76;
    const NUMERO_VB_A = 112;
    const ICONE_VB = 100;
    const PINGUIM_VB_L = 120;
    const PINGUIM_VB_A = 140;

    // Linha de base e topo dos números, em fração da altura do viewBox (pelos dados dos modelos A).
    const NUMERO_BASE = 0.87;
    const NUMERO_TOPO = 0.13;
    // Espessura dos números no viewBox, x10.
    const NUMERO_ESPESSURA10 = 75;
    // Inclinação da barra da data: deslocamento horizontal de cada ponta, em fração da altura.
    const BARRA_INCLINACAO = 0.10;
    // Comprimento do traço de dado ausente, em fração da altura.
    const TRACO_AUSENTE = 0.30;
}
