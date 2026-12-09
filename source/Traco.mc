import Toybox.Lang;

// Largura do traço e raio da bolinha dos vértices, em px (docs/SPEC.md, Desenhos).
module Traco {

    const ESPESSURA_MINIMA = 2;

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
}
