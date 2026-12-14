package es.caib.carpeta.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD car_log */
public interface LogCarpetaFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "car_log";

    public static final String _TABLE_MODEL = "logCarpeta";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField LOGID = new LongField(_TABLE_MODEL, "logID", "logid", 19);  // PK
    public static final StringField DESCRIPCIO = new StringField(_TABLE_MODEL, "descripcio", "descripcio", 2000);
    public static final IntegerField TIPUS = new IntegerField(_TABLE_MODEL, "tipus", "tipus", 10);
    public static final IntegerField ESTAT = new IntegerField(_TABLE_MODEL, "estat", "estat", 10);
    public static final LongField PLUGINID = new LongField(_TABLE_MODEL, "pluginID", "pluginid", 19);
    public static final StringField ENTITATCODI = new StringField(_TABLE_MODEL, "entitatCodi", "entitatcodi", 9);
    public static final LongField TEMPS = new LongField(_TABLE_MODEL, "temps", "temps", 19);
    public static final TimestampField DATAINICI = new TimestampField(_TABLE_MODEL, "dataInici", "datainici", 29);
    public static final StringField PETICIO = new StringField(_TABLE_MODEL, "peticio", "peticio", 255);
    public static final StringField ERROR = new StringField(_TABLE_MODEL, "error", "error", 2147483647);
    public static final StringField EXCEPCIO = new StringField(_TABLE_MODEL, "excepcio", "excepcio", 2147483647);
    public static final StringField IDSESSIO = new StringField(_TABLE_MODEL, "idSessio", "idsessio", 2147483647);

    public static final Field<?>[] ALL_LOGCARPETA_FIELDS = {
        LOGID,
        DESCRIPCIO,
        TIPUS,
        ESTAT,
        PLUGINID,
        ENTITATCODI,
        TEMPS,
        DATAINICI,
        PETICIO,
        ERROR,
        EXCEPCIO,
        IDSESSIO
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        LOGID
    };
}
