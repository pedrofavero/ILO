import Toybox.Graphics;
import Toybox.Lang;

// Desenha traços do pacote: [cor, espessura10, x0, y0, x1, y1, ...] em décimos de unidade.
module Rabisco {

    // (x, y) é o canto superior esquerdo do viewBox na tela. larguraFixa, se houver,
    // vale para todos os traços (always-on).
    (:semMedir)
    function desenhar(dc as Dc, tracos as Array<Array<Number>>, x as Numeric, y as Numeric,
            altura as Numeric, alturaViewBox as Numeric, corOpcional as Number?,
            larguraFixa as Number?) as Void {
        var escala = altura.toFloat() / alturaViewBox.toFloat();
        var k = escala / 10.0;
        var pinguim = alturaViewBox == Layout.PINGUIM_VB_A;
        for (var i = 0; i < tracos.size(); i++) {
            var t = tracos[i];
            dc.setColor(corOpcional != null ? corOpcional : t[0], Graphics.COLOR_TRANSPARENT);
            var w = larguraFixa != null ? larguraFixa : Traco.largura(t[1], escala);
            dc.setPenWidth(w);
            if (Traco.comCirculo(w, pinguim)) {
                var r = Traco.raio(w);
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
            } else {
                // Traço fino: pixel inteiro, só linhas; ponto isolado vira quadrado w x w.
                var px = Traco.pixel(x + t[2] * k);
                var py = Traco.pixel(y + t[3] * k);
                if (t.size() < 6) {
                    dc.fillRectangle(Traco.canto(px, w), Traco.canto(py, w), w, w);
                }
                for (var j = 4; j + 1 < t.size(); j += 2) {
                    var qx = Traco.pixel(x + t[j] * k);
                    var qy = Traco.pixel(y + t[j + 1] * k);
                    dc.drawLine(px, py, qx, qy);
                    px = qx;
                    py = qy;
                }
            }
        }
    }

    // Build de medição: conta as chamadas e, conforme Medida.modo, desliga linhas,
    // círculos ou anti-alias para separar o custo de cada um.
    (:medir)
    function desenhar(dc as Dc, tracos as Array<Array<Number>>, x as Numeric, y as Numeric,
            altura as Numeric, alturaViewBox as Numeric, corOpcional as Number?,
            larguraFixa as Number?) as Void {
        var modo = Medida.modo;
        var linhas = modo != Medida.SO_CIRCULOS && modo != Medida.NADA;
        var circulos = modo != Medida.SO_LINHAS && modo != Medida.NADA;
        if (modo == Medida.SEM_AA && dc has :setAntiAlias) {
            dc.setAntiAlias(false);
        }
        var escala = altura.toFloat() / alturaViewBox.toFloat();
        var k = escala / 10.0;
        var pinguim = alturaViewBox == Layout.PINGUIM_VB_A;
        for (var i = 0; i < tracos.size(); i++) {
            var t = tracos[i];
            dc.setColor(corOpcional != null ? corOpcional : t[0], Graphics.COLOR_TRANSPARENT);
            var w = larguraFixa != null ? larguraFixa : Traco.largura(t[1], escala);
            dc.setPenWidth(w);
            if (Traco.comCirculo(w, pinguim)) {
                var r = Traco.raio(w);
                var px = x + t[2] * k;
                var py = y + t[3] * k;
                if (circulos) {
                    dc.fillCircle(px, py, r);
                }
                Medida.circulos++;
                for (var j = 4; j + 1 < t.size(); j += 2) {
                    var qx = x + t[j] * k;
                    var qy = y + t[j + 1] * k;
                    if (linhas) {
                        dc.drawLine(px, py, qx, qy);
                    }
                    Medida.linhas++;
                    if (circulos) {
                        dc.fillCircle(qx, qy, r);
                    }
                    Medida.circulos++;
                    px = qx;
                    py = qy;
                }
            } else {
                var px = Traco.pixel(x + t[2] * k);
                var py = Traco.pixel(y + t[3] * k);
                if (t.size() < 6 && circulos) {
                    dc.fillRectangle(Traco.canto(px, w), Traco.canto(py, w), w, w);
                }
                for (var j = 4; j + 1 < t.size(); j += 2) {
                    var qx = Traco.pixel(x + t[j] * k);
                    var qy = Traco.pixel(y + t[j + 1] * k);
                    if (linhas) {
                        dc.drawLine(px, py, qx, qy);
                    }
                    Medida.linhas++;
                    px = qx;
                    py = qy;
                }
            }
        }
    }
}
