import Toybox.Lang;
import Toybox.Math;

// Proteção contra burn-in no always-on do AMOLED (docs/SPEC.md, Always-on).
module Protecao {

    // Deslocamento máximo por minuto, em px (regra de burn-in da SPEC, não de layout).
    const DESLOCAMENTO = 4;
    // Fração máxima de pixels acesos da tela redonda.
    const LIMITE_ACESOS = 0.10;

    // Percorre os cantos de um quadrado de lado DESLOCAMENTO centrado na posição
    // original: (-2,-2), (2,-2), (2,2), (-2,2). A cada minuto anda 4 px e a direção
    // gira 90°, então um traço fino não fica no mesmo pixel por 3 minutos seguidos.
    function deslocamentoX(minuto as Number) as Number {
        var canto = minuto % 4;
        return (canto == 1 || canto == 2) ? DESLOCAMENTO / 2 : -DESLOCAMENTO / 2;
    }

    function deslocamentoY(minuto as Number) as Number {
        return minuto % 4 >= 2 ? DESLOCAMENTO / 2 : -DESLOCAMENTO / 2;
    }

    // Estimativa por cima dos pixels acesos de um desenho com traço de `largura` px:
    // cada segmento como retângulo e uma bolinha em cada vértice.
    function acesos(tracos as Array<Array<Number>>, escala as Float, largura as Number) as Float {
        var k = escala / 10.0;
        var r = largura / 2.0;
        var bolinha = Math.PI * r * r;
        var total = 0.0;
        for (var i = 0; i < tracos.size(); i++) {
            var t = tracos[i];
            total += bolinha;
            for (var j = 4; j + 1 < t.size(); j += 2) {
                var dx = (t[j] - t[j - 2]) * k;
                var dy = (t[j + 1] - t[j - 1]) * k;
                total += Math.sqrt(dx * dx + dy * dy) * largura + bolinha;
            }
        }
        return total.toFloat();
    }

    // Área acesa permitida numa tela redonda de diâmetro d.
    function limite(d as Float) as Float {
        return (LIMITE_ACESOS * Math.PI * d * d / 4).toFloat();
    }
}
