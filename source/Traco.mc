import Toybox.Lang;

// Largura do traço e raio da bolinha dos vértices, em px (docs/SPEC.md, Desenhos).
module Traco {

    const ESPESSURA_MINIMA = 2;
    // Traço fino (MIP): até esta largura, sem círculo nos vértices.
    const FINO_MAX = 3;
    // Liga a regra do traço fino também no pinguim; false deixa só data e rodapé.
    const FINO_NO_PINGUIM = true;

    // Espessura (unidade do viewBox) x escala, arredondada, mínimo 2 px.
    function largura(espessura10 as Number, escala as Float) as Number {
        var w = (espessura10 * escala / 10.0 + 0.5).toNumber();
        return w < ESPESSURA_MINIMA ? ESPESSURA_MINIMA : w;
    }

    // fillCircle de raio r ocupa 2r + 1 px; com (w - 1) / 2 a bolinha ocupa os
    // mesmos w px da linha e não fica mais larga que ela.
    function raio(largura as Number) as Float {
        return (largura - 1) / 2.0;
    }

    // MIP (64 cores, sem anti-alias efetivo): fillCircle de raio 0,5 pinta mais que
    // a linha, então traço de até FINO_MAX px fica sem círculo nos vértices.
    (:cores64)
    function comCirculo(largura as Number, pinguim as Boolean) as Boolean {
        return largura > FINO_MAX || (pinguim && !FINO_NO_PINGUIM);
    }

    // Cor cheia (AMOLED): sempre com círculo.
    (:coresCheias)
    function comCirculo(largura as Number, pinguim as Boolean) as Boolean {
        return true;
    }

    // Coordenada da tela (sempre >= 0) arredondada para pixel inteiro.
    function pixel(v as Float or Double) as Number {
        return (v + 0.5).toNumber();
    }

    // Canto do quadrado de largura px com o pixel c no meio.
    function canto(c as Number, largura as Number) as Number {
        return c - largura / 2;
    }
}
