import Toybox.Lang;
import Toybox.Math;
import Toybox.Test;

// Testes de Protecao: ciclo do deslocamento e estimativa de pixels acesos.
(:test)
module ProtecaoTest {

    function perto(a as Float, b as Float) as Boolean {
        return (a - b).abs() < 0.01;
    }

    (:test)
    function cicloDeQuatroMinutos(logger as Test.Logger) as Boolean {
        Test.assertEqual(Protecao.deslocamentoX(0), -2);
        Test.assertEqual(Protecao.deslocamentoY(0), -2);
        Test.assertEqual(Protecao.deslocamentoX(1), 2);
        Test.assertEqual(Protecao.deslocamentoY(1), -2);
        Test.assertEqual(Protecao.deslocamentoX(2), 2);
        Test.assertEqual(Protecao.deslocamentoY(2), 2);
        Test.assertEqual(Protecao.deslocamentoX(3), -2);
        Test.assertEqual(Protecao.deslocamentoY(3), 2);
        Test.assertEqual(Protecao.deslocamentoX(29384756), Protecao.deslocamentoX(29384756 + 4));
        Test.assertEqual(Protecao.deslocamentoY(29384757), Protecao.deslocamentoY(29384757 + 4));
        return true;
    }

    // Cada minuto anda exatamente 4 px, num só eixo, e a direção muda.
    (:test)
    function passoDeQuatroPx(logger as Test.Logger) as Boolean {
        for (var m = 0; m < 8; m++) {
            var dx = Protecao.deslocamentoX(m + 1) - Protecao.deslocamentoX(m);
            var dy = Protecao.deslocamentoY(m + 1) - Protecao.deslocamentoY(m);
            Test.assert(dx.abs() + dy.abs() == Protecao.DESLOCAMENTO);
            Test.assert(dx == 0 || dy == 0);
            Test.assert(Protecao.deslocamentoX(m).abs() <= 2 && Protecao.deslocamentoY(m).abs() <= 2);
            var dx2 = Protecao.deslocamentoX(m + 2) - Protecao.deslocamentoX(m + 1);
            var dy2 = Protecao.deslocamentoY(m + 2) - Protecao.deslocamentoY(m + 1);
            Test.assert(dx != dx2 || dy != dy2);
        }
        return true;
    }

    (:test)
    function acesosBolinhaESegmento(logger as Test.Logger) as Boolean {
        var bolinha = Math.PI;
        // Uma bolinha só, largura 2: área do círculo de raio 1.
        Test.assert(perto(Protecao.acesos([[0, 50, 100, 100]], 1.0, 2), bolinha));
        // Segmento de 30 décimos x escala 2 = 6 px, largura 2: 12 px + duas bolinhas.
        Test.assert(perto(Protecao.acesos([[0, 50, 0, 0, 0, 30]], 2.0, 2), 12 + 2 * bolinha));
        // Diagonal 3-4-5.
        Test.assert(perto(Protecao.acesos([[0, 50, 0, 0, 30, 40]], 1.0, 2), 10 + 2 * bolinha));
        return true;
    }

    (:test)
    function limiteDezPorCento(logger as Test.Logger) as Boolean {
        Test.assert(perto(Protecao.limite(200.0), 0.10 * Math.PI * 10000));
        return true;
    }
}
