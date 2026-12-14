package es.caib.carpeta.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD car_estadistica */
public interface EstadisticaFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "car_estadistica";

    public static final String _TABLE_MODEL = "estadistica";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField ESTADISTICAID = new LongField(_TABLE_MODEL, "estadisticaID", "estadisticaid", 19);  // PK
    public static final IntegerField TIPUS = new IntegerField(_TABLE_MODEL, "tipus", "tipus", 10);
    public static final TimestampField DATAESTADISTICA = new TimestampField(_TABLE_MODEL, "dataEstadistica", "dataestadistica", 29);
    public static final IntegerField COMPTADOR = new IntegerField(_TABLE_MODEL, "comptador", "comptador", 10);
    public static final LongField PLUGINID = new LongField(_TABLE_MODEL, "pluginID", "pluginid", 19);
    public static final LongField ENTITATID = new LongField(_TABLE_MODEL, "entitatID", "entitatid", 19);

    public static final Field<?>[] ALL_ESTADISTICA_FIELDS = {
        ESTADISTICAID,
        TIPUS,
        DATAESTADISTICA,
        COMPTADOR,
        PLUGINID,
        ENTITATID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        ESTADISTICAID
    };
}
