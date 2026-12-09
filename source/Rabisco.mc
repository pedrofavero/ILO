import Toybox.Graphics;
import Toybox.Lang;

// Desenha traços do pacote: [cor, espessura10, x0, y0, x1, y1, ...] em décimos de unidade.
module Rabisco {

    const ESPESSURA_MINIMA = 2;

    // Largura do traço em px: espessura (unidade do viewBox) x escala, mínimo 2 px.
    function largura(espessura10 as Number, escala as Float) as Number {
        var w = (espessura10 * escala / 10.0 + 0.5).toNumber();
        return w < ESPESSURA_MINIMA ? ESPESSURA_MINIMA : w;
    }

    // (x, y) é o canto superior esquerdo do viewBox na tela.
    function desenhar(dc as Dc, tracos as Array<Array<Number>>, x as Numeric, y as Numeric,
            altura as Numeric, alturaViewBox as Numeric, corOpcional as Number?) as Void {
        var escala = altura.toFloat() / alturaViewBox.toFloat();
        var k = escala / 10.0;
        for (var i = 0; i < tracos.size(); i++) {
            var t = tracos[i];
            dc.setColor(corOpcional != null ? corOpcional : t[0], Graphics.COLOR_TRANSPARENT);
            var w = largura(t[1], escala);
            var r = w / 2.0;
            dc.setPenWidth(w);
            var px = x + t[2] * k;
            var py = y + t[3] * k;
            dc.fillCircle(px, py, r);
            for (var j = 4; j + 1 < t.size(); j += 2) {
                var qx = x + t[j] * k;
                var qy = y + t[j + 1] * k;
                dc.drawLine(px, py, qx, qy);
                dc.fillCircle(qx, qy, r);
                px = qx;
                py = qy;
            }
        }
    }
}
