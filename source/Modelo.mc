import Toybox.Lang;

// O que a tela mostra. Em M1 os valores são fixos.
class Modelo {

    // Modelos de número.
    enum { A, B, C }

    var hora as Number = 10;
    var minuto as Number = 8;
    var dia as Number = 8;
    var mes as Number = 12;
    var passos as Number? = 6240;
    var batimento as Number? = 72;
    // Índice da pose do pinguim, 0 a 9 (arquivos 01 a 10).
    var pinguim as Number = 4;
    // Um por número da hora, na ordem H H M M.
    var modelosHora as Array<Number> = [A, B, C, B];
    var coresHora as Array<Number> = [Cores.AMARELO, Cores.AZUL, Cores.LARANJA, Cores.ROXO];

    function initialize() {
    }
}
