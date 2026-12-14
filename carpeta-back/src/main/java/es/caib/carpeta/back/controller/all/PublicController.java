package es.caib.carpeta.back.controller.all;

import org.apache.log4j.Logger;
import org.fundaciobit.genapp.common.web.tiles.Tile;
import org.fundaciobit.genapp.common.web.tiles.TileType;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import es.caib.carpeta.back.utils.Tab;
import es.caib.carpeta.commons.utils.Configuracio;
import es.caib.carpeta.commons.utils.Version;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * 
 * @autor anadal
 * 
 */
@Controller
@Tile(name = "acessibilitat", extendsTile = Tab.MENU_PUBLIC_AND_COMMON, type = TileType.ANOTHER,
        contentJsp = "/WEB-INF/jsp/all/acessibilitat.jsp")
public class PublicController {

    protected final Logger log = Logger.getLogger(getClass());
    
    @Autowired
    Version versio;

    @RequestMapping(value = "/public/versio")
    public void versio(HttpServletResponse response) throws Exception {
        response.getWriter().write(versio.getVersion() + "|" + versio.getBuildTime());
        response.getWriter().flush();
        response.getWriter().close();

    }

    @RequestMapping(value = "/public/accessibilitat")
    public ModelAndView accessibilitat(HttpSession session, HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        ModelAndView mav = new ModelAndView("acessibilitat");
        mav.addObject("backurl", Configuracio.getAppUrl());
        return mav;
    }

}
