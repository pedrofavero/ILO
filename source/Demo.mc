import Toybox.Lang;

// Modo demonstração (tools/demo.sh): as 10 poses, uma por minuto, com dados
// falsos passados pela lógica real de Fase. Sem Dc e sem sensor.
(:debug)
module Demo {

    const POSES = 10;
    const META = 10000;
    const BATERIA_CHEIA = 80;
    // Por pose, na ordem de Fase (índice = arquivo 01 a 10 menos 1).
    const PASSOS = [0, 1000, 2500, 4000, 6000, 8000, 10000, 6789, 1234, 4321];
    const BATIMENTO = [62, 68, 75, 88, 96, 104, 112, 160, 55, 72];

    function pose(minuto as Number) as Number {
        return minuto % POSES;
    }

    function fase(i as Number) as Number {
        var bateria = i == Fase.SEM_BATERIA ? Fase.BATERIA_BAIXA : BATERIA_CHEIA;
        return Fase.fase(PASSOS[i], META, BATIMENTO[i], Fase.LIMITE_PADRAO, bateria,
            i == Fase.DORMINDO, null);
    }

    // Hora e data ficam as reais; passos, batimento e pose vêm da tabela.
    function aplicar(modelo as Modelo, minuto as Number) as Void {
        var i = pose(minuto);
        modelo.passos = PASSOS[i];
        modelo.batimento = BATIMENTO[i];
        modelo.pinguim = fase(i);
    }
}
