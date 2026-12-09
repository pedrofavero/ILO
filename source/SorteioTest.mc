import Toybox.Lang;
import Toybox.Test;

// Testes de Sorteio: 1.000 sorteios por regra.
(:test)
module SorteioTest {

    const VEZES = 1000;

    (:test)
    function vizinhosSemCorRepetida(logger as Test.Logger) as Boolean {
        var modelos = [0, 0, 0, 0] as Array<Number>;
        var cores = [0, 0, 0, 0] as Array<Number>;
        for (var s = 0; s < VEZES; s++) {
            Sorteio.sortear(Sorteio.semente(s), modelos, cores);
            for (var i = 0; i < 3; i++) {
                Test.assertNotEqualMessage(cores[i], cores[i + 1], "vizinhos " + i + " no sorteio " + s);
            }
        }
        return true;
    }

    (:test)
    function modeloSempreABC(logger as Test.Logger) as Boolean {
        var modelos = [0, 0, 0, 0] as Array<Number>;
        var cores = [0, 0, 0, 0] as Array<Number>;
        for (var s = 0; s < VEZES; s++) {
            Sorteio.sortear(Sorteio.semente(s), modelos, cores);
            for (var i = 0; i < 4; i++) {
                var m = modelos[i];
                Test.assertMessage(m == Modelo.A || m == Modelo.B || m == Modelo.C,
                    "modelo " + m + " no sorteio " + s);
            }
        }
        return true;
    }

    (:test)
    function coresDaPaleta(logger as Test.Logger) as Boolean {
        var modelos = [0, 0, 0, 0] as Array<Number>;
        var cores = [0, 0, 0, 0] as Array<Number>;
        for (var s = 0; s < VEZES; s++) {
            Sorteio.sortear(Sorteio.semente(s), modelos, cores);
            for (var i = 0; i < 4; i++) {
                Test.assertMessage(Sorteio.CORES.indexOf(cores[i]) >= 0, "cor fora da paleta no sorteio " + s);
            }
        }
        return true;
    }

    (:test)
    function semRosaJuntoDosDoisPontos(logger as Test.Logger) as Boolean {
        var modelos = [0, 0, 0, 0] as Array<Number>;
        var cores = [0, 0, 0, 0] as Array<Number>;
        for (var s = 0; s < VEZES; s++) {
            Sorteio.sortear(Sorteio.semente(s), modelos, cores);
            Test.assertNotEqualMessage(cores[1], Cores.ROSA, "posição 1 rosa no sorteio " + s);
            Test.assertNotEqualMessage(cores[2], Cores.ROSA, "posição 2 rosa no sorteio " + s);
        }
        return true;
    }

    (:test)
    function mesmaSementeMesmoResultado(logger as Test.Logger) as Boolean {
        var m1 = [0, 0, 0, 0] as Array<Number>;
        var c1 = [0, 0, 0, 0] as Array<Number>;
        var m2 = [0, 0, 0, 0] as Array<Number>;
        var c2 = [0, 0, 0, 0] as Array<Number>;
        for (var s = 0; s < VEZES; s++) {
            Sorteio.sortear(Sorteio.semente(s), m1, c1);
            Sorteio.sortear(Sorteio.semente(s + 1), m2, c2);
            Sorteio.sortear(Sorteio.semente(s), m2, c2);
            Test.assertMessage(iguais(m1, c1, m2, c2), "semente " + s + " mudou o resultado");
        }
        return true;
    }

    // Minutos consecutivos: o resultado muda em pelo menos 95% dos casos.
    (:test)
    function minutosSeguidosMudam(logger as Test.Logger) as Boolean {
        var mAnt = [0, 0, 0, 0] as Array<Number>;
        var cAnt = [0, 0, 0, 0] as Array<Number>;
        var m = [0, 0, 0, 0] as Array<Number>;
        var c = [0, 0, 0, 0] as Array<Number>;
        var inicio = 29500000; // perto do minuto absoluto de hoje
        Sorteio.sortear(Sorteio.semente(inicio), mAnt, cAnt);
        var iguaisSeguidos = 0;
        for (var s = inicio + 1; s <= inicio + VEZES; s++) {
            Sorteio.sortear(Sorteio.semente(s), m, c);
            if (iguais(m, c, mAnt, cAnt)) {
                iguaisSeguidos++;
            }
            for (var i = 0; i < 4; i++) {
                mAnt[i] = m[i];
                cAnt[i] = c[i];
            }
        }
        logger.debug("minutos seguidos iguais: " + iguaisSeguidos);
        Test.assertMessage(iguaisSeguidos * 20 <= VEZES, "iguais: " + iguaisSeguidos);
        return true;
    }

    // As 7 cores continuam distintas na tabela do device (cheia ou 64 cores).
    (:test)
    function coresDistintasNaTela(logger as Test.Logger) as Boolean {
        var n = Sorteio.CORES.size();
        Test.assertEqual(n, 7);
        for (var i = 0; i < n; i++) {
            for (var j = i + 1; j < n; j++) {
                Test.assertNotEqualMessage(Cores.mapear(Sorteio.CORES[i]), Cores.mapear(Sorteio.CORES[j]),
                    "cores " + i + " e " + j + " iguais na tela");
            }
        }
        return true;
    }

    function iguais(m1 as Array<Number>, c1 as Array<Number>, m2 as Array<Number>,
            c2 as Array<Number>) as Boolean {
        for (var i = 0; i < 4; i++) {
            if (m1[i] != m2[i] || c1[i] != c2[i]) {
                return false;
            }
        }
        return true;
    }
}
