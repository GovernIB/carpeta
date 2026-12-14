package es.caib.carpeta.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD car_notificacioapp */
public interface NotificacioAppFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "car_notificacioapp";

    public static final String _TABLE_MODEL = "notificacioApp";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField NOTIFICACIOAPPID = new LongField(_TABLE_MODEL, "notificacioAppID", "notificacioappid", 19);  // PK
    public static final StringField CODI = new StringField(_TABLE_MODEL, "codi", "codi", 50);
    public static final LongField TITOLID = new LongField(_TABLE_MODEL, "titolID", "titolid", 19);
    public static final LongField MISSATGEID = new LongField(_TABLE_MODEL, "missatgeID", "missatgeid", 19);
    public static final LongField FRONTPLUGINID = new LongField(_TABLE_MODEL, "frontPluginID", "frontpluginid", 19);
    public static final StringField AJUDA = new StringField(_TABLE_MODEL, "ajuda", "ajuda", 2147483647);
    public static final BooleanField ACTIVA = new BooleanField(_TABLE_MODEL, "activa", "activa", 1);
    public static final LongField ENTITATID = new LongField(_TABLE_MODEL, "entitatID", "entitatid", 19);

    public static final Field<?>[] ALL_NOTIFICACIOAPP_FIELDS = {
        NOTIFICACIOAPPID,
        CODI,
        TITOLID,
        MISSATGEID,
        FRONTPLUGINID,
        AJUDA,
        ACTIVA,
        ENTITATID
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        NOTIFICACIOAPPID
    };
}
