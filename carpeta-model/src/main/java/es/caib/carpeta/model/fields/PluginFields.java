package es.caib.carpeta.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD car_plugin */
public interface PluginFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "car_plugin";

    public static final String _TABLE_MODEL = "plugin";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField PLUGINID = new LongField(_TABLE_MODEL, "pluginID", "pluginid", 19);  // PK
    public static final LongField NOMID = new LongField(_TABLE_MODEL, "nomID", "nomid", 19);
    public static final LongField DESCRIPCIOID = new LongField(_TABLE_MODEL, "descripcioID", "descripcioid", 19);
    public static final LongField TITOLLLARGID = new LongField(_TABLE_MODEL, "titolLlargID", "titolllargid", 19);
    public static final LongField SUBTITOLLLARGID = new LongField(_TABLE_MODEL, "subtitolLlargID", "subtitolllargid", 19);
    public static final StringField CONTEXT = new StringField(_TABLE_MODEL, "context", "context", 50);
    public static final LongField LOGOID = new LongField(_TABLE_MODEL, "logoID", "logoid", 19);
    public static final StringField CLASSE = new StringField(_TABLE_MODEL, "classe", "classe", 255);
    public static final StringField PROPIETATS = new StringField(_TABLE_MODEL, "propietats", "propietats", 2147483647);
    public static final BooleanField ACTIU = new BooleanField(_TABLE_MODEL, "actiu", "actiu", 1);
    public static final IntegerField TIPUS = new IntegerField(_TABLE_MODEL, "tipus", "tipus", 10);

    public static final Field<?>[] ALL_PLUGIN_FIELDS = {
        PLUGINID,
        NOMID,
        DESCRIPCIOID,
        TITOLLLARGID,
        SUBTITOLLLARGID,
        CONTEXT,
        LOGOID,
        CLASSE,
        PROPIETATS,
        ACTIU,
        TIPUS
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        PLUGINID
    };
}
