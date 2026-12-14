package es.caib.carpeta.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD car_pluginentitat */
public interface PluginEntitatFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "car_pluginentitat";

    public static final String _TABLE_MODEL = "pluginEntitat";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField PLUGINENTITATID = new LongField(_TABLE_MODEL, "pluginEntitatID", "pluginentitatid", 19);  // PK
    public static final LongField PLUGINID = new LongField(_TABLE_MODEL, "pluginID", "pluginid", 19);
    public static final LongField ENTITATID = new LongField(_TABLE_MODEL, "entitatID", "entitatid", 19);
    public static final BooleanField ACTIU = new BooleanField(_TABLE_MODEL, "actiu", "actiu", 1);
    public static final LongField SECCIOID = new LongField(_TABLE_MODEL, "seccioID", "seccioid", 19);
    public static final IntegerField ORDRE = new IntegerField(_TABLE_MODEL, "ordre", "ordre", 10);

    public static final Field<?>[] ALL_PLUGINENTITAT_FIELDS = {
        PLUGINENTITATID,
        PLUGINID,
        ENTITATID,
        ACTIU,
        SECCIOID,
        ORDRE
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        PLUGINENTITATID
    };
}
