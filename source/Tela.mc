import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;

// Compõe a tela a partir do Modelo. Cada item é um desenho de traços com
// posição, altura e cor já calculadas.
class Tela {

    private const MAX_ITENS = 32;
    private const MAX_DIGITOS = 6;

    private var _largura as Number = 0;
    private var _d as Float = 0.0;

    private var _numeros as Array<ResourceId>;
    private var _pinguins as Array<ResourceId>;
    private var _barra as Array<Array<Number>>;
    private var _bolinha as Array<Array<Number>>;

    private var _n as Number = 0;
    private var _ids as Array<ResourceId?>;
    private var _tracos as Array<Array<Array<Number>>?>;
    private var _x as Array<Float>;
    private var _y as Array<Float>;
    private var _alt as Array<Float>;
    private var _vb as Array<Number>;
    private var _cor as Array<Number?>;


    private var _digitos as Array<Number>;
    private var _modelo as Modelo?;

    function initialize() {
        _numeros = [
            Rez.JsonData.ILO_Numero_0_A, Rez.JsonData.ILO_Numero_0_B, Rez.JsonData.ILO_Numero_0_C,
            Rez.JsonData.ILO_Numero_1_A, Rez.JsonData.ILO_Numero_1_B, Rez.JsonData.ILO_Numero_1_C,
            Rez.JsonData.ILO_Numero_2_A, Rez.JsonData.ILO_Numero_2_B, Rez.JsonData.ILO_Numero_2_C,
            Rez.JsonData.ILO_Numero_3_A, Rez.JsonData.ILO_Numero_3_B, Rez.JsonData.ILO_Numero_3_C,
            Rez.JsonData.ILO_Numero_4_A, Rez.JsonData.ILO_Numero_4_B, Rez.JsonData.ILO_Numero_4_C,
            Rez.JsonData.ILO_Numero_5_A, Rez.JsonData.ILO_Numero_5_B, Rez.JsonData.ILO_Numero_5_C,
            Rez.JsonData.ILO_Numero_6_A, Rez.JsonData.ILO_Numero_6_B, Rez.JsonData.ILO_Numero_6_C,
            Rez.JsonData.ILO_Numero_7_A, Rez.JsonData.ILO_Numero_7_B, Rez.JsonData.ILO_Numero_7_C,
            Rez.JsonData.ILO_Numero_8_A, Rez.JsonData.ILO_Numero_8_B, Rez.JsonData.ILO_Numero_8_C,
            Rez.JsonData.ILO_Numero_9_A, Rez.JsonData.ILO_Numero_9_B, Rez.JsonData.ILO_Numero_9_C
        ];
        _pinguins = [
            Rez.JsonData.ILO_Pinguim_01_sonolento,
            Rez.JsonData.ILO_Pinguim_02_acordando,
            Rez.JsonData.ILO_Pinguim_03_aquecendo,
            Rez.JsonData.ILO_Pinguim_04_no_ritmo,
            Rez.JsonData.ILO_Pinguim_05_empolgado,
            Rez.JsonData.ILO_Pinguim_06_quase_la,
            Rez.JsonData.ILO_Pinguim_07_meta_batida,
            Rez.JsonData.ILO_Pinguim_08_especial_ofegante,
            Rez.JsonData.ILO_Pinguim_09_especial_dormindo,
            Rez.JsonData.ILO_Pinguim_10_especial_sem_bateria
        ];

        // Barra e ponto de milhar no viewBox dos números (décimos), centrados em x.
        var meio = Layout.NUMERO_VB_L * 5;
        var base = (Layout.NUMERO_BASE * Layout.NUMERO_VB_A * 10).toNumber();
        var topo = (Layout.NUMERO_TOPO * Layout.NUMERO_VB_A * 10).toNumber();
        var desvio = (Layout.BARRA_INCLINACAO * Layout.NUMERO_VB_A * 10).toNumber();
        _barra = [[Cores.mapear(Cores.DATA), Layout.NUMERO_ESPESSURA10, meio - desvio, base, meio + desvio, topo]];
        _bolinha = [[Cores.mapear(Cores.PASSOS), Layout.NUMERO_ESPESSURA10, meio, base]];

        _ids = new Array<ResourceId?>[MAX_ITENS];
        _tracos = new Array<Array<Array<Number>>?>[MAX_ITENS];
        _x = new Array<Float>[MAX_ITENS];
        _y = new Array<Float>[MAX_ITENS];
        _alt = new Array<Float>[MAX_ITENS];
        _vb = new Array<Number>[MAX_ITENS];
        _cor = new Array<Number?>[MAX_ITENS];
        _digitos = new Array<Number>[MAX_DIGITOS];
    }

