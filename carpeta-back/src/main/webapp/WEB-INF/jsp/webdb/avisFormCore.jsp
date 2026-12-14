<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="AvisFields" className="es.caib.carpeta.model.fields.AvisFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,AvisFields.DESCRIPCIOID)}">
        <tr id="avis_descripcioID_rowid">
          <td id="avis_descripcioID_columnlabelid">
            <label id="avis_descripcioID_labelid">
              <fmt:message key="${(empty __theForm.labels[AvisFields.DESCRIPCIOID])?'avis.descripcioID':__theForm.labels[AvisFields.DESCRIPCIOID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[AvisFields.DESCRIPCIOID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[AvisFields.DESCRIPCIOID]}" ></i>
              </c:if>
            </td>
          <td id="avis_descripcioID_columnvalueid">
       <form:errors path="avis.descripcio" cssClass="errorField alert alert-danger" />
       <div class="row-fluid col-md-9-optional">
         <ul class="nav nav-tabs" style="margin: 0 15px -1px;">
             <c:forEach items="${__theForm.idiomesTraduccio}" var="idioma" varStatus="counter">
            <li class="nav-item ">
                 <a class="nav-link ${(counter.index == 0)? 'active':''}" href="#tab_${counter.index}_descripcio_${idioma.idiomaID}" lang="${idioma.idiomaID}" data-toggle="tab">${idioma.nom}</a>
            </li>
          </c:forEach>
           
         </ul>
         <div class="tab-content well well-white" style="padding:8px;margin:0px;">
           <c:forEach items="${__theForm.idiomesTraduccio}" var="idioma" varStatus="counter">
           <div class="tab-pane ${(counter.index == 0)? 'active':'' }" id="tab_${counter.index}_descripcio_${idioma.idiomaID}">
               <form:errors path="avis.descripcio.traduccions['${idioma.idiomaID}'].valor" cssClass="errorField alert alert-danger"/>
               <form:input required="required"  aria-required="true"  aria-labelledby="avis_descripcioID_labelid" path="avis.descripcio.traduccions['${idioma.idiomaID}'].valor" cssClass="form-control  ${gen:contains(__theForm.readOnlyFields ,AvisFields.DESCRIPCIOID)? ' uneditable-input' : ''}" readonly="${gen:contains(__theForm.readOnlyFields ,AvisFields.DESCRIPCIOID)}" maxlength="4000" />
           </div>
           </c:forEach>
         </div>
       </div>

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,AvisFields.ENTITATID)}">
        <tr id="avis_entitatID_rowid">
          <td id="avis_entitatID_columnlabelid">
            <label for="avis.entitatID">
              <fmt:message key="${(empty __theForm.labels[AvisFields.ENTITATID])?'avis.entitatID':__theForm.labels[AvisFields.ENTITATID]}" />
             </label>
              <c:if test="${not empty __theForm.help[AvisFields.ENTITATID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[AvisFields.ENTITATID]}" ></i>
              </c:if>
            </td>
          <td id="avis_entitatID_columnvalueid">
          <form:errors path="avis.entitatID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,AvisFields.ENTITATID)}" >
          <form:hidden path="avis.entitatID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.avis.entitatID,__theForm.listOfEntitatForEntitatID)}" aria-label="avis.entitatID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,AvisFields.ENTITATID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="avis.entitatID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeEntitatID == 'function') {  onChangeEntitatID(this); };">


            <c:forEach items="${__theForm.listOfEntitatForEntitatID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.avis.entitatID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.avis.entitatID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          <script>
              $(document).ready(function() {
                  $('#avis\\.entitatID').select2();
              });
          </script>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,AvisFields.DATAINICI)}">
        <tr id="avis_dataInici_rowid">
          <td id="avis_dataInici_columnlabelid">
            <label for="avis.dataInici">
              <fmt:message key="${(empty __theForm.labels[AvisFields.DATAINICI])?'avis.dataInici':__theForm.labels[AvisFields.DATAINICI]}" />
             </label>
              <c:if test="${not empty __theForm.help[AvisFields.DATAINICI]}">
              <i class="fas fa-info-circle" title="${__theForm.help[AvisFields.DATAINICI]}" ></i>
              </c:if>
            </td>
          <td id="avis_dataInici_columnvalueid">
    <form:errors path="avis.dataInici" cssClass="errorField alert alert-danger" />
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="avis_dataIniciDiv" data-target-input="nearest">
                      <form:input readonly="${gen:contains(__theForm.readOnlyFields ,AvisFields.DATAINICI)? 'true' : 'false'}" cssClass="form-control datetimepicker-input"  data-target="#avis_dataIniciDiv" path="avis.dataInici"   />
                    <c:if test="${!gen:contains(__theForm.readOnlyFields ,AvisFields.DATAINICI)}" >
                    <div class="input-group-append"  data-target="#avis_dataIniciDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#avis_dataIniciDiv').datetimepicker({
                    format: '${gen:getJSDateTimePattern()}',
                    locale: '${lang}',
                    icons: {
                       time: 'far fa-clock'
                    }
                });
            });
        </script>
                    </c:if>
                </div>
            </div>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,AvisFields.DATAFI)}">
        <tr id="avis_dataFi_rowid">
          <td id="avis_dataFi_columnlabelid">
            <label for="avis.dataFi">
              <fmt:message key="${(empty __theForm.labels[AvisFields.DATAFI])?'avis.dataFi':__theForm.labels[AvisFields.DATAFI]}" />
             </label>
              <c:if test="${not empty __theForm.help[AvisFields.DATAFI]}">
              <i class="fas fa-info-circle" title="${__theForm.help[AvisFields.DATAFI]}" ></i>
              </c:if>
            </td>
          <td id="avis_dataFi_columnvalueid">
    <form:errors path="avis.dataFi" cssClass="errorField alert alert-danger" />
            <div class="form-group"  style="margin-bottom: 0px;" >
                <div class="input-group date" id="avis_dataFiDiv" data-target-input="nearest">
                      <form:input readonly="${gen:contains(__theForm.readOnlyFields ,AvisFields.DATAFI)? 'true' : 'false'}" cssClass="form-control datetimepicker-input"  data-target="#avis_dataFiDiv" path="avis.dataFi"   />
                    <c:if test="${!gen:contains(__theForm.readOnlyFields ,AvisFields.DATAFI)}" >
                    <div class="input-group-append"  data-target="#avis_dataFiDiv"  data-toggle="datetimepicker">
                        <div class="input-group-text"><i class="fa fa-calendar"></i></div>
                    </div>
        <script>
            $(function () {
                $('#avis_dataFiDiv').datetimepicker({
                    format: '${gen:getJSDateTimePattern()}',
                    locale: '${lang}',
                    icons: {
                       time: 'far fa-clock'
                    }
                });
            });
        </script>
                    </c:if>
                </div>
            </div>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,AvisFields.TIPUS)}">
        <tr id="avis_tipus_rowid">
          <td id="avis_tipus_columnlabelid">
            <label for="avis.tipus">
              <fmt:message key="${(empty __theForm.labels[AvisFields.TIPUS])?'avis.tipus':__theForm.labels[AvisFields.TIPUS]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[AvisFields.TIPUS]}">
              <i class="fas fa-info-circle" title="${__theForm.help[AvisFields.TIPUS]}" ></i>
              </c:if>
            </td>
          <td id="avis_tipus_columnvalueid">
          <form:errors path="avis.tipus" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,AvisFields.TIPUS)}" >
          <form:hidden path="avis.tipus"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.avis.tipus,__theForm.listOfValuesForTipus)}" aria-label="avis.tipus"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,AvisFields.TIPUS)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="avis.tipus" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeTipus == 'function') {  onChangeTipus(this); };">


            <c:forEach items="${__theForm.listOfValuesForTipus}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,AvisFields.GRAVETAT)}">
        <tr id="avis_gravetat_rowid">
          <td id="avis_gravetat_columnlabelid">
            <label for="avis.gravetat">
              <fmt:message key="${(empty __theForm.labels[AvisFields.GRAVETAT])?'avis.gravetat':__theForm.labels[AvisFields.GRAVETAT]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[AvisFields.GRAVETAT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[AvisFields.GRAVETAT]}" ></i>
              </c:if>
            </td>
          <td id="avis_gravetat_columnvalueid">
          <form:errors path="avis.gravetat" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,AvisFields.GRAVETAT)}" >
          <form:hidden path="avis.gravetat"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.avis.gravetat,__theForm.listOfValuesForGravetat)}" aria-label="avis.gravetat"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,AvisFields.GRAVETAT)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="avis.gravetat" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeGravetat == 'function') {  onChangeGravetat(this); };">


            <c:forEach items="${__theForm.listOfValuesForGravetat}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,AvisFields.PLUGINFRONTID)}">
        <tr id="avis_pluginFrontID_rowid">
          <td id="avis_pluginFrontID_columnlabelid">
            <label for="avis.pluginFrontID">
              <fmt:message key="${(empty __theForm.labels[AvisFields.PLUGINFRONTID])?'avis.pluginFrontID':__theForm.labels[AvisFields.PLUGINFRONTID]}" />
             </label>
              <c:if test="${not empty __theForm.help[AvisFields.PLUGINFRONTID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[AvisFields.PLUGINFRONTID]}" ></i>
              </c:if>
            </td>
          <td id="avis_pluginFrontID_columnvalueid">
          <form:errors path="avis.pluginFrontID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,AvisFields.PLUGINFRONTID)}" >
          <form:hidden path="avis.pluginFrontID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.avis.pluginFrontID,__theForm.listOfPluginForPluginFrontID)}" aria-label="avis.pluginFrontID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,AvisFields.PLUGINFRONTID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="avis.pluginFrontID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangePluginFrontID == 'function') {  onChangePluginFrontID(this); };">


            <c:forEach items="${__theForm.listOfPluginForPluginFrontID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.avis.pluginFrontID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.avis.pluginFrontID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
