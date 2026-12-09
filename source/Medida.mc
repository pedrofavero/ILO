import Toybox.Lang;
import Toybox.System;

// Medição de tempo, memória e pixels acesos. Só entra no build de medição
// (medir.jungle, tools/medir.sh); no build normal as funções são vazias.
(:medir)
module Medida {

    // Modos de desenho no modo ativo, para separar o custo (ver Rabisco, :medir).
    enum { TUDO, SO_LINHAS, SO_CIRCULOS, NADA, SEM_AA }
    const MODOS = 5;
    const NOMES = ["tudo", "so_linhas", "so_circulos", "nada", "sem_aa"];
    const POSES = 10;
    // Ativo: cada pose tem um redesenho de carga e um em cada modo. Depois, sono
    // forçado (onEnterSleep) com um minuto diferente por redesenho, e fim.
    const PASSOS_ATIVO = POSES * (MODOS + 1);
    const PASSOS_SONO = 2 * POSES;

    var modo as Number = TUDO;
    var linhas as Number = 0;
    var circulos as Number = 0;
    var _carregou as Boolean = false;
    var _pico as Number = 0;
    var _contador as Number = 0;
    var _minutoFixo as Number? = null;

    function inicio() as Number {
        return System.getTimer();
    }

    function antes(view as ILOView) as Void {
        if (_contador == 0) {
            var ajustes = System.getDeviceSettings();
            System.println("MEDIR inicio passos_ativo=" + PASSOS_ATIVO + " burn="
                + ((ajustes has :requiresBurnInProtection)
                ? ajustes.requiresBurnInProtection.toString() : "sem_campo"));
        }
        if (_contador == PASSOS_ATIVO) {
            view.onEnterSleep();
        }
        if (_contador >= PASSOS_ATIVO + PASSOS_SONO) {
            System.println("MEDIR fim");
            System.exit();
        }
    }

    // Hora, data e dados fixos; só a pose (e, no sono, o minuto) muda.
    function fase(modelo as Modelo, sono as Boolean) as Void {
        modelo.hora = 10;
        modelo.dia = 14;
        modelo.mes = 3;
        modelo.passos = 6789;
        modelo.batimento = 72;
        if (_contador >= PASSOS_ATIVO) {
            var i = _contador - PASSOS_ATIVO;
            modelo.pinguim = i % POSES;
            modelo.minuto = i % 60;
            modo = TUDO;
        } else {
            modelo.pinguim = (_contador / (MODOS + 1)) % POSES;
            modelo.minuto = 23;
            var k = _contador % (MODOS + 1);
            modo = k == 0 ? TUDO : k - 1;
        }
        linhas = 0;
        circulos = 0;
        _carregou = false;
    }

    // Minuto fixo no modo ativo (mesmo sorteio); no sono, um por redesenho.
    function minuto(m as Number) as Number {
        if (_minutoFixo == null) {
            _minutoFixo = m;
        }
        var fixo = _minutoFixo as Number;
        return _contador >= PASSOS_ATIVO ? fixo + _contador - PASSOS_ATIVO : fixo;
    }

    function memoria() as Void {
        _carregou = true;
        var usada = System.getSystemStats().usedMemory;
        if (usada > _pico) {
            _pico = usada;
        }
    }

    function fim(inicio as Number, sono as Boolean, fase as Number) as Void {
        var t = System.getTimer() - inicio;
        var carregou = _carregou;
        memoria();
        var total = System.getSystemStats().totalMemory;
        System.println("MEDIR " + (sono ? "sono" : "ativo") + " passo=" + _contador
            + " fase=" + (fase + 1) + " modo=" + NOMES[modo] + " carregou=" + carregou
            + " linhas=" + linhas + " circulos=" + circulos + " t=" + t
            + " pico=" + _pico + " total=" + total);
        _contador++;
    }

    function acesos(hora as Float, total as Float, limite as Float) as Void {
        var area = limite / Protecao.LIMITE_ACESOS;
        System.println("MEDIR acesos hora=" + (100 * hora / area).format("%.2f")
            + " hora_corpo=" + (100 * total / area).format("%.2f"));
    }
}

(:semMedir)
module Medida {

    function inicio() as Number {
        return 0;
    }

    function antes(view as ILOView) as Void {
    }

    function fase(modelo as Modelo, sono as Boolean) as Void {
    }

    function minuto(m as Number) as Number {
        return m;
    }

    function memoria() as Void {
    }

    function fim(inicio as Number, sono as Boolean, fase as Number) as Void {
    }

    function acesos(hora as Float, total as Float, limite as Float) as Void {
    }
}
