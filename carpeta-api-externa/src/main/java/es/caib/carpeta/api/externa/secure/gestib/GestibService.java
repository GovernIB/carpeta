package es.caib.carpeta.api.externa.secure.gestib;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

import javax.annotation.security.RunAs;
import javax.ws.rs.Consumes;
import javax.ws.rs.GET;
import javax.ws.rs.Path;
import javax.ws.rs.Produces;
import javax.ws.rs.QueryParam;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;

import org.apache.log4j.Logger;

import es.caib.carpeta.commons.utils.Constants;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.ArraySchema;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.security.SecurityScheme;
import io.swagger.v3.oas.annotations.enums.SecuritySchemeType;
import io.swagger.v3.oas.annotations.OpenAPIDefinition;
import io.swagger.v3.oas.annotations.info.Contact;
import io.swagger.v3.oas.annotations.info.Info;
import io.swagger.v3.oas.annotations.info.License;
import io.swagger.v3.oas.annotations.tags.Tag;

@RunAs(Constants.CAR_SUPER)
@SecurityScheme(type = SecuritySchemeType.HTTP, name = "BasicAuth", scheme = "basic")
@Path("/secure/gestib")
@OpenAPIDefinition(
        info = @Info(
                title = "API REST de consulta de tràmits de GestIB",
                description = "Contracte de consulta de tràmits de GestIB. Aquesta implementació de Carpeta retorna les mateixes dades fictícies per a qualsevol NIF, únicament per a proves.",
                version = "1.0.0",
                license = @License(
                        name = "European Union Public Licence (EUPL v1.2)",
                        url = "https://joinup.ec.europa.eu/sites/default/files/custom-page/attachment/eupl_v1.2_es.pdf"),
                contact = @Contact(
                        name = "Departament de Govern Digital a la Fundació Bit",
                        email = "governdigital.carpeta@fundaciobit.org",
                        url = "https://governdigital.fundaciobit.org")),
        tags = @Tag(name = "GestIB", description = "Consulta de tràmits de GestIB"))
public class GestibService {

    private static final Logger LOG = Logger.getLogger(GestibService.class);
    private static final String MOCK_URL = "https://gestib.example.invalid/tramits/";

    @Operation(
            tags = { "GestIB" },
            operationId = "consultarTramits",
            summary = "Consulta els tràmits d'una persona a GestIB.")
    @ApiResponses(value = {
            @ApiResponse(
                    responseCode = "200",
                    description = "Tràmits trobats.",
                    content = @Content(array = @ArraySchema(schema = @Schema(implementation = TramitGestib.class)))),
            @ApiResponse(responseCode = "400", description = "Paràmetres incorrectes."),
            @ApiResponse(responseCode = "401", description = "No autenticat."),
            @ApiResponse(responseCode = "403", description = "No autoritzat."),
            @ApiResponse(responseCode = "500", description = "Error intern de servidor.")
    })
    @SecurityRequirement(name = "BasicAuth")
    @GET
    @Path("/tramits")
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    public Response consultarTramits(
            @Parameter(description = "DNI/NIF de la persona titular dels tràmits.", required = true, example = "99999999X")
            @QueryParam("nif") String nif,
            @Parameter(description = "Data inicial inclusiva, en format ISO 8601 (yyyy-MM-dd).", required = false,
                    example = "2026-01-01", schema = @Schema(type = "string", format = "date"))
            @QueryParam("dataInici") String dataInici,
            @Parameter(description = "Data final inclusiva, en format ISO 8601 (yyyy-MM-dd).", required = false,
                    example = "2026-12-31", schema = @Schema(type = "string", format = "date"))
            @QueryParam("dataFi") String dataFi,
            @Parameter(description = "A: tots, N: pendents, S: finalitzats.", example = "A",
                    schema = @Schema(type = "string", allowableValues = { "A", "N", "S" }, defaultValue = "A"))
            @QueryParam("estat") String estat) {

        if (nif == null || nif.trim().isEmpty()) {
            return Response.status(Response.Status.BAD_REQUEST).entity("El paràmetre nif és obligatori.").build();
        }

        LocalDate inici = null;
        LocalDate fi = null;
        try {
            if (dataInici != null && !dataInici.trim().isEmpty()) {
                inici = LocalDate.parse(dataInici);
            }
            if (dataFi != null && !dataFi.trim().isEmpty()) {
                fi = LocalDate.parse(dataFi);
            }
        } catch (DateTimeParseException e) {
            return Response.status(Response.Status.BAD_REQUEST)
                    .entity("Les dates dataInici i dataFi, si s'especifiquen, han de tenir el format yyyy-MM-dd.")
                    .build();
        }

        if (inici != null && fi != null && inici.isAfter(fi)) {
            return Response.status(Response.Status.BAD_REQUEST)
                    .entity("La data dataInici no pot ser posterior a dataFi.").build();
        }

        String filtreEstat = estat == null || estat.isEmpty() ? "A" : estat;
        if (!"A".equals(filtreEstat) && !"N".equals(filtreEstat) && !"S".equals(filtreEstat)) {
            return Response.status(Response.Status.BAD_REQUEST)
                    .entity("El paràmetre estat només pot ser A, N o S.").build();
        }

        List<TramitGestib> resultats = consultarMockTramits(inici, fi, filtreEstat);
        LOG.info("Retornant " + resultats.size() + " tràmits mock de GestIB.");
        return Response.ok(resultats).build();
    }

    List<TramitGestib> consultarMockTramits(LocalDate inici, LocalDate fi, String estat) {
        List<TramitGestib> resultats = new ArrayList<TramitGestib>();
        for (TramitGestib tramit : crearMockTramits()) {
            LocalDate dataTramit = tramit.getDataInici().toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
            if ((inici != null && dataTramit.isBefore(inici)) || (fi != null && dataTramit.isAfter(fi))) {
                continue;
            }
            if ("N".equals(estat) && !Boolean.TRUE.equals(tramit.getPendent())) {
                continue;
            }
            if ("S".equals(estat) && Boolean.TRUE.equals(tramit.getPendent())) {
                continue;
            }
            resultats.add(tramit);
        }
        return resultats;
    }

    private List<TramitGestib> crearMockTramits() {
        Calendar calendar = Calendar.getInstance();
        Date avui = calendar.getTime();

        calendar.add(Calendar.DAY_OF_MONTH, -20);
        Date dataPendent = calendar.getTime();

        calendar.setTime(avui);
        calendar.add(Calendar.DAY_OF_MONTH, -45);
        Date dataFinalitzat = calendar.getTime();

        List<TramitGestib> tramits = new ArrayList<TramitGestib>();
        tramits.add(crearMockTramit("GESTIB-MOCK-PENDENT", "Tràmit de prova GestIB pendent",
                dataPendent, true, MOCK_URL + "pendent"));
        tramits.add(crearMockTramit("GESTIB-MOCK-FINALITZAT", "Tràmit de prova GestIB finalitzat",
                dataFinalitzat, false, MOCK_URL + "finalitzat"));
        return tramits;
    }

    private TramitGestib crearMockTramit(String id, String descripcio, Date data, boolean pendent, String url) {
        TramitGestib tramit = new TramitGestib();
        tramit.setId(id);
        tramit.setDescripcio(descripcio);
        tramit.setDataInici(data);
        tramit.setDataUltimAcces(data);
        tramit.setPendent(pendent);
        tramit.setUrl(url);
        tramit.setNumeroRegistre("");
        return tramit;
    }
}
