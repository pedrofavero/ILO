import Toybox.Lang;
import Toybox.Test;

// Testes de Fase: limites exatos, nulls, histerese e prioridade.
(:test)
module FaseTest {

    const H = 3600;

    function passos(n as Number?, meta as Number?) as Number {
        return Fase.fase(n, meta, 70, 150, 80, false, null);
    }

    (:test)
    function limitesMeta10000(logger as Test.Logger) as Boolean {
        Test.assertEqual(passos(0, 10000), Fase.SONOLENTO);
        Test.assertEqual(passos(999, 10000), Fase.SONOLENTO);
        Test.assertEqual(passos(1000, 10000), Fase.ACORDANDO);
        Test.assertEqual(passos(2499, 10000), Fase.ACORDANDO);
        Test.assertEqual(passos(2500, 10000), Fase.AQUECENDO);
        Test.assertEqual(passos(3999, 10000), Fase.AQUECENDO);
        Test.assertEqual(passos(4000, 10000), Fase.NO_RITMO);
        Test.assertEqual(passos(5999, 10000), Fase.NO_RITMO);
        Test.assertEqual(passos(6000, 10000), Fase.EMPOLGADO);
        Test.assertEqual(passos(7999, 10000), Fase.EMPOLGADO);
        Test.assertEqual(passos(8000, 10000), Fase.QUASE_LA);
        Test.assertEqual(passos(9999, 10000), Fase.QUASE_LA);
        Test.assertEqual(passos(10000, 10000), Fase.META_BATIDA);
        Test.assertEqual(passos(25000, 10000), Fase.META_BATIDA);
        return true;
    }

    (:test)
    function limitesOutraMeta(logger as Test.Logger) as Boolean {
        Test.assertEqual(passos(799, 8000), Fase.SONOLENTO);
        Test.assertEqual(passos(800, 8000), Fase.ACORDANDO);
        Test.assertEqual(passos(1999, 8000), Fase.ACORDANDO);
        Test.assertEqual(passos(2000, 8000), Fase.AQUECENDO);
        Test.assertEqual(passos(3200, 8000), Fase.NO_RITMO);
        Test.assertEqual(passos(4800, 8000), Fase.EMPOLGADO);
        Test.assertEqual(passos(6400, 8000), Fase.QUASE_LA);
        Test.assertEqual(passos(7999, 8000), Fase.QUASE_LA);
        Test.assertEqual(passos(8000, 8000), Fase.META_BATIDA);
        return true;
    }

    (:test)
    function nulls(logger as Test.Logger) as Boolean {
        Test.assertEqual(passos(null, 10000), Fase.AQUECENDO);
        Test.assertEqual(passos(null, null), Fase.AQUECENDO);
        Test.assertEqual(passos(9999, null), Fase.QUASE_LA);
        Test.assertEqual(passos(10000, null), Fase.META_BATIDA);
        Test.assertEqual(passos(9999, 0), Fase.QUASE_LA);
        Test.assertEqual(passos(10000, 0), Fase.META_BATIDA);
        Test.assertEqual(Fase.fase(0, 10000, null, 150, 80, false, Fase.OFEGANTE), Fase.SONOLENTO);
        Test.assertEqual(Fase.fase(0, 10000, 70, 150, null, false, null), Fase.SONOLENTO);
        Test.assertEqual(Fase.limiteAlto(null), Fase.LIMITE_PADRAO);
        Test.assertEqual(Fase.limiteAlto([90, 110, 130] as Array<Number>), Fase.LIMITE_PADRAO);
        Test.assertEqual(Fase.limiteAlto([90, 110, 130, 160, 175, 190] as Array<Number>), 160);
        Test.assertEqual(Fase.entreDormirEAcordar(2 * H, null, 7 * H), false);
        Test.assertEqual(Fase.entreDormirEAcordar(2 * H, 23 * H, null), false);
        Test.assertEqual(Fase.entreDormirEAcordar(2 * H, 7 * H, 7 * H), false);
        return true;
    }

    (:test)
    function histereseOfegante(logger as Test.Logger) as Boolean {
        Test.assertEqual(Fase.fase(0, 10000, 149, 150, 80, false, null), Fase.SONOLENTO);
        Test.assertEqual(Fase.fase(0, 10000, 150, 150, 80, false, null), Fase.OFEGANTE);
        Test.assertEqual(Fase.fase(0, 10000, 145, 150, 80, false, Fase.OFEGANTE), Fase.OFEGANTE);
        Test.assertEqual(Fase.fase(0, 10000, 140, 150, 80, false, Fase.OFEGANTE), Fase.OFEGANTE);
        Test.assertEqual(Fase.fase(0, 10000, 139, 150, 80, false, Fase.OFEGANTE), Fase.SONOLENTO);
        Test.assertEqual(Fase.fase(0, 10000, 145, 150, 80, false, Fase.SONOLENTO), Fase.SONOLENTO);
        return true;
    }

    (:test)
    function prioridade(logger as Test.Logger) as Boolean {
        Test.assertEqual(Fase.fase(0, 10000, 180, 150, 5, true, null), Fase.DORMINDO);
        Test.assertEqual(Fase.fase(0, 10000, 180, 150, 5, false, null), Fase.OFEGANTE);
        Test.assertEqual(Fase.fase(10000, 10000, 70, 150, 15, false, null), Fase.SEM_BATERIA);
        Test.assertEqual(Fase.fase(10000, 10000, 70, 150, 15.0f, false, null), Fase.SEM_BATERIA);
        Test.assertEqual(Fase.fase(10000, 10000, 70, 150, 15.5f, false, null), Fase.META_BATIDA);
        Test.assertEqual(Fase.fase(10000, 10000, 70, 150, 16, false, null), Fase.META_BATIDA);
        Test.assertEqual(Fase.fase(10000, 10000, 70, 150, 16, false, Fase.SEM_BATERIA), Fase.META_BATIDA);
        return true;
    }

    (:test)
    function janelaDeSono(logger as Test.Logger) as Boolean {
        Test.assertEqual(Fase.entreDormirEAcordar(22 * H, 23 * H, 7 * H), false);
        Test.assertEqual(Fase.entreDormirEAcordar(23 * H, 23 * H, 7 * H), true);
        Test.assertEqual(Fase.entreDormirEAcordar(0, 23 * H, 7 * H), true);
        Test.assertEqual(Fase.entreDormirEAcordar(7 * H - 60, 23 * H, 7 * H), true);
        Test.assertEqual(Fase.entreDormirEAcordar(7 * H, 23 * H, 7 * H), false);
        Test.assertEqual(Fase.entreDormirEAcordar(13 * H - 60, 13 * H, 15 * H), false);
        Test.assertEqual(Fase.entreDormirEAcordar(13 * H, 13 * H, 15 * H), true);
        Test.assertEqual(Fase.entreDormirEAcordar(15 * H, 13 * H, 15 * H), false);
        return true;
    }
}
