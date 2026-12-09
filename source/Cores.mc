import Toybox.Lang;

// Cores fixas da SPEC (docs/SPEC.md, seção Cores).
module Cores {
    const FUNDO = 0x000000;
    const VERDE_MENTA = 0x8AFAC0;
    const ROSA = 0xFB6EBA;
    const AMARELO = 0xFFD94A;
    const AZUL = 0x62C8FF;
    const LARANJA = 0xFF9A1F;
    const ROXO = 0xB690FF;
    const VERMELHO = 0xFD5044;
    const AZUL_BEBE = 0x89CFF0;
    const CREME = 0xF6F0DC;
    const RABISCO_PINGUIM = 0x949084;
    const DETALHE_PINGUIM = 0xFF5548;
    const AGUA_PINGUIM = 0x6EC6FF;

    const DATA = VERDE_MENTA;
    const PASSOS = AZUL_BEBE;
    const BATIMENTO = VERMELHO;

    // Telas com cor cheia: a cor sai como está.
    (:coresCheias)
    function mapear(cor as Number) as Number {
        return cor;
    }

    // Telas de 64 cores (componentes 00, 55, AA, FF): cada cor da paleta num
    // tom próprio; só vermelho e acessórios do pinguim dividem 0xFF5555.
    (:cores64)
    function mapear(cor as Number) as Number {
        switch (cor) {
            case VERDE_MENTA:     return 0xAAFFAA;
            case ROSA:            return 0xFF55AA;
            case AMARELO:         return 0xFFFF55;
            case AZUL:            return 0x55AAFF;
            case LARANJA:         return 0xFFAA00;
            case ROXO:            return 0xAA55FF;
            case VERMELHO:        return 0xFF5555;
            case AZUL_BEBE:       return 0xAAFFFF;
            case CREME:           return 0xFFFFFF;
            case RABISCO_PINGUIM: return 0xAAAAAA;
            case DETALHE_PINGUIM: return 0xFF5555;
            case AGUA_PINGUIM:    return 0x55FFFF;
            default:              return cor;
        }
    }
}
