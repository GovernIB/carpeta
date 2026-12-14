<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="EntitatFields" className="es.caib.carpeta.model.fields.EntitatFields"/>



        <!--  /** Additional Fields */  -->
        <c:forEach var="__entry" items="${__theFilterForm.additionalFields}" >
        <c:if test="${ __entry.key < 0  && ((empty __entry.value.searchBy)? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.searchBy)) && ((empty __entry.value.groupBy )? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.groupBy ))}">
          <td>
             <c:if test="${not empty __entry.value.valueMap }">
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__entry.value.valueMap[entitat.entitatID]}" />
             </c:if>
             <c:if test="${not empty __entry.value.valueField }">
               <c:set var="__tmp" value="${pageScope}" />
               <c:set var="__trosos" value="${fn:split(__entry.value.valueField.fullName,'.')}" />
               <c:forEach var="__tros" items="${__trosos}">
                  <c:set var="__tmp" value="${__tmp[__tros]}" />
               </c:forEach>
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__tmp}" />
             </c:if>
          </td>
          </c:if>
          </c:forEach>


        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.ENTITATID)}">
        <td>
          ${entitat.entitatID}
             <c:if test="${empty entitat.entitatID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.NOMID)}">
        <td>
          <c:set var="tmp">${entitat.nomID}</c:set>
          <c:if test="${not empty tmp}">
          ${entitat.nom.traduccions[lang].valor}
          </c:if>
             <c:if test="${empty entitat.nom}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.DESCRIPCIOID)}">
        <td>
          <c:set var="tmp">${entitat.descripcioID}</c:set>
          <c:if test="${not empty tmp}">
          ${entitat.descripcio.traduccions[lang].valor}
          </c:if>
             <c:if test="${empty entitat.descripcio}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.CODI)}">
        <td>
          ${entitat.codi}
             <c:if test="${empty entitat.codi}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.CODIDIR3)}">
        <td>
          ${entitat.codiDir3}
             <c:if test="${empty entitat.codiDir3}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.ACTIVA)}">
        <td>
            <img height="18" width="18" src="<c:url value="/img/icn_alert_${entitat.activa?'success':'error'}.png"/>" alt="${entitat.activa}" >
             <c:if test="${empty entitat.activa}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.COLORMENU)}">
        <td>
          ${entitat.colorMenu}
             <c:if test="${empty entitat.colorMenu}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.LOGOCAPBACKID)}">
        <td>
            <c:if test="${not empty entitat.logoCapBack}">
              <a target="_blank" href="<c:url value="${car:fileUrl(entitat.logoCapBack)}"/>">${entitat.logoCapBack.nom}</a>
            </c:if>
             <c:if test="${empty entitat.logoCapBack}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.LOGOPEUBACKID)}">
        <td>
            <c:if test="${not empty entitat.logoPeuBack}">
              <a target="_blank" href="<c:url value="${car:fileUrl(entitat.logoPeuBack)}"/>">${entitat.logoPeuBack.nom}</a>
            </c:if>
             <c:if test="${empty entitat.logoPeuBack}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.LOGOLATERALFRONTID)}">
        <td>
            <c:if test="${not empty entitat.logoLateralFront}">
              <a target="_blank" href="<c:url value="${car:fileUrl(entitat.logoLateralFront)}"/>">${entitat.logoLateralFront.nom}</a>
            </c:if>
             <c:if test="${empty entitat.logoLateralFront}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.VERSIO)}">
        <td>
          ${entitat.versio}
             <c:if test="${empty entitat.versio}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.ICONID)}">
        <td>
            <c:if test="${not empty entitat.icon}">
              <a target="_blank" href="<c:url value="${car:fileUrl(entitat.icon)}"/>">${entitat.icon.nom}</a>
            </c:if>
             <c:if test="${empty entitat.icon}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.WEBENTITAT)}">
        <td>
                       <c:if test="${ not empty entitat.webEntitat}">
               <a href="${entitat.webEntitat}" target="_blank">${entitat.webEntitat}</a>
             </c:if>

             <c:if test="${empty entitat.webEntitat}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.ENTITATDESCFRONT)}">
        <td>
          ${entitat.entitatDescFront}
             <c:if test="${empty entitat.entitatDescFront}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.SUPORTWEB)}">
        <td>
                       <c:if test="${ not empty entitat.suportWeb}">
               <a href="${entitat.suportWeb}" target="_blank">${entitat.suportWeb}</a>
             </c:if>

             <c:if test="${empty entitat.suportWeb}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.SUPORTTELEFON)}">
        <td>
          ${entitat.suportTelefon}
             <c:if test="${empty entitat.suportTelefon}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.SUPORTEMAIL)}">
        <td>
          ${entitat.suportEmail}
             <c:if test="${empty entitat.suportEmail}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.SUPORTFAQ)}">
        <td>
          ${entitat.suportFAQ}
             <c:if test="${empty entitat.suportFAQ}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.SUPORTQSSI)}">
        <td>
          ${entitat.suportqssi}
             <c:if test="${empty entitat.suportqssi}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.SUPORTAUTENTICACIO)}">
        <td>
          ${entitat.suportautenticacio}
             <c:if test="${empty entitat.suportautenticacio}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.PLUGINLOGINID)}">
        <td>
          <c:set var="tmp">${entitat.pluginLoginID}</c:set>
          <c:if test="${not empty tmp}">
          ${__theFilterForm.mapOfPluginForPluginLoginID[tmp]}
          </c:if>
             <c:if test="${empty entitat.pluginLoginID}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.LOGINTEXTID)}">
        <td>
          <c:set var="tmp">${entitat.loginTextID}</c:set>
          <c:if test="${not empty tmp}">
          ${entitat.loginText.traduccions[lang].valor}
          </c:if>
             <c:if test="${empty entitat.loginText}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.FITXERCSSID)}">
        <td>
            <c:if test="${not empty entitat.fitxerCss}">
              <a target="_blank" href="<c:url value="${car:fileUrl(entitat.fitxerCss)}"/>">${entitat.fitxerCss.nom}</a>
            </c:if>
             <c:if test="${empty entitat.fitxerCss}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.CONTEXT)}">
        <td>
          ${entitat.context}
             <c:if test="${empty entitat.context}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.COMMIT)}">
        <td>
          ${entitat.commit}
             <c:if test="${empty entitat.commit}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.SHOWLASTLOGIN)}">
        <td>
            <img height="18" width="18" src="<c:url value="/img/icn_alert_${entitat.ShowLastLogin?'success':'error'}.png"/>" alt="${entitat.ShowLastLogin}" >
             <c:if test="${empty entitat.ShowLastLogin}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.AVISLEGALCA)}">
        <td>
          ${entitat.avisLegalCa}
             <c:if test="${empty entitat.avisLegalCa}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.AVISLEGALES)}">
        <td>
          ${entitat.avisLegalEs}
             <c:if test="${empty entitat.avisLegalEs}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.ACCESSIBILITATCA)}">
        <td>
          ${entitat.accessibilitatCa}
             <c:if test="${empty entitat.accessibilitatCa}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.ACCESSIBILITATES)}">
        <td>
          ${entitat.accessibilitatEs}
             <c:if test="${empty entitat.accessibilitatEs}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.TEXTINFOTOPES)}">
        <td>
          ${entitat.textInfoTopEs}
             <c:if test="${empty entitat.textInfoTopEs}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.TEXTINFOTOPCA)}">
        <td>
          ${entitat.TextInfoTopCa}
             <c:if test="${empty entitat.TextInfoTopCa}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.TEXTINFOBOTES)}">
        <td>
          ${entitat.TextInfoBotEs}
             <c:if test="${empty entitat.TextInfoBotEs}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>
        <c:if test="${!gen:contains(__theFilterForm.hiddenFields,EntitatFields.TEXTINFOBOTCA)}">
        <td>
          ${entitat.TextInfoBotCa}
             <c:if test="${empty entitat.TextInfoBotCa}">
             <span aria-hidden="true">&nbsp;</span><span class="sr-only">Sense valor</span>
             </c:if>
          </td>
        </c:if>


        <!--  /** Additional Fields */  -->
        <c:forEach var="__entry" items="${__theFilterForm.additionalFields}" >
        <c:if test="${ __entry.key >= 0  && ((empty __entry.value.searchBy)? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.searchBy)) && ((empty __entry.value.groupBy )? true : !gen:contains(__theFilterForm.hiddenFields, __entry.value.groupBy ))}">
          <td>
             <c:if test="${not empty __entry.value.valueMap }">
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__entry.value.valueMap[entitat.entitatID]}" />
             </c:if>
             <c:if test="${not empty __entry.value.valueField }">
               <c:set var="__tmp" value="${pageScope}" />
               <c:set var="__trosos" value="${fn:split(__entry.value.valueField.fullName,'.')}" />
               <c:forEach var="__tros" items="${__trosos}">
                  <c:set var="__tmp" value="${__tmp[__tros]}" />
               </c:forEach>
               <c:out escapeXml="${__entry.value.escapeXml}" value="${__tmp}" />
             </c:if>
          </td>
          </c:if>
          </c:forEach>


