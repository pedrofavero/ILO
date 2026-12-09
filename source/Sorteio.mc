import Toybox.Lang;
import Toybox.Math;

// Sorteio de modelo e cor dos 4 números da hora (ordem H H M M): lógica pura,
// sem Dc e sem sensor. A semente vem do minuto, então o mesmo minuto dá sempre
// o mesmo resultado.
module Sorteio {

    // coresDosNumeros de design/dados/paleta.json, na mesma ordem.
    const CORES = [
        Cores.VERDE_MENTA, Cores.ROSA, Cores.AMARELO, Cores.AZUL,
        Cores.LARANJA, Cores.ROXO, Cores.VERMELHO
    ] as Array<Number>;
    const MODELOS = 3;
    const POSICOES = 4;

    // Espalha minutos consecutivos; o estouro de 32 bits é intencional.
    const MULTIPLICADOR = 1103515245;
    const INCREMENTO = 12345;

    function semente(minutoAbsoluto as Number) as Number {
        return minutoAbsoluto * MULTIPLICADOR + INCREMENTO;
    }

    // Preenche os arrays recebidos. Vizinhos nunca repetem a cor e os números
    // colados aos dois pontos (posições 1 e 2) nunca são rosa; a escolha é
    // uniforme entre as cores permitidas em cada posição.
    function sortear(semente as Number, modelos as Array<Number>, cores as Array<Number>) as Void {
        Math.srand(semente);
        var anterior = -1;
        for (var i = 0; i < POSICOES; i++) {
            modelos[i] = Math.rand() % MODELOS;
            var semRosa = i == 1 || i == 2;
            var n = 0;
            for (var c = 0; c < CORES.size(); c++) {
                if (permitida(c, anterior, semRosa)) {
                    n++;
                }
            }
            var k = Math.rand() % n;
            for (var c = 0; c < CORES.size(); c++) {
                if (permitida(c, anterior, semRosa)) {
                    if (k == 0) {
                        cores[i] = CORES[c];
                        anterior = c;
                        break;
                    }
                    k--;
                }
            }
        }
    }

    function permitida(c as Number, anterior as Number, semRosa as Boolean) as Boolean {
        return c != anterior && !(semRosa && CORES[c] == Cores.ROSA);
    }
}
