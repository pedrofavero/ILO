import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.Time;
import Toybox.WatchUi;

class ILOView extends WatchUi.WatchFace {

    private var _tela as Tela;
    private var _modelo as Modelo;
    private var _dados as Dados;
    // Minuto absoluto do último sorteio.
    private var _minutoSorteado as Number? = null;
    // AMOLED que pede proteção contra burn-in; nos outros, o sleep usa a tela ativa.
    private var _protecao as Boolean;
    private var _sono as Boolean = false;

    function initialize() {
        WatchFace.initialize();
        _tela = new Tela();
        _modelo = new Modelo();
        _dados = new Dados();
        var ajustes = System.getDeviceSettings();
        _protecao = (ajustes has :requiresBurnInProtection) && ajustes.requiresBurnInProtection;
    }

    function onLayout(dc as Dc) as Void {
        _tela.preparar(dc);
    }

    function onShow() as Void {
        _dados.lerPerfil();
    }

    function onUpdate(dc as Dc) as Void {
        var inicio = Medida.inicio();
        Medida.antes(self);
        var sono = _protecao && _sono;
        _dados.ler(_modelo);
        Medida.fase(_modelo, sono);
        var minuto = Medida.minuto(Time.now().value() / 60);
        if (minuto != _minutoSorteado) {
            Sorteio.sortear(Sorteio.semente(minuto), _modelo.modelosHora, _modelo.coresHora);
            _minutoSorteado = minuto;
        }
        demonstrar(minuto);
        _tela.desenhar(dc, _modelo, sono, minuto);
        Medida.fim(inicio, sono, _modelo.pinguim);
    }

    // Modo demonstração: só no build de tools/demo.sh (ModoDemo ligado).
    (:debug)
    private function demonstrar(minuto as Number) as Void {
        if (ModoDemo.LIGADO) {
            Demo.aplicar(_modelo, minuto);
        }
    }

    (:release)
    private function demonstrar(minuto as Number) as Void {
    }

    function onHide() as Void {
        _tela.soltar();
    }

    function onEnterSleep() as Void {
        _sono = true;
        WatchUi.requestUpdate();
    }

    function onExitSleep() as Void {
        _sono = false;
        WatchUi.requestUpdate();
    }
}
