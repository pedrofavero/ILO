import Toybox.Lang;
import Toybox.Test;

// Testes do modo demonstração: os dados falsos levam a cada uma das 10 poses.
(:test)
module DemoTest {

    (:test)
    function cadaPoseNaOrdem(logger as Test.Logger) as Boolean {
        for (var i = 0; i < Demo.POSES; i++) {
            Test.assertEqual(Demo.fase(i), i);
        }
        return true;
    }

    (:test)
    function umaPosePorMinuto(logger as Test.Logger) as Boolean {
        var modelo = new Modelo();
        var inicio = 29000000;
        for (var k = 0; k < 2 * Demo.POSES; k++) {
            Demo.aplicar(modelo, inicio + k);
            var i = (inicio + k) % Demo.POSES;
            Test.assertEqual(modelo.pinguim, i);
            Test.assertEqual(modelo.passos as Number, Demo.PASSOS[i]);
            Test.assertEqual(modelo.batimento as Number, Demo.BATIMENTO[i]);
        }
        return true;
    }
}
