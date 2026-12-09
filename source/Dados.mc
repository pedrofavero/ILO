import Toybox.Activity;
import Toybox.ActivityMonitor;
import Toybox.Lang;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.UserProfile;

// Lê sensores e perfil e preenche o Modelo. Perfil e zonas em lerPerfil (onShow).
class Dados {

    private var _limiteAlto as Number = Fase.LIMITE_PADRAO;
    private var _dormir as Number? = null;
    private var _acordar as Number? = null;
    private var _faseAnterior as Number? = null;

    function initialize() {
    }

    function lerPerfil() as Void {
        var perfil = UserProfile.getProfile();
        var dormir = perfil.sleepTime;
        var acordar = perfil.wakeTime;
        _dormir = dormir != null ? dormir.value() : null;
        _acordar = acordar != null ? acordar.value() : null;
        _limiteAlto = Fase.limiteAlto(UserProfile.getHeartRateZones(UserProfile.HR_ZONE_SPORT_GENERIC));
    }

    function ler(modelo as Modelo) as Void {
        var relogio = System.getClockTime();
        var ajustes = System.getDeviceSettings();
        var hora = relogio.hour;
        if (!ajustes.is24Hour) {
            hora = hora % 12;
            if (hora == 0) {
                hora = 12;
            }
        }
        modelo.hora = hora;
        modelo.minuto = relogio.min;

        var data = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
        modelo.dia = data.day;
        modelo.mes = data.month as Number;

        var atividade = ActivityMonitor.getInfo();
        modelo.passos = atividade.steps;
        var meta = atividade.stepGoal;

        modelo.batimento = batimento();

        var naoPerturbe = (ajustes has :doNotDisturb) && ajustes.doNotDisturb;
        var agora = relogio.hour * 3600 + relogio.min * 60 + relogio.sec;
        var dormindo = naoPerturbe || Fase.entreDormirEAcordar(agora, _dormir, _acordar);

        var fase = Fase.fase(modelo.passos, meta, modelo.batimento, _limiteAlto,
            System.getSystemStats().battery, dormindo, _faseAnterior);
        _faseAnterior = fase;
        modelo.pinguim = fase;
    }

    // Batimento atual; se ausente, a amostra válida mais recente do histórico.
    private function batimento() as Number? {
        var info = Activity.getActivityInfo();
        if (info != null && info.currentHeartRate != null) {
            return info.currentHeartRate;
        }
        if (ActivityMonitor has :getHeartRateHistory) {
            var amostra = ActivityMonitor.getHeartRateHistory(1, true).next();
            if (amostra != null) {
                var bpm = amostra.heartRate;
                if (bpm != null && bpm != ActivityMonitor.INVALID_HR_SAMPLE) {
                    return bpm;
                }
            }
        }
        return null;
    }
}
