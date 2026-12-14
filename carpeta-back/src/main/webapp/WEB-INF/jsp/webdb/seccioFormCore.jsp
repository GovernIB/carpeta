<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="SeccioFields" className="es.caib.carpeta.model.fields.SeccioFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,SeccioFields.NOMID)}">
        <tr id="seccio_nomID_rowid">
          <td id="seccio_nomID_columnlabelid">
            <label id="seccio_nomID_labelid">
              <fmt:message key="${(empty __theForm.labels[SeccioFields.NOMID])?'seccio.nomID':__theForm.labels[SeccioFields.NOMID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[SeccioFields.NOMID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SeccioFields.NOMID]}" ></i>
              </c:if>
            </td>
          <td id="seccio_nomID_columnvalueid">
       <form:errors path="seccio.nom" cssClass="errorField alert alert-danger" />
       <div class="row-fluid col-md-9-optional">
         <ul class="nav nav-tabs" style="margin: 0 15px -1px;">
             <c:forEach items="${__theForm.idiomesTraduccio}" var="idioma" varStatus="counter">
            <li class="nav-item ">
                 <a class="nav-link ${(counter.index == 0)? 'active':''}" href="#tab_${counter.index}_nom_${idioma.idiomaID}" lang="${idioma.idiomaID}" data-toggle="tab">${idioma.nom}</a>
            </li>
          </c:forEach>
           
         </ul>
         <div class="tab-content well well-white" style="padding:8px;margin:0px;">
           <c:forEach items="${__theForm.idiomesTraduccio}" var="idioma" varStatus="counter">
           <div class="tab-pane ${(counter.index == 0)? 'active':'' }" id="tab_${counter.index}_nom_${idioma.idiomaID}">
               <form:errors path="seccio.nom.traduccions['${idioma.idiomaID}'].valor" cssClass="errorField alert alert-danger"/>
               <form:input required="required"  aria-required="true"  aria-labelledby="seccio_nomID_labelid" path="seccio.nom.traduccions['${idioma.idiomaID}'].valor" cssClass="form-control  ${gen:contains(__theForm.readOnlyFields ,SeccioFields.NOMID)? ' uneditable-input' : ''}" readonly="${gen:contains(__theForm.readOnlyFields ,SeccioFields.NOMID)}" maxlength="4000" />
           </div>
           </c:forEach>
         </div>
       </div>

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SeccioFields.DESCRIPCIOID)}">
        <tr id="seccio_descripcioID_rowid">
          <td id="seccio_descripcioID_columnlabelid">
            <label id="seccio_descripcioID_labelid">
              <fmt:message key="${(empty __theForm.labels[SeccioFields.DESCRIPCIOID])?'seccio.descripcioID':__theForm.labels[SeccioFields.DESCRIPCIOID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[SeccioFields.DESCRIPCIOID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SeccioFields.DESCRIPCIOID]}" ></i>
              </c:if>
            </td>
          <td id="seccio_descripcioID_columnvalueid">
       <form:errors path="seccio.descripcio" cssClass="errorField alert alert-danger" />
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
               <form:errors path="seccio.descripcio.traduccions['${idioma.idiomaID}'].valor" cssClass="errorField alert alert-danger"/>
               <form:input required="required"  aria-required="true"  aria-labelledby="seccio_descripcioID_labelid" path="seccio.descripcio.traduccions['${idioma.idiomaID}'].valor" cssClass="form-control  ${gen:contains(__theForm.readOnlyFields ,SeccioFields.DESCRIPCIOID)? ' uneditable-input' : ''}" readonly="${gen:contains(__theForm.readOnlyFields ,SeccioFields.DESCRIPCIOID)}" maxlength="4000" />
           </div>
           </c:forEach>
         </div>
       </div>

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SeccioFields.CONTEXTE)}">
        <tr id="seccio_contexte_rowid">
          <td id="seccio_contexte_columnlabelid">
            <label for="seccio.contexte">
              <fmt:message key="${(empty __theForm.labels[SeccioFields.CONTEXTE])?'seccio.contexte':__theForm.labels[SeccioFields.CONTEXTE]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[SeccioFields.CONTEXTE]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SeccioFields.CONTEXTE]}" ></i>
              </c:if>
            </td>
          <td id="seccio_contexte_columnvalueid">
            <form:errors path="seccio.contexte" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,SeccioFields.CONTEXTE)? 'true' : 'false'}" cssClass="w-75 form-control  ${gen:contains(__theForm.readOnlyFields ,SeccioFields.CONTEXTE)? ' uneditable-input' : ''}"  style="" maxlength="50" path="seccio.contexte"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SeccioFields.ACTIVA)}">
        <tr id="seccio_activa_rowid">
          <td id="seccio_activa_columnlabelid">
            <label for="seccio.activa">
              <fmt:message key="${(empty __theForm.labels[SeccioFields.ACTIVA])?'seccio.activa':__theForm.labels[SeccioFields.ACTIVA]}" />
             </label>
              <c:if test="${not empty __theForm.help[SeccioFields.ACTIVA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SeccioFields.ACTIVA]}" ></i>
              </c:if>
            </td>
          <td id="seccio_activa_columnvalueid">
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,SeccioFields.ACTIVA)}" >
              <form:errors  path="seccio.activa" cssClass="errorField alert alert-danger" />
