package es.caib.carpeta.model.fields;

import org.fundaciobit.genapp.common.query.*;

/** Informació dels camps de la taula de BBDD car_acces */
public interface AccesFields extends java.io.Serializable {
    public static final String _TABLE_SQL = "car_acces";

    public static final String _TABLE_MODEL = "acces";

    public static final String _TABLE_TRANSLATION = _TABLE_MODEL + "." + _TABLE_MODEL;

    public static final LongField ACCESID = new LongField(_TABLE_MODEL, "accesID", "accesid", 19);  // PK
    public static final IntegerField TIPUS = new IntegerField(_TABLE_MODEL, "tipus", "tipus", 10);
    public static final StringField NOM = new StringField(_TABLE_MODEL, "nom", "nom", 255);
    public static final StringField LLINATGES = new StringField(_TABLE_MODEL, "llinatges", "llinatges", 255);
    public static final StringField NIF = new StringField(_TABLE_MODEL, "nif", "nif", 50);
    public static final StringField IP = new StringField(_TABLE_MODEL, "ip", "ip", 100);
    public static final StringField PROVEIDORIDENTITAT = new StringField(_TABLE_MODEL, "proveidorIdentitat", "proveidoridentitat", 255);
    public static final StringField METODEAUTENTICACIO = new StringField(_TABLE_MODEL, "metodeAutenticacio", "metodeautenticacio", 255);
    public static final IntegerField QAA = new IntegerField(_TABLE_MODEL, "qaa", "qaa", 10);
    public static final TimestampField DATAACCES = new TimestampField(_TABLE_MODEL, "dataAcces", "dataacces", 29);
    public static final LongField PLUGINID = new LongField(_TABLE_MODEL, "pluginID", "pluginid", 10);
    public static final LongField ENTITATID = new LongField(_TABLE_MODEL, "entitatID", "entitatid", 19);
    public static final StringField IDIOMA = new StringField(_TABLE_MODEL, "idioma", "idioma", 50);
    public static final BooleanField RESULTAT = new BooleanField(_TABLE_MODEL, "resultat", "resultat", 1);
    public static final StringField IDSESSIO = new StringField(_TABLE_MODEL, "idsessio", "idsessio", 255);

    public static final Field<?>[] ALL_ACCES_FIELDS = {
        ACCESID,
        TIPUS,
        NOM,
        LLINATGES,
        NIF,
        IP,
        PROVEIDORIDENTITAT,
        METODEAUTENTICACIO,
        QAA,
        DATAACCES,
        PLUGINID,
        ENTITATID,
        IDIOMA,
        RESULTAT,
        IDSESSIO
    };

    public static final Field<?>[] PRIMARYKEY_FIELDS = {
        ACCESID
    };
}
