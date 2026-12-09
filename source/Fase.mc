import Toybox.Lang;

// Fase do pinguim: lógica pura, sem Dc e sem sensor. Índices = arquivos 01 a 10.
module Fase {

    const SONOLENTO = 0;
    const ACORDANDO = 1;
    const AQUECENDO = 2;
    const NO_RITMO = 3;
    const EMPOLGADO = 4;
    const QUASE_LA = 5;
    const META_BATIDA = 6;
    const OFEGANTE = 7;
    const DORMINDO = 8;
    const SEM_BATERIA = 9;

    const META_PADRAO = 10000;
    const LIMITE_PADRAO = 150;
    const HISTERESE = 10;
    const BATERIA_BAIXA = 15;

    function fase(passos as Number?, meta as Number?, batimento as Number?, limiteAlto as Number,
            bateria as Numeric?, dormindo as Boolean, faseAnterior as Number?) as Number {
        if (dormindo) {
            return DORMINDO;
        }
        if (batimento != null) {
            var limite = faseAnterior == OFEGANTE ? limiteAlto - HISTERESE : limiteAlto;
            if (batimento >= limite) {
                return OFEGANTE;
            }
        }
        if (bateria != null && bateria <= BATERIA_BAIXA) {
            return SEM_BATERIA;
        }
        return pelosPassos(passos, meta);
    }

    // Limites do LEIA-ME em % da meta; comparação inteira para o limite exato.
    function pelosPassos(passos as Number?, meta as Number?) as Number {
        if (passos == null) {
            return AQUECENDO;
        }
        var m = (meta == null || meta <= 0) ? META_PADRAO : meta;
        var p = passos * 100;
        if (p >= m * 100) { return META_BATIDA; }
        if (p >= m * 80) { return QUASE_LA; }
        if (p >= m * 60) { return EMPOLGADO; }
        if (p >= m * 40) { return NO_RITMO; }
        if (p >= m * 25) { return AQUECENDO; }
        if (p >= m * 10) { return ACORDANDO; }
        return SONOLENTO;
    }

    // Segundos desde a meia-noite; a janela pode atravessar a meia-noite.
    function entreDormirEAcordar(agora as Number, dormir as Number?, acordar as Number?) as Boolean {
        if (dormir == null || acordar == null || dormir == acordar) {
            return false;
        }
        if (dormir < acordar) {
            return agora >= dormir && agora < acordar;
        }
        return agora >= dormir || agora < acordar;
    }

    // Topo da zona 3: índice 3 de getHeartRateZones.
    function limiteAlto(zonas as Array<Number>?) as Number {
        if (zonas == null || zonas.size() < 4) {
            return LIMITE_PADRAO;
        }
        var v = zonas[3];
        return (v == null || v <= 0) ? LIMITE_PADRAO : v;
    }
}