<fieldset>
<legend class="sr-only">Evitar errors d'Accessibilitat</legend>
              <form:checkbox cssClass="" onclick="javascript:return ${ gen:contains(__theForm.readOnlyFields ,SeccioFields.ACTIVA)? 'false' : 'true'}" id="seccio.activa" path="seccio.activa"   />
</fieldset>
          </c:if>
          <c:if test="${gen:contains(__theForm.readOnlyFields ,SeccioFields.ACTIVA)}" >
                <fmt:message key="genapp.checkbox.${__theForm.seccio.activa}" />
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SeccioFields.ICONAID)}">
        <tr id="seccio_iconaID_rowid">
          <td id="seccio_iconaID_columnlabelid">
            <label for="seccio.iconaID">
              <fmt:message key="${(empty __theForm.labels[SeccioFields.ICONAID])?'seccio.iconaID':__theForm.labels[SeccioFields.ICONAID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[SeccioFields.ICONAID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SeccioFields.ICONAID]}" ></i>
              </c:if>
            </td>
          <td id="seccio_iconaID_columnvalueid">
              <form:errors path="seccio.iconaID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,SeccioFields.ICONAID)}" >
              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.seccio.icona)}"/>">${__theForm.seccio.icona.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,SeccioFields.ICONAID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="seccio.iconaID" name="iconaID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,SeccioFields.ICONAID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="iconaID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.seccio.icona}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.seccio.icona}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="iconaID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.seccio.icona)}"/>">${__theForm.seccio.icona.nom}</a>
</small>
                  </span>
                </div>
                </c:when>
                <c:otherwise>
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="iconaID-custom-file-label" style="display:none">
                  <small></small>
                  </span>
                </div>
                </c:otherwise>
                </c:choose>
                <script>
					$('#seccio\\.iconaID').on('change', function(){
						var ruta = $('#seccio\\.iconaID').val(); 
						var rutaArray = ruta.split('\\');
						$('#iconaID-custom-file-label').css('display','block');
						$('#iconaID-custom-file-label small').html(rutaArray[rutaArray.length - 1]);
                       $('#iconaID-custom-file-label2').html(rutaArray[rutaArray.length - 1]);
                   });
				</script>
              </div>
            </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SeccioFields.SECCIOPAREID)}">
        <tr id="seccio_seccioPareID_rowid">
          <td id="seccio_seccioPareID_columnlabelid">
            <label for="seccio.seccioPareID">
              <fmt:message key="${(empty __theForm.labels[SeccioFields.SECCIOPAREID])?'seccio.seccioPareID':__theForm.labels[SeccioFields.SECCIOPAREID]}" />
             </label>
              <c:if test="${not empty __theForm.help[SeccioFields.SECCIOPAREID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SeccioFields.SECCIOPAREID]}" ></i>
              </c:if>
            </td>
          <td id="seccio_seccioPareID_columnvalueid">
          <form:errors path="seccio.seccioPareID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,SeccioFields.SECCIOPAREID)}" >
          <form:hidden path="seccio.seccioPareID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.seccio.seccioPareID,__theForm.listOfValuesForSeccioPareID)}" aria-label="seccio.seccioPareID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,SeccioFields.SECCIOPAREID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="seccio.seccioPareID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangeSeccioPareID == 'function') {  onChangeSeccioPareID(this); };">


            <c:forEach items="${__theForm.listOfValuesForSeccioPareID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.seccio.seccioPareID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.seccio.seccioPareID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SeccioFields.ENTITATID)}">
        <tr id="seccio_entitatID_rowid">
          <td id="seccio_entitatID_columnlabelid">
            <label for="seccio.entitatID">
              <fmt:message key="${(empty __theForm.labels[SeccioFields.ENTITATID])?'seccio.entitatID':__theForm.labels[SeccioFields.ENTITATID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[SeccioFields.ENTITATID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SeccioFields.ENTITATID]}" ></i>
              </c:if>
            </td>
          <td id="seccio_entitatID_columnvalueid">
          <form:errors path="seccio.entitatID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,SeccioFields.ENTITATID)}" >
          <form:hidden path="seccio.entitatID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.seccio.entitatID,__theForm.listOfEntitatForEntitatID)}" aria-label="seccio.entitatID"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,SeccioFields.ENTITATID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="seccio.entitatID" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeEntitatID == 'function') {  onChangeEntitatID(this); };">


            <c:forEach items="${__theForm.listOfEntitatForEntitatID}" var="tmp">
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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,SeccioFields.ORDRE)}">
        <tr id="seccio_ordre_rowid">
          <td id="seccio_ordre_columnlabelid">
            <label for="seccio.ordre">
              <fmt:message key="${(empty __theForm.labels[SeccioFields.ORDRE])?'seccio.ordre':__theForm.labels[SeccioFields.ORDRE]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[SeccioFields.ORDRE]}">
              <i class="fas fa-info-circle" title="${__theForm.help[SeccioFields.ORDRE]}" ></i>
              </c:if>
            </td>
          <td id="seccio_ordre_columnvalueid">
            <form:errors path="seccio.ordre" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,SeccioFields.ORDRE)? 'true' : 'false'}" cssClass="w-25 form-control  ${gen:contains(__theForm.readOnlyFields ,SeccioFields.ORDRE)? ' uneditable-input' : ''}"  style=""  path="seccio.ordre"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
