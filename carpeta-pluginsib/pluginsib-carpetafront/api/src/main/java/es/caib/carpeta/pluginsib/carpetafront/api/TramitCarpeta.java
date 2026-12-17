package es.caib.carpeta.pluginsib.carpetafront.api;

import java.text.SimpleDateFormat;
import java.util.Date;

public class TramitCarpeta {

    public static final SimpleDateFormat SDF = new SimpleDateFormat("dd/MM/yyyy\u00A0HH:mm");

    private String id;
    private String descripcionTramite;
    private String fechaInicio;
    private Date fechaInicioDate;
    private String fechaUltimoAcceso;
    private String origen;
    private String tipo;
    private boolean pendiente;
    private String url;
    private String numero;
    private boolean mostraModal;

    public TramitCarpeta() {
        this.numero = "";
        this.url = "";
    }

    public TramitCarpeta(String id, String descripcionTramite, Date fechaInicio, Date fechaUltimoAcceso,
            String origen, boolean pendiente, String url, String tipo, String numero) {
        this.id = id;
        this.descripcionTramite = descripcionTramite;
        this.fechaInicioDate = fechaInicio;
        this.fechaInicio = SDF.format(fechaInicio);
        this.fechaUltimoAcceso = SDF.format(fechaUltimoAcceso);
        this.origen = origen;
        this.pendiente = pendiente;
        this.url = url;
        this.tipo = tipo;
        this.numero = numero == null ? "" : numero;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getDescripcionTramite() {
        return descripcionTramite;
    }

    public void setDescripcionTramite(String descripcionTramite) {
        this.descripcionTramite = descripcionTramite;
    }

    public String getFechaInicio() {
        return fechaInicio;
    }

    public void setFechaInicio(String fechaInicio) {
        this.fechaInicio = fechaInicio;
    }

    public Date getFechaInicioDate() {
        return fechaInicioDate;
    }

    public void setFechaInicioDate(Date fechaInicioDate) {
        this.fechaInicioDate = fechaInicioDate;
    }

    public String getFechaUltimoAcceso() {
        return fechaUltimoAcceso;
    }

    public void setFechaUltimoAcceso(String fechaUltimoAcceso) {
        this.fechaUltimoAcceso = fechaUltimoAcceso;
    }

    public String getOrigen() {
        return origen;
    }

    public void setOrigen(String origen) {
        this.origen = origen;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public boolean isPendiente() {
        return pendiente;
    }

    public void setPendiente(boolean pendiente) {
        this.pendiente = pendiente;
    }

    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public String getNumero() {
        return numero;
    }

    public void setNumero(String numero) {
        this.numero = numero == null ? "" : numero;
    }

    public boolean isMostraModal() {
        return mostraModal;
    }

    public Boolean esMostraModal() {
        return mostraModal;
    }

    public void setMostraModal(boolean mostraModal) {
        this.mostraModal = mostraModal;
    }

    public Boolean esRegistrado() {
        return "REGISTRO".equals(tipo) || (numero != null && !numero.isEmpty());
    }

    @Override
    public String toString() {
        return "{'id': " + id + ", 'descripcionTramite': " + descripcionTramite
                + ", 'origen': " + origen + ", 'url': " + url + ", 'numero': " + numero + "}";
    }
}
