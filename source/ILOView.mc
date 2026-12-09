import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class ILOView extends WatchUi.WatchFace {

    private var _tela as Tela;
    private var _modelo as Modelo;
    private var _dados as Dados;

    function initialize() {
        WatchFace.initialize();
        _tela = new Tela();
        _modelo = new Modelo();
        _dados = new Dados();
    }

    function onLayout(dc as Dc) as Void {
        _tela.preparar(dc);
    }

    function onShow() as Void {
        _dados.lerPerfil();
    }

    function onUpdate(dc as Dc) as Void {
        _dados.ler(_modelo);
        _tela.desenhar(dc, _modelo);
    }

    function onHide() as Void {
        _tela.soltar();
    }
}
