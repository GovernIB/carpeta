package es.caib.carpeta.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD car_entitat */
public interface EntitatFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "car_entitat";

    public static final String _TABLE_MODEL = "entitat";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField ENTITATID = new LongField(_TABLE_MODEL, "entitatID", "entitatid", 19);  // PK
    public static final LongField NOMID = new LongField(_TABLE_MODEL, "nomID", "nomid", 19);
    public static final LongField DESCRIPCIOID = new LongField(_TABLE_MODEL, "descripcioID", "descripcioid", 19);
    public static final StringField CODI = new StringField(_TABLE_MODEL, "codi", "codi", 30);
    public static final StringField CODIDIR3 = new StringField(_TABLE_MODEL, "codiDir3", "codidir3", 255);
    public static final BooleanField ACTIVA = new BooleanField(_TABLE_MODEL, "activa", "activa", 1);
    public static final StringField COLORMENU = new StringField(_TABLE_MODEL, "colorMenu", "colormenu", 100);
    public static final LongField LOGOCAPBACKID = new LongField(_TABLE_MODEL, "logoCapBackID", "logocapbackid", 19);
    public static final LongField LOGOPEUBACKID = new LongField(_TABLE_MODEL, "logoPeuBackID", "logopeubackid", 19);
    public static final LongField LOGOLATERALFRONTID = new LongField(_TABLE_MODEL, "logoLateralFrontID", "logolateralfrontid", 19);
    public static final StringField VERSIO = new StringField(_TABLE_MODEL, "versio", "versio", 50);
    public static final LongField ICONID = new LongField(_TABLE_MODEL, "iconID", "iconid", 19);
    public static final StringField WEBENTITAT = new StringField(_TABLE_MODEL, "webEntitat", "webentitat", 255);
    public static final StringField ENTITATDESCFRONT = new StringField(_TABLE_MODEL, "entitatDescFront", "entitatdescfront", 4000);
    public static final StringField SUPORTWEB = new StringField(_TABLE_MODEL, "suportWeb", "suportweb", 255);
    public static final StringField SUPORTTELEFON = new StringField(_TABLE_MODEL, "suportTelefon", "suporttelefon", 255);
    public static final StringField SUPORTEMAIL = new StringField(_TABLE_MODEL, "suportEmail", "suportemail", 255);
    public static final StringField SUPORTFAQ = new StringField(_TABLE_MODEL, "suportFAQ", "suportfaq", 255);
    public static final StringField SUPORTQSSI = new StringField(_TABLE_MODEL, "suportqssi", "suportqssi", 255);
    public static final StringField SUPORTAUTENTICACIO = new StringField(_TABLE_MODEL, "suportautenticacio", "suportautenticacio", 255);
    public static final LongField PLUGINLOGINID = new LongField(_TABLE_MODEL, "pluginLoginID", "pluginloginid", 19);
    public static final LongField LOGINTEXTID = new LongField(_TABLE_MODEL, "loginTextID", "logintextid", 19);
    public static final LongField FITXERCSSID = new LongField(_TABLE_MODEL, "fitxerCssID", "fitxercss", 19);
    public static final StringField CONTEXT = new StringField(_TABLE_MODEL, "context", "context", 255);
    public static final StringField COMMIT = new StringField(_TABLE_MODEL, "commit", "commit", 255);
    public static final BooleanField SHOWLASTLOGIN = new BooleanField(_TABLE_MODEL, "ShowLastLogin", "showlastlogin", 1);
    public static final StringField AVISLEGALCA = new StringField(_TABLE_MODEL, "avisLegalCa", "avislegalca", 2147483647);
    public static final StringField AVISLEGALES = new StringField(_TABLE_MODEL, "avisLegalEs", "avislegales", 2147483647);
    public static final StringField ACCESSIBILITATCA = new StringField(_TABLE_MODEL, "accessibilitatCa", "accessibilitatca", 2147483647);
    public static final StringField ACCESSIBILITATES = new StringField(_TABLE_MODEL, "accessibilitatEs", "accessibilitates", 2147483647);
    public static final StringField TEXTINFOTOPES = new StringField(_TABLE_MODEL, "textInfoTopEs", "txtinfotopes", 2147483647);
    public static final StringField TEXTINFOTOPCA = new StringField(_TABLE_MODEL, "TextInfoTopCa", "txtinfotopca", 2147483647);
    public static final StringField TEXTINFOBOTES = new StringField(_TABLE_MODEL, "TextInfoBotEs", "txtinfobotes", 2147483647);
    public static final StringField TEXTINFOBOTCA = new StringField(_TABLE_MODEL, "TextInfoBotCa", "txtinfobotca", 2147483647);

    public static final Field<?>[] ALL_ENTITAT_FIELDS = {
        ENTITATID,
        NOMID,
        DESCRIPCIOID,
        CODI,
        CODIDIR3,
        ACTIVA,
        COLORMENU,
        LOGOCAPBACKID,
        LOGOPEUBACKID,
        LOGOLATERALFRONTID,
        VERSIO,
        ICONID,
        WEBENTITAT,
        ENTITATDESCFRONT,
        SUPORTWEB,
        SUPORTTELEFON,
        SUPORTEMAIL,
        SUPORTFAQ,
        SUPORTQSSI,
        SUPORTAUTENTICACIO,
        PLUGINLOGINID,
        LOGINTEXTID,
        FITXERCSSID,
        CONTEXT,
        COMMIT,
        SHOWLASTLOGIN,
        AVISLEGALCA,
        AVISLEGALES,
        ACCESSIBILITATCA,
        ACCESSIBILITATES,
        TEXTINFOTOPES,
        TEXTINFOTOPCA,
        TEXTINFOBOTES,
        TEXTINFOBOTCA
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        ENTITATID
    };
}
