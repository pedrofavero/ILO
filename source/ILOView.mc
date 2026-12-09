import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class ILOView extends WatchUi.WatchFace {

    private var _tela as Tela;
    private var _modelo as Modelo;

    function initialize() {
        WatchFace.initialize();
        _tela = new Tela();
        _modelo = new Modelo();
    }

    function onLayout(dc as Dc) as Void {
        _tela.preparar(dc);
    }

    function onUpdate(dc as Dc) as Void {
        _tela.desenhar(dc, _modelo);
    }

    function onHide() as Void {
        _tela.soltar();
    }
}