    function preparar(dc as Dc) as Void {
        _largura = dc.getWidth();
        var h = dc.getHeight();
        _d = (_largura < h ? _largura : h).toFloat();
        _modelo = null;
    }

    // Solta tudo o que foi carregado.
    function soltar() as Void {
        for (var i = 0; i < MAX_ITENS; i++) {
            _tracos[i] = null;
            _ids[i] = null;
        }
        _n = 0;
        _modelo = null;
    }

    function desenhar(dc as Dc, modelo as Modelo) as Void {
        if (_modelo != modelo) {
            carregar(modelo);
        }
        if (dc has :setAntiAlias) {
            dc.setAntiAlias(true);
        }
        dc.setColor(Cores.FUNDO, Cores.FUNDO);
        dc.clear();

        for (var i = 0; i < _n; i++) {
            var t = _tracos[i];
            if (t != null) {
                Rabisco.desenhar(dc, t, _x[i], _y[i], _alt[i], _vb[i], _cor[i]);
            }
        }
    }

    // Carrega só os desenhos do modelo e calcula onde cada um fica.
    private function carregar(modelo as Modelo) as Void {
        soltar();
        _modelo = modelo;
        var cx = _largura / 2.0;

        // Data: calendário + DD/MM.
        var h = Layout.DATA_ALTURA * _d;
        var y = Layout.DATA_Y * _d;
        var largura = h * Layout.AVANCO_ICONE
            + 4 * h * Layout.AVANCO_NUMERO + h * Layout.AVANCO_SEPARADOR;
        var x = cx - largura / 2;
        incluir(Rez.JsonData.ILO_Calendario_5, null, x, y - h / 2, h, Layout.ICONE_VB, null);
        x += h * Layout.AVANCO_ICONE;
        x = numero(modelo.dia, 2, x, y, h, Cores.DATA);
        x = separador(_barra, x, y, h);
        numero(modelo.mes, 2, x, y, h, Cores.DATA);

        // Hora: HH:MM.
        h = Layout.HORA_ALTURA * _d;
        y = Layout.HORA_Y * _d;
        largura = 4 * h * Layout.AVANCO_NUMERO + h * Layout.AVANCO_DOIS_PONTOS;
        x = cx - largura / 2;
        x = digitoHora(modelo, 0, modelo.hora / 10, x, y, h);
        x = digitoHora(modelo, 1, modelo.hora % 10, x, y, h);
        x = glifo(Rez.JsonData.ILO_Dois_Pontos, null, Layout.AVANCO_DOIS_PONTOS, x, y, h, null);
        x = digitoHora(modelo, 2, modelo.minuto / 10, x, y, h);
        digitoHora(modelo, 3, modelo.minuto % 10, x, y, h);

        // Pinguim.
        h = Layout.PINGUIM_ALTURA * _d;
        y = Layout.PINGUIM_Y * _d;
        var l = h * Layout.PINGUIM_VB_L / Layout.PINGUIM_VB_A;
        var pinguim = Application.loadResource(_pinguins[modelo.pinguim]) as Array<Array<Number>>;
        if (h < Layout.PINGUIM_RABISCO_MIN_PX) {
            pinguim = semCor(pinguim, Cores.RABISCO_PINGUIM);
        }
        mapearCores(pinguim);
        incluir(null, pinguim, cx - l / 2, y - h / 2, h, Layout.PINGUIM_VB_A, null);

        // Rodapé: pegada + passos, vão, coração + batimento.
        h = Layout.RODAPE_ALTURA * _d;
        y = Layout.RODAPE_Y * _d;
        var passos = modelo.passos;
        var bpm = modelo.batimento;
        var nPassos = passos != null ? quantosDigitos(passos) : 0;
        var nBpm = bpm != null ? quantosDigitos(bpm) : 0;
        largura = 2 * h * Layout.AVANCO_ICONE + h * Layout.VAO_RODAPE
            + (nPassos + nBpm) * h * Layout.AVANCO_NUMERO;
        if (nPassos > 3) {
            largura += h * Layout.AVANCO_SEPARADOR;
        }
        x = cx - largura / 2;

        incluir(Rez.JsonData.ILO_Pegada, null, x, y - h / 2, h, Layout.ICONE_VB, null);
        x += h * Layout.AVANCO_ICONE;
        if (passos != null) {
            x = numeroComMilhar(passos, nPassos, x, y, h);
        }
        x += h * Layout.VAO_RODAPE;
        incluir(Rez.JsonData.ILO_Coracao_A, null, x, y - h / 2, h, Layout.ICONE_VB, null);
        x += h * Layout.AVANCO_ICONE;
        if (bpm != null) {
            numero(bpm, nBpm, x, y, h, Cores.BATIMENTO);
        }
    }

