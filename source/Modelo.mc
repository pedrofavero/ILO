import Toybox.Lang;

// O que a tela mostra; Dados preenche a cada onUpdate.
class Modelo {

    // Modelos de número.
    enum { A, B, C }

    var hora as Number = 0;
    var minuto as Number = 0;
    var dia as Number = 1;
    var mes as Number = 1;
    var passos as Number? = null;
    var batimento as Number? = null;
    // Índice da pose do pinguim, 0 a 9 (arquivos 01 a 10); ver Fase.
    var pinguim as Number = Fase.AQUECENDO;
    // Um por número da hora, na ordem H H M M; Sorteio preenche a cada minuto.
    var modelosHora as Array<Number> = [A, B, C, B];
    var coresHora as Array<Number> = [Cores.AMARELO, Cores.AZUL, Cores.LARANJA, Cores.ROXO];

    function initialize() {
    }
}
