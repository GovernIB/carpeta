package es.caib.carpeta.back.controller.admin;

import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.fundaciobit.genapp.common.web.i18n.I18NUtils;
import org.fundaciobit.genapp.common.web.menuoptions.MenuItem;
import org.fundaciobit.genapp.common.web.menuoptions.MenuOption;
import org.fundaciobit.genapp.common.web.menuoptions.MenuOptionManager;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import es.caib.carpeta.back.utils.Tab;

/**
 * 
 * @author anadal
 *
 */
@MenuOption(
        labelCode = "=WebPages list",
        order = 1050,
        group = Tab.MENU_ADMIN,
        baseLink = "/admin/webpages",
        relativeLink = "")
@Controller
@RequestMapping(value = "/admin/")
public class AdminController {

    @RequestMapping(value = "/webpages")
    public ModelAndView webPages(HttpSession session, HttpServletRequest request, HttpServletResponse response)
            throws Exception {

        String[] tabs = { Tab.MENU_PUBLIC_AND_COMMON, Tab.MENU_USER, Tab.MENU_ADMIN };
        List<Map<String, String>> keyValueList = new ArrayList<Map<String, String>>();

        for (String tab : tabs) {
            List<MenuItem> items = MenuOptionManager.getMenuItems(tab);
            for (MenuItem item : items) {
                if (item == null) {
                    continue;
                }

                String label = item.getLabel();
                if (label.startsWith("=")) {
                    label = label.substring(1);
                } else {
                    label = I18NUtils.tradueix(label);
                }

                Map<String, String> keyValueItem = new HashMap<String, String>();
                keyValueItem.put("key", label);
                keyValueItem.put("value", request.getContextPath() + item.getUrl());
                keyValueItem.put("pre", tab);
                keyValueList.add(keyValueItem);
            }
        }

        ModelAndView mav = new ModelAndView("keyvalueAdmin");
        mav.addObject("title", "Llistat d'Opcions de Menú");
        mav.addObject("subtitle", "Per descarregar les URL a les pàgines web en format pla, feis clic "
                + "<a target=\"_blank\" href=\"" + request.getContextPath() + "/admin/webpagesplain\">aquí</a>");
        mav.addObject("keyValueList", keyValueList);
        return mav;
    }

    @RequestMapping(value = "/webpagesplain")
    public void webPagesPlain(HttpSession session, HttpServletRequest request, HttpServletResponse response)
            throws Exception {

        String[] tabs = { Tab.MENU_PUBLIC_AND_COMMON, Tab.MENU_USER, Tab.MENU_ADMIN };
        response.setContentType("text/plain");
        PrintWriter writer = response.getWriter();

        for (String tab : tabs) {
            List<MenuItem> items = MenuOptionManager.getMenuItems(tab);
            for (MenuItem item : items) {
                if (item == null) {
                    continue;
                }

                writer.println(request.getContextPath() + item.getUrl());
            }
        }

        writer.flush();
        writer.close();
    }
}
