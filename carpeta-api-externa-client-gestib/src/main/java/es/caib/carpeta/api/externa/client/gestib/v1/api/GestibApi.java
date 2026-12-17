package es.caib.carpeta.api.externa.client.gestib.v1.api;

import java.util.List;

import javax.ws.rs.WebApplicationException;
import javax.ws.rs.client.Client;
import javax.ws.rs.client.WebTarget;
import javax.ws.rs.core.GenericType;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;

import es.caib.carpeta.api.externa.client.gestib.v1.model.TramitGestib;

public class GestibApi {

    private static final String TRAMITS_PATH = "secure/gestib/tramits";

    private final Client client;
    private final String basePath;

    public GestibApi(Client client, String basePath) {
        if (client == null) {
            throw new IllegalArgumentException("El client REST és obligatori.");
        }
        if (basePath == null || basePath.trim().isEmpty()) {
            throw new IllegalArgumentException("La URL base de GestIB és obligatòria.");
        }
        this.client = client;
        this.basePath = basePath;
    }

    public List<TramitGestib> consultarTramits(String nif, String dataInici, String dataFi, String estat) {
        WebTarget target = client.target(basePath).path(TRAMITS_PATH)
                .queryParam("nif", nif)
                .queryParam("dataInici", dataInici)
                .queryParam("dataFi", dataFi);
        if (estat != null) {
            target = target.queryParam("estat", estat);
        }

        Response response = target.request(MediaType.APPLICATION_JSON).get();
        try {
            if (response.getStatusInfo().getFamily() != Response.Status.Family.SUCCESSFUL) {
                String message = response.hasEntity() ? response.readEntity(String.class)
                        : response.getStatusInfo().toString();
                throw new WebApplicationException(
                        Response.status(response.getStatus()).entity(message).build());
            }
            return response.readEntity(new GenericType<List<TramitGestib>>() { });
        } finally {
            response.close();
        }
    }
}
