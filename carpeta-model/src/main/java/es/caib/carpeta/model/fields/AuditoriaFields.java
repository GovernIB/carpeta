package es.caib.carpeta.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD car_auditoria */
public interface AuditoriaFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "car_auditoria";

    public static final String _TABLE_MODEL = "auditoria";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField AUDITORIAID = new LongField(_TABLE_MODEL, "auditoriaID", "auditoriaid", 19);  // PK
    public static final IntegerField TIPUS = new IntegerField(_TABLE_MODEL, "tipus", "tipus", 10);
    public static final StringField OBJECTE = new StringField(_TABLE_MODEL, "objecte", "objecte", 255);
    public static final TimestampField DATAAUDIT = new TimestampField(_TABLE_MODEL, "dataAudit", "dataaudit", 29);
    public static final StringField USERNAME = new StringField(_TABLE_MODEL, "username", "username", 255);
    public static final LongField ENTITATID = new LongField(_TABLE_MODEL, "entitatID", "entitatid", 19);

    public static final Field<?>[] ALL_AUDITORIA_FIELDS = {
        AUDITORIAID,
        TIPUS,
        OBJECTE,
        DATAAUDIT,
        USERNAME,
        ENTITATID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        AUDITORIAID
    };
}
