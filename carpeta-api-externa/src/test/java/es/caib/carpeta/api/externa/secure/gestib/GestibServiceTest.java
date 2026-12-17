package es.caib.carpeta.api.externa.secure.gestib;

import java.time.LocalDate;
import java.util.List;

import org.junit.Assert;
import org.junit.Test;

public class GestibServiceTest {

    private final GestibService service = new GestibService();

    @Test
    public void consultarMockTramitsRetornaPendentsIFinalitzatsDinsElRang() {
        LocalDate avui = LocalDate.now();
        List<TramitGestib> tramits = service.consultarMockTramits(avui.minusMonths(6), avui.plusDays(1), "A");

        Assert.assertEquals(2, tramits.size());
    }

    @Test
    public void consultarMockTramitsFiltraPerEstat() {
        LocalDate avui = LocalDate.now();
        List<TramitGestib> tramits = service.consultarMockTramits(avui.minusMonths(6), avui.plusDays(1), "N");

        Assert.assertEquals(1, tramits.size());
        Assert.assertTrue(tramits.get(0).getPendent());

        tramits = service.consultarMockTramits(avui.minusMonths(6), avui.plusDays(1), "S");
        Assert.assertEquals(1, tramits.size());
        Assert.assertFalse(tramits.get(0).getPendent());
    }

    @Test
    public void consultarMockTramitsRetornaLlistaBuidaSiElRangNoInclouRegistres() {
        LocalDate avui = LocalDate.now();
        List<TramitGestib> tramits = service.consultarMockTramits(avui.minusYears(2), avui.minusYears(1), "A");

        Assert.assertTrue(tramits.isEmpty());
    }

    @Test
    public void consultarMockTramitsPermetOmetreLesDuesDates() {
        List<TramitGestib> tramits = service.consultarMockTramits(null, null, "A");

        Assert.assertEquals(2, tramits.size());
    }

    @Test
    public void consultarMockTramitsPermetEnviarUnSolLimitDeData() {
        LocalDate dataInici = LocalDate.now().minusDays(30);
        List<TramitGestib> tramits = service.consultarMockTramits(dataInici, null, "A");

        Assert.assertEquals(1, tramits.size());
    }

    @Test
    public void consultarMockTramitsPermetEnviarNomésLaDataFinal() {
        LocalDate dataFi = LocalDate.now().minusDays(30);
        List<TramitGestib> tramits = service.consultarMockTramits(null, dataFi, "A");

        Assert.assertEquals(1, tramits.size());
    }
}
