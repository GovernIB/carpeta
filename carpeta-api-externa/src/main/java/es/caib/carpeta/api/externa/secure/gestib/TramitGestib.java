package es.caib.carpeta.api.externa.secure.gestib;

import java.util.Date;

import io.swagger.v3.oas.annotations.media.Schema;

@Schema(description = "Tràmit consultat a GestIB.")
public class TramitGestib {

    @Schema(description = "Identificador únic del tràmit.", example = "GESTIB-2026-001", required = true)
    private String id;

    @Schema(description = "Descripció del tràmit.", example = "Sol·licitud de prova GestIB", required = true)
    private String descripcio;

    @Schema(description = "Data d'inici del tràmit.", type = "string", format = "date-time", required = true)
    private Date dataInici;

    @Schema(description = "Data de darrer accés al tràmit.", type = "string", format = "date-time", required = true)
    private Date dataUltimAcces;

    @Schema(description = "Indica si el tràmit encara està pendent.", example = "true", required = true)
    private Boolean pendent;

    @Schema(description = "Adreça per accedir al tràmit.")
    private String url;

    @Schema(description = "Número de registre, si el tràmit ja s'ha registrat.")
    private String numeroRegistre;

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getDescripcio() {
        return descripcio;
    }

    public void setDescripcio(String descripcio) {
        this.descripcio = descripcio;
    }

    public Date getDataInici() {
        return dataInici;
    }

    public void setDataInici(Date dataInici) {
        this.dataInici = dataInici;
    }

    public Date getDataUltimAcces() {
        return dataUltimAcces;
    }

    public void setDataUltimAcces(Date dataUltimAcces) {
        this.dataUltimAcces = dataUltimAcces;
    }

    public Boolean getPendent() {
        return pendent;
    }

    public void setPendent(Boolean pendent) {
        this.pendent = pendent;
    }

    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public String getNumeroRegistre() {
        return numeroRegistre;
    }

    public void setNumeroRegistre(String numeroRegistre) {
        this.numeroRegistre = numeroRegistre;
    }
}
