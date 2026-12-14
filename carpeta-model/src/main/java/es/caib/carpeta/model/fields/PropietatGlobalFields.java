package es.caib.carpeta.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD car_propietatglobal */
public interface PropietatGlobalFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "car_propietatglobal";

    public static final String _TABLE_MODEL = "propietatGlobal";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField PROPIETAGLOBALID = new LongField(_TABLE_MODEL, "propietaGlobalID", "propietatglobalid", 19);  // PK
    public static final StringField CODI = new StringField(_TABLE_MODEL, "codi", "codi", 250);
    public static final StringField VALUE = new StringField(_TABLE_MODEL, "value", "value", 4000);
    public static final StringField DESCRIPCIO = new StringField(_TABLE_MODEL, "descripcio", "descripcio", 1000);
    public static final LongField ENTITATID = new LongField(_TABLE_MODEL, "entitatID", "entitatid", 19);

    public static final Field<?>[] ALL_PROPIETATGLOBAL_FIELDS = {
        PROPIETAGLOBALID,
        CODI,
        VALUE,
        DESCRIPCIO,
        ENTITATID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        PROPIETAGLOBALID
    };
}
