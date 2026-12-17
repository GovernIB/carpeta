package es.caib.carpeta.api.externa.client.gestib.v1.model;

import java.util.Date;

public class TramitGestib {

    private String id;
    private String descripcio;
    private Date dataInici;
    private Date dataUltimAcces;
    private Boolean pendent;
    private String url;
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