    private function digitoHora(modelo as Modelo, i as Number, digito as Number,
            x as Float, y as Float, h as Float) as Float {
        var id = _numeros[digito * 3 + modelo.modelosHora[i]];
        return glifo(id, null, Layout.AVANCO_NUMERO, x, y, h, modelo.coresHora[i]);
    }

    // Número com quantidade fixa de dígitos (zeros à esquerda), modelo A.
    private function numero(valor as Number, n as Number, x as Float, y as Float,
            h as Float, cor as Number) as Float {
        separarDigitos(valor, n);
        for (var i = 0; i < n; i++) {
            x = glifo(_numeros[_digitos[i] * 3], null, Layout.AVANCO_NUMERO, x, y, h, cor);
        }
        return x;
    }

    private function numeroComMilhar(valor as Number, n as Number, x as Float, y as Float,
            h as Float) as Float {
        separarDigitos(valor, n);
        for (var i = 0; i < n; i++) {
            if (i > 0 && (n - i) % 3 == 0) {
                x = separador(_bolinha, x, y, h);
            }
            x = glifo(_numeros[_digitos[i] * 3], null, Layout.AVANCO_NUMERO, x, y, h, Cores.PASSOS);
        }
        return x;
    }

    private function separador(tracos as Array<Array<Number>>, x as Float, y as Float,
            h as Float) as Float {
        return glifo(null, tracos, Layout.AVANCO_SEPARADOR, x, y, h, null);
    }

    // Glifo no viewBox dos números, centrado na sua célula de avanço; devolve o x seguinte.
    private function glifo(id as ResourceId?, tracos as Array<Array<Number>>?, avanco as Float,
            x as Float, y as Float, h as Float, cor as Number?) as Float {
        var celula = h * avanco;
        var l = h * Layout.NUMERO_VB_L / Layout.NUMERO_VB_A;
        incluir(id, tracos, x + (celula - l) / 2, y - h / 2, h, Layout.NUMERO_VB_A, cor);
        return x + celula;
    }

    // Guarda um item; um recurso já carregado é reaproveitado.
    private function incluir(id as ResourceId?, tracos as Array<Array<Number>>?, x as Float,
            y as Float, h as Float, vb as Number, cor as Number?) as Void {
        if (_n >= MAX_ITENS) {
            return;
        }
        if (id != null) {
            for (var j = 0; j < _n && tracos == null; j++) {
                if (_ids[j] == id) {
                    tracos = _tracos[j];
                }
            }
            if (tracos == null) {
                tracos = Application.loadResource(id) as Array<Array<Number>>;
                mapearCores(tracos);
            }
        }
        _ids[_n] = id;
        _tracos[_n] = tracos;
        _x[_n] = x;
        _y[_n] = y;
        _alt[_n] = h;
        _vb[_n] = vb;
        _cor[_n] = cor != null ? Cores.mapear(cor) : null;
        _n++;
    }

    // Troca a cor gravada de cada traço pela da tela (só muda em 64 cores).
    private function mapearCores(tracos as Array<Array<Number>>) as Void {
        for (var i = 0; i < tracos.size(); i++) {
            tracos[i][0] = Cores.mapear(tracos[i][0]);
        }
    }

    // Cópia dos traços sem os de uma cor.
    private function semCor(tracos as Array<Array<Number>>, cor as Number) as Array<Array<Number>> {
        var n = 0;
        for (var i = 0; i < tracos.size(); i++) {
            if (tracos[i][0] != cor) {
                n++;
            }
        }
        var r = new Array<Array<Number>>[n];
        n = 0;
        for (var i = 0; i < tracos.size(); i++) {
            if (tracos[i][0] != cor) {
                r[n] = tracos[i];
                n++;
            }
        }
        return r;
    }

    private function quantosDigitos(valor as Number) as Number {
        var n = 1;
        while (valor >= 10 && n < MAX_DIGITOS) {
            valor /= 10;
            n++;
        }
        return n;
    }

    private function separarDigitos(valor as Number, n as Number) as Void {
        for (var i = n - 1; i >= 0; i--) {
            _digitos[i] = valor % 10;
            valor /= 10;
        }
    }
}
