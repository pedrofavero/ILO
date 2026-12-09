import Toybox.Lang;
import Toybox.Test;

// Testes de Traco: a bolinha do vértice ocupa a largura da linha, nem 1 px a mais.
(:test)
module TracoTest {

    (:test)
    function raioNaLarguraDaLinha(logger as Test.Logger) as Boolean {
        for (var w = 2; w <= 12; w++) {
            var r = Traco.raio(w);
            Test.assert(2 * r + 1 == w.toFloat());
            Test.assert(2 * r <= w.toFloat());
        }
        Test.assert(Traco.raio(2) == 0.5);
        Test.assert(Traco.raio(3) == 1.0);
        Test.assert(Traco.raio(12) == 5.5);
        return true;
    }

    (:test)
    function larguraArredondadaComMinimo(logger as Test.Logger) as Boolean {
        Test.assertEqual(Traco.largura(75, 1.0), 8);
        Test.assertEqual(Traco.largura(50, 1.0), 5);
        Test.assertEqual(Traco.largura(34, 1.0), 3);
        Test.assertEqual(Traco.largura(24, 0.5), 2);
        Test.assertEqual(Traco.largura(10, 1.0), Traco.ESPESSURA_MINIMA);
        Test.assertEqual(Traco.largura(0, 3.0), Traco.ESPESSURA_MINIMA);
        return true;
    }
}
