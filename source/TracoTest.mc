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

    // Build de 64 cores (MIP): Cores.mapear não é a identidade.
    function mip() as Boolean {
        return Cores.mapear(Cores.VERDE_MENTA) != Cores.VERDE_MENTA;
    }

    (:test)
    function finoSemCirculoNoMip(logger as Test.Logger) as Boolean {
        for (var w = 2; w <= 12; w++) {
            var fino = mip() && w <= Traco.FINO_MAX;
            Test.assertEqual(Traco.comCirculo(w, false), !fino);
            Test.assertEqual(Traco.comCirculo(w, true), !(fino && Traco.FINO_NO_PINGUIM));
        }
        if (mip()) {
            Test.assert(!Traco.comCirculo(2, false));
            Test.assert(!Traco.comCirculo(3, false));
            Test.assert(Traco.comCirculo(4, false));
        }
        return true;
    }

    (:test)
    function pixelArredonda(logger as Test.Logger) as Boolean {
        Test.assertEqual(Traco.pixel(2.4), 2);
        Test.assertEqual(Traco.pixel(2.5), 3);
        Test.assertEqual(Traco.pixel(2.6), 3);
        Test.assertEqual(Traco.pixel(0.0), 0);
        return true;
    }

    // O quadrado de w px a partir de canto(c, w) cobre o pixel c e tem c no meio.
    (:test)
    function quadradoCentrado(logger as Test.Logger) as Boolean {
        Test.assertEqual(Traco.canto(100, 2), 99);
        Test.assertEqual(Traco.canto(100, 3), 99);
        for (var w = 2; w <= 3; w++) {
            var a = Traco.canto(100, w);
            Test.assert(a <= 100 && 100 < a + w);
        }
        return true;
    }

    // A hora nunca entra na regra do traço fino, nem na menor tela MIP (218 px).
    (:test)
    function horaNuncaFina(logger as Test.Logger) as Boolean {
        var escala = Layout.HORA_ALTURA * 218 / Layout.NUMERO_VB_A;
        Test.assert(Traco.largura(Layout.NUMERO_ESPESSURA10, escala) > Traco.FINO_MAX);
        Test.assert(Traco.largura(140, escala) > Traco.FINO_MAX);
        return true;
    }
}
