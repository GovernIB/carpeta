<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="EntitatFields" className="es.caib.carpeta.model.fields.EntitatFields"/>

  <%-- HIDDEN PARAMS: FILTER BY --%> 
  <form:hidden path="visibleFilterBy"/>

  <%-- FILTRAR PER - INICI --%>
  
  <c:set var="displayFilterDiv" value="${__theFilterForm.visibleFilterBy?'':'display:none;'}" />  
  
  <div id="FilterDiv" class="wellgroupfilter formbox" style="${displayFilterDiv} margin-bottom:3px; margin-left: 1px; padding:3px;">

      <div class="page-header">
        <fmt:message key="genapp.form.filterby"/>
        
        <div class="float-right">

           <a class="float-right" style="margin-left:10px" href="#" title="<fmt:message key="genapp.form.hidefilter"/>" onclick="document.getElementById('FilterDiv').style.display='none'; document.getElementById('FilterButton').style.display='inline'; return false;"> <i aria-hidden="true" class="far fa-window-close"></i><span class="sr-only"><fmt:message key="genapp.form.hidefilter"/></span></a>
           <input style="margin-left: 3px" class="btn btn-sm btn-warning float-right" type="button" onclick="clear_form_elements(this.form)" value="<fmt:message key="genapp.form.clean"/>"/>
           <input style="margin-left: 3px" class="btn btn-sm btn-warning float-right" type="reset" value="<fmt:message key="genapp.form.reset"/>"/>
           <input style="margin-left: 3px" class="btn btn-sm btn-primary float-right" type="submit" value="<fmt:message key="genapp.form.search"/>"/>

        </div>
      </div>
      <div class="form-inline">
      
      <c:forEach var="__entry" items="${__theFilterForm.additionalFields}">
      <c:if test="${ __entry.key < 0 && not empty __entry.value.searchBy }">
      <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
        <c:choose>
          <c:when test="${gen:isFieldSearchInRange(__entry.value.searchBy)}">
          <label id="${__entry.value.searchBy.fullName}_label" style="display: inline;">
          </c:when>
          <c:otherwise>
          <label for="${__entry.value.searchBy.fullName}" style="display: inline;">
          </c:otherwise>
       </c:choose>
        <span class="add-on"><fmt:message key="${__entry.value.codeName}" />:</span>
        </label>
        <fmt:message key="genapp.form.searchby" var="cercaperAF" >
          <fmt:param>
            <fmt:message key="${__entry.value.codeName}" />
          </fmt:param>
        </fmt:message>
        <c:choose>
          <c:when test="${gen:isFieldSearchInRange(__entry.value.searchBy)}">
            <span class="add-on"><fmt:message key="genapp.from" /></span>
            <input aria-labelledby="${__entry.value.searchBy.fullName}_label" id="${__entry.value.searchBy.fullName}" name="${__entry.value.searchBy.fullName}" class="input-small input-medium" type="text" value="${__entry.value.searchByValue}"/>
            <span class="add-on"><fmt:message key="genapp.to" /></span>
            <input aria-labelledby="${__entry.value.searchBy.fullName}_label" id="${__entry.value.searchBy.fullName}Fins" name="${__entry.value.searchBy.fullName}Fins" class="input-small input-medium search-query" type="text" value="${__entry.value.searchByValueFins}"/>
          </c:when>
          <c:otherwise>
            <input id="${__entry.value.searchBy.fullName}" name="${__entry.value.searchBy.fullName}" class="search-query input-medium" placeholder="${cercaperAF}" type="text" value="${__entry.value.searchByValue}"/>
          </c:otherwise>
        </c:choose>
      </div>
      </c:if>
      </c:forEach>


        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.ENTITATID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="entitat_entitatID" style="display: inline;">
              <span class="add-on"><fmt:message key="entitat.entitatID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="entitatIDDesde"  aria-labelledby="entitat_entitatID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="entitatIDFins"  aria-labelledby="entitat_entitatID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.NOMID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="entitat_nomID" style="display: inline;">
              <span class="add-on"><fmt:message key="entitat.nomID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="nomIDDesde"  aria-labelledby="entitat_nomID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="nomIDFins"  aria-labelledby="entitat_nomID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.DESCRIPCIOID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="entitat_descripcioID" style="display: inline;">
              <span class="add-on"><fmt:message key="entitat.descripcioID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="descripcioIDDesde"  aria-labelledby="entitat_descripcioID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="descripcioIDFins"  aria-labelledby="entitat_descripcioID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.CODI)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="codi" style="display: inline;">
              <fmt:message key="entitat.codi" var="codi" />
              <fmt:message key="genapp.form.searchby" var="cercapercodi" >                
                 <fmt:param value="${codi}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${codi}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercodi}" path="codi" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.CODIDIR3)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="codiDir3" style="display: inline;">
              <fmt:message key="entitat.codiDir3" var="codiDir3" />
              <fmt:message key="genapp.form.searchby" var="cercapercodiDir3" >                
                 <fmt:param value="${codiDir3}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${codiDir3}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercodiDir3}" path="codiDir3" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.ACTIVA)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="entitat_activa" style="display: inline;">
              <span class="add-on"><fmt:message key="entitat.activa" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="activaDesde"  aria-labelledby="entitat_activa" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="activaFins"  aria-labelledby="entitat_activa" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.COLORMENU)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="colorMenu" style="display: inline;">
              <fmt:message key="entitat.colorMenu" var="colorMenu" />
              <fmt:message key="genapp.form.searchby" var="cercapercolorMenu" >                
                 <fmt:param value="${colorMenu}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${colorMenu}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercolorMenu}" path="colorMenu" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.VERSIO)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="versio" style="display: inline;">
              <fmt:message key="entitat.versio" var="versio" />
              <fmt:message key="genapp.form.searchby" var="cercaperversio" >                
                 <fmt:param value="${versio}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${versio}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperversio}" path="versio" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.WEBENTITAT)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="webEntitat" style="display: inline;">
              <fmt:message key="entitat.webEntitat" var="webEntitat" />
              <fmt:message key="genapp.form.searchby" var="cercaperwebEntitat" >                
                 <fmt:param value="${webEntitat}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${webEntitat}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperwebEntitat}" path="webEntitat" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.ENTITATDESCFRONT)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="entitatDescFront" style="display: inline;">
              <fmt:message key="entitat.entitatDescFront" var="entitatDescFront" />
              <fmt:message key="genapp.form.searchby" var="cercaperentitatDescFront" >                
                 <fmt:param value="${entitatDescFront}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${entitatDescFront}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperentitatDescFront}" path="entitatDescFront" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.SUPORTWEB)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="suportWeb" style="display: inline;">
              <fmt:message key="entitat.suportWeb" var="suportWeb" />
              <fmt:message key="genapp.form.searchby" var="cercapersuportWeb" >                
                 <fmt:param value="${suportWeb}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${suportWeb}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapersuportWeb}" path="suportWeb" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.SUPORTTELEFON)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="suportTelefon" style="display: inline;">
              <fmt:message key="entitat.suportTelefon" var="suportTelefon" />
              <fmt:message key="genapp.form.searchby" var="cercapersuportTelefon" >                
                 <fmt:param value="${suportTelefon}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${suportTelefon}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapersuportTelefon}" path="suportTelefon" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.SUPORTEMAIL)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="suportEmail" style="display: inline;">
              <fmt:message key="entitat.suportEmail" var="suportEmail" />
              <fmt:message key="genapp.form.searchby" var="cercapersuportEmail" >                
                 <fmt:param value="${suportEmail}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${suportEmail}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapersuportEmail}" path="suportEmail" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.SUPORTFAQ)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="suportFAQ" style="display: inline;">
              <fmt:message key="entitat.suportFAQ" var="suportFAQ" />
              <fmt:message key="genapp.form.searchby" var="cercapersuportFAQ" >                
                 <fmt:param value="${suportFAQ}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${suportFAQ}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapersuportFAQ}" path="suportFAQ" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.SUPORTQSSI)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="suportqssi" style="display: inline;">
              <fmt:message key="entitat.suportqssi" var="suportqssi" />
              <fmt:message key="genapp.form.searchby" var="cercapersuportqssi" >                
                 <fmt:param value="${suportqssi}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${suportqssi}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapersuportqssi}" path="suportqssi" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.SUPORTAUTENTICACIO)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="suportautenticacio" style="display: inline;">
              <fmt:message key="entitat.suportautenticacio" var="suportautenticacio" />
              <fmt:message key="genapp.form.searchby" var="cercapersuportautenticacio" >                
                 <fmt:param value="${suportautenticacio}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${suportautenticacio}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapersuportautenticacio}" path="suportautenticacio" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.PLUGINLOGINID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="entitat_pluginLoginID" style="display: inline;">
              <span class="add-on"><fmt:message key="entitat.pluginLoginID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="pluginLoginIDDesde"  aria-labelledby="entitat_pluginLoginID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="pluginLoginIDFins"  aria-labelledby="entitat_pluginLoginID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.LOGINTEXTID)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="entitat_loginTextID" style="display: inline;">
              <span class="add-on"><fmt:message key="entitat.loginTextID" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="loginTextIDDesde"  aria-labelledby="entitat_loginTextID" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="loginTextIDFins"  aria-labelledby="entitat_loginTextID" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.CONTEXT)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="context" style="display: inline;">
              <fmt:message key="entitat.context" var="context" />
              <fmt:message key="genapp.form.searchby" var="cercapercontext" >                
                 <fmt:param value="${context}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${context}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercontext}" path="context" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.COMMIT)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="commit" style="display: inline;">
              <fmt:message key="entitat.commit" var="commit" />
              <fmt:message key="genapp.form.searchby" var="cercapercommit" >                
                 <fmt:param value="${commit}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${commit}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapercommit}" path="commit" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.SHOWLASTLOGIN)}">
            <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
            <%-- FILTRE NUMERO DESDE-FINS --%>
              <label id="entitat_ShowLastLogin" style="display: inline;">
              <span class="add-on"><fmt:message key="entitat.ShowLastLogin" />:</span>
              </label>

              <span class="add-on">&nbsp;<fmt:message key="genapp.from" /></span>
              
              <form:input cssClass="input-append input-small" path="ShowLastLoginDesde"  aria-labelledby="entitat_ShowLastLogin" />


              <span class="add-on">&nbsp;<fmt:message key="genapp.to" />&nbsp;</span>

              <form:input cssClass="input-append input-small search-query" path="ShowLastLoginFins"  aria-labelledby="entitat_ShowLastLogin" />

            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.AVISLEGALCA)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="avisLegalCa" style="display: inline;">
              <fmt:message key="entitat.avisLegalCa" var="avisLegalCa" />
              <fmt:message key="genapp.form.searchby" var="cercaperavisLegalCa" >                
                 <fmt:param value="${avisLegalCa}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${avisLegalCa}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperavisLegalCa}" path="avisLegalCa" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.AVISLEGALES)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="avisLegalEs" style="display: inline;">
              <fmt:message key="entitat.avisLegalEs" var="avisLegalEs" />
              <fmt:message key="genapp.form.searchby" var="cercaperavisLegalEs" >                
                 <fmt:param value="${avisLegalEs}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${avisLegalEs}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperavisLegalEs}" path="avisLegalEs" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.ACCESSIBILITATCA)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="accessibilitatCa" style="display: inline;">
              <fmt:message key="entitat.accessibilitatCa" var="accessibilitatCa" />
              <fmt:message key="genapp.form.searchby" var="cercaperaccessibilitatCa" >                
                 <fmt:param value="${accessibilitatCa}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${accessibilitatCa}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperaccessibilitatCa}" path="accessibilitatCa" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.ACCESSIBILITATES)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="accessibilitatEs" style="display: inline;">
              <fmt:message key="entitat.accessibilitatEs" var="accessibilitatEs" />
              <fmt:message key="genapp.form.searchby" var="cercaperaccessibilitatEs" >                
                 <fmt:param value="${accessibilitatEs}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${accessibilitatEs}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperaccessibilitatEs}" path="accessibilitatEs" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.TEXTINFOTOPES)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="textInfoTopEs" style="display: inline;">
              <fmt:message key="entitat.textInfoTopEs" var="textInfoTopEs" />
              <fmt:message key="genapp.form.searchby" var="cercapertextInfoTopEs" >                
                 <fmt:param value="${textInfoTopEs}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${textInfoTopEs}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercapertextInfoTopEs}" path="textInfoTopEs" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.TEXTINFOTOPCA)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="TextInfoTopCa" style="display: inline;">
              <fmt:message key="entitat.TextInfoTopCa" var="TextInfoTopCa" />
              <fmt:message key="genapp.form.searchby" var="cercaperTextInfoTopCa" >                
                 <fmt:param value="${TextInfoTopCa}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${TextInfoTopCa}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperTextInfoTopCa}" path="TextInfoTopCa" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.TEXTINFOBOTES)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="TextInfoBotEs" style="display: inline;">
              <fmt:message key="entitat.TextInfoBotEs" var="TextInfoBotEs" />
              <fmt:message key="genapp.form.searchby" var="cercaperTextInfoBotEs" >                
                 <fmt:param value="${TextInfoBotEs}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${TextInfoBotEs}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperTextInfoBotEs}" path="TextInfoBotEs" />
            </div>


        </c:if>
        <c:if test="${gen:contains(__theFilterForm.filterByFields ,EntitatFields.TEXTINFOBOTCA)}">
            <%-- FILTRE STRING --%>
            <div class="input-prepend" style="padding-right: 24px;padding-bottom: 4px;">
              <label for="TextInfoBotCa" style="display: inline;">
              <fmt:message key="entitat.TextInfoBotCa" var="TextInfoBotCa" />
              <fmt:message key="genapp.form.searchby" var="cercaperTextInfoBotCa" >                
                 <fmt:param value="${TextInfoBotCa}"/>
              </fmt:message>
              <span class="add-on"><c:out value="${TextInfoBotCa}" />:</span>
              </label>
              <form:input cssClass="search-query input-medium" placeholder="${cercaperTextInfoBotCa}" path="TextInfoBotCa" />
            </div>


        </c:if>

      <c:forEach var="__entry" items="${__theFilterForm.additionalFields}">
      <c:if test="${ __entry.key >= 0 && not empty __entry.value.searchBy }">
      <div class="input-group" style="padding-right: 24px;padding-bottom: 4px;">
        <c:choose>
          <c:when test="${gen:isFieldSearchInRange(__entry.value.searchBy)}">
          <label id="${__entry.value.searchBy.fullName}_label" style="display: inline;">
          </c:when>
          <c:otherwise>
          <label for="${__entry.value.searchBy.fullName}" style="display: inline;">
          </c:otherwise>
       </c:choose>
        <span class="add-on"><fmt:message key="${__entry.value.codeName}" />:</span>
        </label>
        <fmt:message key="genapp.form.searchby" var="cercaperAF" >
          <fmt:param>
            <fmt:message key="${__entry.value.codeName}" />
          </fmt:param>
        </fmt:message>
        <c:choose>
          <c:when test="${gen:isFieldSearchInRange(__entry.value.searchBy)}">
            <span class="add-on"><fmt:message key="genapp.from" /></span>
            <input aria-labelledby="${__entry.value.searchBy.fullName}_label" id="${__entry.value.searchBy.fullName}" name="${__entry.value.searchBy.fullName}" class="input-small input-medium" type="text" value="${__entry.value.searchByValue}"/>
            <span class="add-on"><fmt:message key="genapp.to" /></span>
            <input aria-labelledby="${__entry.value.searchBy.fullName}_label" id="${__entry.value.searchBy.fullName}Fins" name="${__entry.value.searchBy.fullName}Fins" class="input-small input-medium search-query" type="text" value="${__entry.value.searchByValueFins}"/>
          </c:when>
          <c:otherwise>
            <input id="${__entry.value.searchBy.fullName}" name="${__entry.value.searchBy.fullName}" class="search-query input-medium" placeholder="${cercaperAF}" type="text" value="${__entry.value.searchByValue}"/>
          </c:otherwise>
        </c:choose>
      </div>
      </c:if>
      </c:forEach>
      </div>
    </div>



    <%-- FILTRAR PER - FINAL --%>
  
