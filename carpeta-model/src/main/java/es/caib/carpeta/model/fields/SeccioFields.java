package es.caib.carpeta.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD car_seccio */
public interface SeccioFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "car_seccio";

    public static final String _TABLE_MODEL = "seccio";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField SECCIOID = new LongField(_TABLE_MODEL, "seccioID", "seccioid", 19);  // PK
    public static final LongField NOMID = new LongField(_TABLE_MODEL, "nomID", "nomid", 19);
    public static final LongField DESCRIPCIOID = new LongField(_TABLE_MODEL, "descripcioID", "descripcioid", 19);
    public static final StringField CONTEXTE = new StringField(_TABLE_MODEL, "contexte", "context", 50);
    public static final BooleanField ACTIVA = new BooleanField(_TABLE_MODEL, "activa", "activa", 1);
    public static final LongField ICONAID = new LongField(_TABLE_MODEL, "iconaID", "iconaid", 19);
    public static final LongField SECCIOPAREID = new LongField(_TABLE_MODEL, "seccioPareID", "secciopareid", 19);
    public static final LongField ENTITATID = new LongField(_TABLE_MODEL, "entitatID", "entitatid", 19);
    public static final IntegerField ORDRE = new IntegerField(_TABLE_MODEL, "ordre", "ordre", 10);

    public static final Field<?>[] ALL_SECCIO_FIELDS = {
        SECCIOID,
        NOMID,
        DESCRIPCIOID,
        CONTEXTE,
        ACTIVA,
        ICONAID,
        SECCIOPAREID,
        ENTITATID,
        ORDRE
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        SECCIOID
    };
}
