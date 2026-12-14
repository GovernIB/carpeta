<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="EntitatFields" className="es.caib.carpeta.model.fields.EntitatFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.NOMID)}">
        <tr id="entitat_nomID_rowid">
          <td id="entitat_nomID_columnlabelid">
            <label id="entitat_nomID_labelid">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.NOMID])?'entitat.nomID':__theForm.labels[EntitatFields.NOMID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.NOMID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.NOMID]}" ></i>
              </c:if>
            </td>
          <td id="entitat_nomID_columnvalueid">
       <form:errors path="entitat.nom" cssClass="errorField alert alert-danger" />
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
               <form:errors path="entitat.nom.traduccions['${idioma.idiomaID}'].valor" cssClass="errorField alert alert-danger"/>
               <form:input required="required"  aria-required="true"  aria-labelledby="entitat_nomID_labelid" path="entitat.nom.traduccions['${idioma.idiomaID}'].valor" cssClass="form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.NOMID)? ' uneditable-input' : ''}" readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.NOMID)}" maxlength="4000" />
           </div>
           </c:forEach>
         </div>
       </div>

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.DESCRIPCIOID)}">
        <tr id="entitat_descripcioID_rowid">
          <td id="entitat_descripcioID_columnlabelid">
            <label id="entitat_descripcioID_labelid">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.DESCRIPCIOID])?'entitat.descripcioID':__theForm.labels[EntitatFields.DESCRIPCIOID]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.DESCRIPCIOID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.DESCRIPCIOID]}" ></i>
              </c:if>
            </td>
          <td id="entitat_descripcioID_columnvalueid">
       <form:errors path="entitat.descripcio" cssClass="errorField alert alert-danger" />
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
               <form:errors path="entitat.descripcio.traduccions['${idioma.idiomaID}'].valor" cssClass="errorField alert alert-danger"/>
               <form:input aria-labelledby="entitat_descripcioID_labelid" path="entitat.descripcio.traduccions['${idioma.idiomaID}'].valor" cssClass="form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.DESCRIPCIOID)? ' uneditable-input' : ''}" readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.DESCRIPCIOID)}" maxlength="4000" />
           </div>
           </c:forEach>
         </div>
       </div>

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.CODI)}">
        <tr id="entitat_codi_rowid">
          <td id="entitat_codi_columnlabelid">
            <label for="entitat.codi">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.CODI])?'entitat.codi':__theForm.labels[EntitatFields.CODI]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.CODI]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.CODI]}" ></i>
              </c:if>
            </td>
          <td id="entitat_codi_columnvalueid">
            <form:errors path="entitat.codi" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.CODI)? 'true' : 'false'}" cssClass="w-50 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.CODI)? ' uneditable-input' : ''}"  style="" maxlength="30" path="entitat.codi"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.CODIDIR3)}">
        <tr id="entitat_codiDir3_rowid">
          <td id="entitat_codiDir3_columnlabelid">
            <label for="entitat.codiDir3">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.CODIDIR3])?'entitat.codiDir3':__theForm.labels[EntitatFields.CODIDIR3]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.CODIDIR3]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.CODIDIR3]}" ></i>
              </c:if>
            </td>
          <td id="entitat_codiDir3_columnvalueid">
            <form:errors path="entitat.codiDir3" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.CODIDIR3)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.CODIDIR3)? ' uneditable-input' : ''}"  style="" maxlength="255" path="entitat.codiDir3"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.ACTIVA)}">
        <tr id="entitat_activa_rowid">
          <td id="entitat_activa_columnlabelid">
            <label for="entitat.activa">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.ACTIVA])?'entitat.activa':__theForm.labels[EntitatFields.ACTIVA]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.ACTIVA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.ACTIVA]}" ></i>
              </c:if>
            </td>
          <td id="entitat_activa_columnvalueid">
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,EntitatFields.ACTIVA)}" >
              <form:errors  path="entitat.activa" cssClass="errorField alert alert-danger" />
<fieldset>
<legend class="sr-only">Evitar errors d'Accessibilitat</legend>
              <form:checkbox cssClass="" onclick="javascript:return ${ gen:contains(__theForm.readOnlyFields ,EntitatFields.ACTIVA)? 'false' : 'true'}" id="entitat.activa" path="entitat.activa"   />
</fieldset>
          </c:if>
          <c:if test="${gen:contains(__theForm.readOnlyFields ,EntitatFields.ACTIVA)}" >
                <fmt:message key="genapp.checkbox.${__theForm.entitat.activa}" />
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.COLORMENU)}">
        <tr id="entitat_colorMenu_rowid">
          <td id="entitat_colorMenu_columnlabelid">
            <label for="entitat.colorMenu">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.COLORMENU])?'entitat.colorMenu':__theForm.labels[EntitatFields.COLORMENU]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.COLORMENU]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.COLORMENU]}" ></i>
              </c:if>
            </td>
          <td id="entitat_colorMenu_columnvalueid">
            <form:errors path="entitat.colorMenu" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.COLORMENU)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.COLORMENU)? ' uneditable-input' : ''}"  style="" maxlength="100" path="entitat.colorMenu"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.LOGOCAPBACKID)}">
        <tr id="entitat_logoCapBackID_rowid">
          <td id="entitat_logoCapBackID_columnlabelid">
            <label for="entitat.logoCapBackID">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.LOGOCAPBACKID])?'entitat.logoCapBackID':__theForm.labels[EntitatFields.LOGOCAPBACKID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.LOGOCAPBACKID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.LOGOCAPBACKID]}" ></i>
              </c:if>
            </td>
          <td id="entitat_logoCapBackID_columnvalueid">
              <form:errors path="entitat.logoCapBackID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,EntitatFields.LOGOCAPBACKID)}" >
              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.entitat.logoCapBack)}"/>">${__theForm.entitat.logoCapBack.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,EntitatFields.LOGOCAPBACKID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="entitat.logoCapBackID" name="logoCapBackID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.LOGOCAPBACKID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="logoCapBackID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.entitat.logoCapBack}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.entitat.logoCapBack}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="logoCapBackID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.entitat.logoCapBack)}"/>">${__theForm.entitat.logoCapBack.nom}</a>
</small>
                  </span>
                </div>
                </c:when>
                <c:otherwise>
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="logoCapBackID-custom-file-label" style="display:none">
                  <small></small>
                  </span>
                </div>
                </c:otherwise>
                </c:choose>
                <script>
					$('#entitat\\.logoCapBackID').on('change', function(){
						var ruta = $('#entitat\\.logoCapBackID').val(); 
						var rutaArray = ruta.split('\\');
						$('#logoCapBackID-custom-file-label').css('display','block');
						$('#logoCapBackID-custom-file-label small').html(rutaArray[rutaArray.length - 1]);
                       $('#logoCapBackID-custom-file-label2').html(rutaArray[rutaArray.length - 1]);
                   });
				</script>
              </div>
            </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.LOGOPEUBACKID)}">
        <tr id="entitat_logoPeuBackID_rowid">
          <td id="entitat_logoPeuBackID_columnlabelid">
            <label for="entitat.logoPeuBackID">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.LOGOPEUBACKID])?'entitat.logoPeuBackID':__theForm.labels[EntitatFields.LOGOPEUBACKID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.LOGOPEUBACKID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.LOGOPEUBACKID]}" ></i>
              </c:if>
            </td>
          <td id="entitat_logoPeuBackID_columnvalueid">
              <form:errors path="entitat.logoPeuBackID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,EntitatFields.LOGOPEUBACKID)}" >
              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.entitat.logoPeuBack)}"/>">${__theForm.entitat.logoPeuBack.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,EntitatFields.LOGOPEUBACKID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="entitat.logoPeuBackID" name="logoPeuBackID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.LOGOPEUBACKID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="logoPeuBackID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.entitat.logoPeuBack}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.entitat.logoPeuBack}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="logoPeuBackID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.entitat.logoPeuBack)}"/>">${__theForm.entitat.logoPeuBack.nom}</a>
</small>
                  </span>
                </div>
                </c:when>
                <c:otherwise>
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="logoPeuBackID-custom-file-label" style="display:none">
                  <small></small>
                  </span>
                </div>
                </c:otherwise>
                </c:choose>
                <script>
					$('#entitat\\.logoPeuBackID').on('change', function(){
						var ruta = $('#entitat\\.logoPeuBackID').val(); 
						var rutaArray = ruta.split('\\');
						$('#logoPeuBackID-custom-file-label').css('display','block');
						$('#logoPeuBackID-custom-file-label small').html(rutaArray[rutaArray.length - 1]);
                       $('#logoPeuBackID-custom-file-label2').html(rutaArray[rutaArray.length - 1]);
                   });
				</script>
              </div>
            </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.LOGOLATERALFRONTID)}">
        <tr id="entitat_logoLateralFrontID_rowid">
          <td id="entitat_logoLateralFrontID_columnlabelid">
            <label for="entitat.logoLateralFrontID">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.LOGOLATERALFRONTID])?'entitat.logoLateralFrontID':__theForm.labels[EntitatFields.LOGOLATERALFRONTID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.LOGOLATERALFRONTID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.LOGOLATERALFRONTID]}" ></i>
              </c:if>
            </td>
          <td id="entitat_logoLateralFrontID_columnvalueid">
              <form:errors path="entitat.logoLateralFrontID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,EntitatFields.LOGOLATERALFRONTID)}" >
              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.entitat.logoLateralFront)}"/>">${__theForm.entitat.logoLateralFront.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,EntitatFields.LOGOLATERALFRONTID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="entitat.logoLateralFrontID" name="logoLateralFrontID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.LOGOLATERALFRONTID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="logoLateralFrontID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.entitat.logoLateralFront}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.entitat.logoLateralFront}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="logoLateralFrontID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.entitat.logoLateralFront)}"/>">${__theForm.entitat.logoLateralFront.nom}</a>
</small>
                  </span>
                </div>
                </c:when>
                <c:otherwise>
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="logoLateralFrontID-custom-file-label" style="display:none">
                  <small></small>
                  </span>
                </div>
                </c:otherwise>
                </c:choose>
                <script>
					$('#entitat\\.logoLateralFrontID').on('change', function(){
						var ruta = $('#entitat\\.logoLateralFrontID').val(); 
						var rutaArray = ruta.split('\\');
						$('#logoLateralFrontID-custom-file-label').css('display','block');
						$('#logoLateralFrontID-custom-file-label small').html(rutaArray[rutaArray.length - 1]);
                       $('#logoLateralFrontID-custom-file-label2').html(rutaArray[rutaArray.length - 1]);
                   });
				</script>
              </div>
            </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.VERSIO)}">
        <tr id="entitat_versio_rowid">
          <td id="entitat_versio_columnlabelid">
            <label for="entitat.versio">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.VERSIO])?'entitat.versio':__theForm.labels[EntitatFields.VERSIO]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.VERSIO]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.VERSIO]}" ></i>
              </c:if>
            </td>
          <td id="entitat_versio_columnvalueid">
            <form:errors path="entitat.versio" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.VERSIO)? 'true' : 'false'}" cssClass="w-75 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.VERSIO)? ' uneditable-input' : ''}"  style="" maxlength="50" path="entitat.versio"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.ICONID)}">
        <tr id="entitat_iconID_rowid">
          <td id="entitat_iconID_columnlabelid">
            <label for="entitat.iconID">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.ICONID])?'entitat.iconID':__theForm.labels[EntitatFields.ICONID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.ICONID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.ICONID]}" ></i>
              </c:if>
            </td>
          <td id="entitat_iconID_columnvalueid">
              <form:errors path="entitat.iconID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,EntitatFields.ICONID)}" >
              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.entitat.icon)}"/>">${__theForm.entitat.icon.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,EntitatFields.ICONID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="entitat.iconID" name="iconID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.ICONID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="iconID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.entitat.icon}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.entitat.icon}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="iconID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.entitat.icon)}"/>">${__theForm.entitat.icon.nom}</a>
</small>
                  </span>
                </div>
                </c:when>
                <c:otherwise>
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="iconID-custom-file-label" style="display:none">
                  <small></small>
                  </span>
                </div>
                </c:otherwise>
                </c:choose>
                <script>
					$('#entitat\\.iconID').on('change', function(){
						var ruta = $('#entitat\\.iconID').val(); 
						var rutaArray = ruta.split('\\');
						$('#iconID-custom-file-label').css('display','block');
						$('#iconID-custom-file-label small').html(rutaArray[rutaArray.length - 1]);
                       $('#iconID-custom-file-label2').html(rutaArray[rutaArray.length - 1]);
                   });
				</script>
              </div>
            </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.WEBENTITAT)}">
        <tr id="entitat_webEntitat_rowid">
          <td id="entitat_webEntitat_columnlabelid">
            <label for="entitat.webEntitat">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.WEBENTITAT])?'entitat.webEntitat':__theForm.labels[EntitatFields.WEBENTITAT]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.WEBENTITAT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.WEBENTITAT]}" ></i>
              </c:if>
            </td>
          <td id="entitat_webEntitat_columnvalueid">
           <c:if test="${gen:contains(__theForm.readOnlyFields ,EntitatFields.WEBENTITAT)}">

             <c:if test="${ not empty __theForm.entitat.webEntitat}">
               <a href="${__theForm.entitat.webEntitat}" target="_blank">${__theForm.entitat.webEntitat}</a>

             </c:if>
           </c:if>

           <c:if test="${not (gen:contains(__theForm.readOnlyFields ,EntitatFields.WEBENTITAT))}">

            <form:errors path="entitat.webEntitat" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.WEBENTITAT)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.WEBENTITAT)? ' uneditable-input' : ''}"  style="" maxlength="255" path="entitat.webEntitat"  required="required"  aria-required="true"   />

           </c:if>

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.ENTITATDESCFRONT)}">
        <tr id="entitat_entitatDescFront_rowid">
          <td id="entitat_entitatDescFront_columnlabelid">
            <label for="entitat.entitatDescFront">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.ENTITATDESCFRONT])?'entitat.entitatDescFront':__theForm.labels[EntitatFields.ENTITATDESCFRONT]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.ENTITATDESCFRONT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.ENTITATDESCFRONT]}" ></i>
              </c:if>
            </td>
          <td id="entitat_entitatDescFront_columnvalueid">
              <form:errors path="entitat.entitatDescFront" cssClass="errorField alert alert-danger" />
  <table style="width:100%">
  <tr>
  <td>
       <form:textarea rows="3" wrap="soft" style="overflow:auto;display: inline;resize:both;" cssClass="form-control col-md-9-optional" readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.ENTITATDESCFRONT)? 'true' : 'false'}" path="entitat.entitatDescFront"  required="required"  aria-required="true"  />
   </td>
   <td style="width:40px">
      <div id="dropdownMenuButton_entitatDescFront" style="vertical-align:top;display:inline;position:relative;">
        <button  class="btn btn-secondary btn-sm dropdown-toggle" type="button" style="margin-left:0px;" aria-label="Opcions de format"><span class="caret"></span></button>
        <div id="dropdownMenuContainer_entitatDescFront" class="dropdown-menu dropdown-menu-right">
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('entitat.entitatDescFront'); ta.wrap='off';" >No Wrap</a>
          <a class="dropdown-item"  href="#" onclick="javascript:var ta=document.getElementById('entitat.entitatDescFront'); ta.wrap='soft';">Soft Wrap</a>
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('entitat.entitatDescFront'); ta.wrap='hard';">Hard Wrap</a>
        </div>
      </div>
      <script>
			$('#dropdownMenuButton_entitatDescFront').on('click', function(){
					var valor = ($('#dropdownMenuContainer_entitatDescFront').css('display') != 'none') ? 'none' : 'block';
                 $('#dropdownMenuContainer_entitatDescFront').css('display', valor);
                 return false;
				});
      </script>   </td>
   </tr>
   </table>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.SUPORTWEB)}">
        <tr id="entitat_suportWeb_rowid">
          <td id="entitat_suportWeb_columnlabelid">
            <label for="entitat.suportWeb">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.SUPORTWEB])?'entitat.suportWeb':__theForm.labels[EntitatFields.SUPORTWEB]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.SUPORTWEB]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.SUPORTWEB]}" ></i>
              </c:if>
            </td>
          <td id="entitat_suportWeb_columnvalueid">
           <c:if test="${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTWEB)}">

             <c:if test="${ not empty __theForm.entitat.suportWeb}">
               <a href="${__theForm.entitat.suportWeb}" target="_blank">${__theForm.entitat.suportWeb}</a>

             </c:if>
           </c:if>

           <c:if test="${not (gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTWEB))}">

            <form:errors path="entitat.suportWeb" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTWEB)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTWEB)? ' uneditable-input' : ''}"  style="" maxlength="255" path="entitat.suportWeb"   />

           </c:if>

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.SUPORTTELEFON)}">
        <tr id="entitat_suportTelefon_rowid">
          <td id="entitat_suportTelefon_columnlabelid">
            <label for="entitat.suportTelefon">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.SUPORTTELEFON])?'entitat.suportTelefon':__theForm.labels[EntitatFields.SUPORTTELEFON]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.SUPORTTELEFON]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.SUPORTTELEFON]}" ></i>
              </c:if>
            </td>
          <td id="entitat_suportTelefon_columnvalueid">
            <form:errors path="entitat.suportTelefon" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTTELEFON)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTTELEFON)? ' uneditable-input' : ''}"  style="" maxlength="255" path="entitat.suportTelefon"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.SUPORTEMAIL)}">
        <tr id="entitat_suportEmail_rowid">
          <td id="entitat_suportEmail_columnlabelid">
            <label for="entitat.suportEmail">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.SUPORTEMAIL])?'entitat.suportEmail':__theForm.labels[EntitatFields.SUPORTEMAIL]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.SUPORTEMAIL]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.SUPORTEMAIL]}" ></i>
              </c:if>
            </td>
          <td id="entitat_suportEmail_columnvalueid">
            <form:errors path="entitat.suportEmail" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTEMAIL)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTEMAIL)? ' uneditable-input' : ''}"  style="" maxlength="255" path="entitat.suportEmail"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.SUPORTFAQ)}">
        <tr id="entitat_suportFAQ_rowid">
          <td id="entitat_suportFAQ_columnlabelid">
            <label for="entitat.suportFAQ">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.SUPORTFAQ])?'entitat.suportFAQ':__theForm.labels[EntitatFields.SUPORTFAQ]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.SUPORTFAQ]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.SUPORTFAQ]}" ></i>
              </c:if>
            </td>
          <td id="entitat_suportFAQ_columnvalueid">
            <form:errors path="entitat.suportFAQ" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTFAQ)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTFAQ)? ' uneditable-input' : ''}"  style="" maxlength="255" path="entitat.suportFAQ"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.SUPORTQSSI)}">
        <tr id="entitat_suportqssi_rowid">
          <td id="entitat_suportqssi_columnlabelid">
            <label for="entitat.suportqssi">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.SUPORTQSSI])?'entitat.suportqssi':__theForm.labels[EntitatFields.SUPORTQSSI]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.SUPORTQSSI]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.SUPORTQSSI]}" ></i>
              </c:if>
            </td>
          <td id="entitat_suportqssi_columnvalueid">
            <form:errors path="entitat.suportqssi" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTQSSI)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTQSSI)? ' uneditable-input' : ''}"  style="" maxlength="255" path="entitat.suportqssi"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.SUPORTAUTENTICACIO)}">
        <tr id="entitat_suportautenticacio_rowid">
          <td id="entitat_suportautenticacio_columnlabelid">
            <label for="entitat.suportautenticacio">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.SUPORTAUTENTICACIO])?'entitat.suportautenticacio':__theForm.labels[EntitatFields.SUPORTAUTENTICACIO]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.SUPORTAUTENTICACIO]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.SUPORTAUTENTICACIO]}" ></i>
              </c:if>
            </td>
          <td id="entitat_suportautenticacio_columnvalueid">
            <form:errors path="entitat.suportautenticacio" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTAUTENTICACIO)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.SUPORTAUTENTICACIO)? ' uneditable-input' : ''}"  style="" maxlength="255" path="entitat.suportautenticacio"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.PLUGINLOGINID)}">
        <tr id="entitat_pluginLoginID_rowid">
          <td id="entitat_pluginLoginID_columnlabelid">
            <label for="entitat.pluginLoginID">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.PLUGINLOGINID])?'entitat.pluginLoginID':__theForm.labels[EntitatFields.PLUGINLOGINID]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.PLUGINLOGINID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.PLUGINLOGINID]}" ></i>
              </c:if>
            </td>
          <td id="entitat_pluginLoginID_columnvalueid">
          <form:errors path="entitat.pluginLoginID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,EntitatFields.PLUGINLOGINID)}" >
          <form:hidden path="entitat.pluginLoginID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.entitat.pluginLoginID,__theForm.listOfPluginForPluginLoginID)}" aria-label="entitat.pluginLoginID"   />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,EntitatFields.PLUGINLOGINID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="entitat.pluginLoginID" cssClass="form-control col-md-9-optional"  onchange="if(typeof onChangePluginLoginID == 'function') {  onChangePluginLoginID(this); };">


            <c:forEach items="${__theForm.listOfPluginForPluginLoginID}" var="tmp">
                <form:option value="${tmp.key}">${tmp.value}</form:option>

                <c:if test="${empty tmp.key}">
                  <c:set var="containEmptyValue"  value="true" />
                </c:if>
            </c:forEach>
            <%-- El camp pot ser null, per la qual cosa afegim una entrada buida si no s'ha definit abans --%>
            <c:if test="${not containEmptyValue}">
              <c:if test="${empty __theForm.entitat.pluginLoginID }">
                  <option value="" selected></option>

              </c:if>
              <c:if test="${not empty __theForm.entitat.pluginLoginID }">

                  <option value="" ></option>
              </c:if>
            </c:if>
          </form:select>
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.LOGINTEXTID)}">
        <tr id="entitat_loginTextID_rowid">
          <td id="entitat_loginTextID_columnlabelid">
            <label id="entitat_loginTextID_labelid">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.LOGINTEXTID])?'entitat.loginTextID':__theForm.labels[EntitatFields.LOGINTEXTID]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.LOGINTEXTID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.LOGINTEXTID]}" ></i>
              </c:if>
            </td>
          <td id="entitat_loginTextID_columnvalueid">
       <form:errors path="entitat.loginText" cssClass="errorField alert alert-danger" />
       <div class="row-fluid col-md-9-optional">
         <ul class="nav nav-tabs" style="margin: 0 15px -1px;">
             <c:forEach items="${__theForm.idiomesTraduccio}" var="idioma" varStatus="counter">
            <li class="nav-item ">
                 <a class="nav-link ${(counter.index == 0)? 'active':''}" href="#tab_${counter.index}_loginText_${idioma.idiomaID}" lang="${idioma.idiomaID}" data-toggle="tab">${idioma.nom}</a>
            </li>
          </c:forEach>
           
         </ul>
         <div class="tab-content well well-white" style="padding:8px;margin:0px;">
           <c:forEach items="${__theForm.idiomesTraduccio}" var="idioma" varStatus="counter">
           <div class="tab-pane ${(counter.index == 0)? 'active':'' }" id="tab_${counter.index}_loginText_${idioma.idiomaID}">
               <form:errors path="entitat.loginText.traduccions['${idioma.idiomaID}'].valor" cssClass="errorField alert alert-danger"/>
               <form:textarea aria-labelledby="entitat_loginTextID_labelid" path="entitat.loginText.traduccions['${idioma.idiomaID}'].valor" cssClass="form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.LOGINTEXTID)? ' uneditable-input' : ''}" readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.LOGINTEXTID)}" maxlength="4000"  rows="3" wrap="soft" style="overflow:auto;display: inline;resize:both;" />
           </div>
           </c:forEach>
         </div>
       </div>

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.FITXERCSSID)}">
        <tr id="entitat_fitxerCssID_rowid">
          <td id="entitat_fitxerCssID_columnlabelid">
            <label for="entitat.fitxerCssID">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.FITXERCSSID])?'entitat.fitxerCssID':__theForm.labels[EntitatFields.FITXERCSSID]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.FITXERCSSID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.FITXERCSSID]}" ></i>
              </c:if>
            </td>
          <td id="entitat_fitxerCssID_columnvalueid">
              <form:errors path="entitat.fitxerCssID" cssClass="errorField alert alert-danger" />
            <c:if test="${gen:contains(__theForm.readOnlyFields ,EntitatFields.FITXERCSSID)}" >
              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.entitat.fitxerCss)}"/>">${__theForm.entitat.fitxerCss.nom}</a>
            </c:if>
            <c:if test="${!gen:contains(__theForm.readOnlyFields ,EntitatFields.FITXERCSSID)}" >
              <div class="input-group col-md-9-optional" style="padding: 0px">
                <div class="custom-file">
                  <input id="entitat.fitxerCssID" name="fitxerCssID" class="custom-file-input form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.FITXERCSSID)? ' uneditable-input' : ''}"  type="file"  />
                  <span id="fitxerCssID-custom-file-label2" class="custom-file-label" >
                    <c:if test="${ empty __theForm.entitat.fitxerCss}">
                    <fmt:message key="genapp.form.file.select"/>
                    </c:if>
                  </span>
                </div>
                <c:choose>
                <c:when test="${not empty __theForm.entitat.fitxerCss}">
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxerCssID-custom-file-label">
                  <small>              <a target="_blank" href="<c:url value="${car:fileUrl(__theForm.entitat.fitxerCss)}"/>">${__theForm.entitat.fitxerCss.nom}</a>
</small>
                  </span>
                  <span class="input-group-text" >
                        <form:checkbox id="fitxerCssIDDelete" path="fitxerCssIDDelete"/>
                        <label style="margin-bottom:0px" for="fitxerCssIDDelete">
                        <small style="color:#000">&nbsp;<fmt:message key="genapp.form.file.delete"/></small>
                        </label>
                  </span>
                </div>
                </c:when>
                <c:otherwise>
                <div class="input-group-append input-group-append-file">
                  <span class="input-group-text" id="fitxerCssID-custom-file-label" style="display:none">
                  <small></small>
                  </span>
                </div>
                </c:otherwise>
                </c:choose>
                <script>
					$('#entitat\\.fitxerCssID').on('change', function(){
						var ruta = $('#entitat\\.fitxerCssID').val(); 
						var rutaArray = ruta.split('\\');
						$('#fitxerCssID-custom-file-label').css('display','block');
						$('#fitxerCssID-custom-file-label small').html(rutaArray[rutaArray.length - 1]);
                       $('#fitxerCssID-custom-file-label2').html(rutaArray[rutaArray.length - 1]);
                   });
				</script>
              </div>
            </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.CONTEXT)}">
        <tr id="entitat_context_rowid">
          <td id="entitat_context_columnlabelid">
            <label for="entitat.context">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.CONTEXT])?'entitat.context':__theForm.labels[EntitatFields.CONTEXT]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.CONTEXT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.CONTEXT]}" ></i>
              </c:if>
            </td>
          <td id="entitat_context_columnvalueid">
            <form:errors path="entitat.context" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.CONTEXT)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.CONTEXT)? ' uneditable-input' : ''}"  style="" maxlength="255" path="entitat.context"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.COMMIT)}">
        <tr id="entitat_commit_rowid">
          <td id="entitat_commit_columnlabelid">
            <label for="entitat.commit">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.COMMIT])?'entitat.commit':__theForm.labels[EntitatFields.COMMIT]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.COMMIT]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.COMMIT]}" ></i>
              </c:if>
            </td>
          <td id="entitat_commit_columnvalueid">
            <form:errors path="entitat.commit" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,EntitatFields.COMMIT)? 'true' : 'false'}" cssClass="w-100 form-control  ${gen:contains(__theForm.readOnlyFields ,EntitatFields.COMMIT)? ' uneditable-input' : ''}"  style="" maxlength="255" path="entitat.commit"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.SHOWLASTLOGIN)}">
        <tr id="entitat_ShowLastLogin_rowid">
          <td id="entitat_ShowLastLogin_columnlabelid">
            <label for="entitat.ShowLastLogin">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.SHOWLASTLOGIN])?'entitat.ShowLastLogin':__theForm.labels[EntitatFields.SHOWLASTLOGIN]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.SHOWLASTLOGIN]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.SHOWLASTLOGIN]}" ></i>
              </c:if>
            </td>
          <td id="entitat_ShowLastLogin_columnvalueid">
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,EntitatFields.SHOWLASTLOGIN)}" >
              <form:errors  path="entitat.ShowLastLogin" cssClass="errorField alert alert-danger" />
<fieldset>
<legend class="sr-only">Evitar errors d'Accessibilitat</legend>
              <form:checkbox cssClass="" onclick="javascript:return ${ gen:contains(__theForm.readOnlyFields ,EntitatFields.SHOWLASTLOGIN)? 'false' : 'true'}" id="entitat.ShowLastLogin" path="entitat.ShowLastLogin"   />
</fieldset>
          </c:if>
          <c:if test="${gen:contains(__theForm.readOnlyFields ,EntitatFields.SHOWLASTLOGIN)}" >
                <fmt:message key="genapp.checkbox.${__theForm.entitat.ShowLastLogin}" />
          </c:if>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.AVISLEGALCA)}">
        <tr id="entitat_avisLegalCa_rowid">
          <td id="entitat_avisLegalCa_columnlabelid">
            <label for="entitat.avisLegalCa">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.AVISLEGALCA])?'entitat.avisLegalCa':__theForm.labels[EntitatFields.AVISLEGALCA]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.AVISLEGALCA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.AVISLEGALCA]}" ></i>
              </c:if>
            </td>
          <td id="entitat_avisLegalCa_columnvalueid">
              <form:errors path="entitat.avisLegalCa" cssClass="errorField alert alert-danger" />
       <form:textarea cssClass=" ${gen:contains(__theForm.readOnlyFields ,EntitatFields.AVISLEGALCA)? 'mceEditorReadOnly':'mceEditor'}"  path="entitat.avisLegalCa"  />
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.AVISLEGALES)}">
        <tr id="entitat_avisLegalEs_rowid">
          <td id="entitat_avisLegalEs_columnlabelid">
            <label for="entitat.avisLegalEs">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.AVISLEGALES])?'entitat.avisLegalEs':__theForm.labels[EntitatFields.AVISLEGALES]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.AVISLEGALES]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.AVISLEGALES]}" ></i>
              </c:if>
            </td>
          <td id="entitat_avisLegalEs_columnvalueid">
              <form:errors path="entitat.avisLegalEs" cssClass="errorField alert alert-danger" />
       <form:textarea cssClass=" ${gen:contains(__theForm.readOnlyFields ,EntitatFields.AVISLEGALES)? 'mceEditorReadOnly':'mceEditor'}"  path="entitat.avisLegalEs"  />
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.ACCESSIBILITATCA)}">
        <tr id="entitat_accessibilitatCa_rowid">
          <td id="entitat_accessibilitatCa_columnlabelid">
            <label for="entitat.accessibilitatCa">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.ACCESSIBILITATCA])?'entitat.accessibilitatCa':__theForm.labels[EntitatFields.ACCESSIBILITATCA]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.ACCESSIBILITATCA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.ACCESSIBILITATCA]}" ></i>
              </c:if>
            </td>
          <td id="entitat_accessibilitatCa_columnvalueid">
              <form:errors path="entitat.accessibilitatCa" cssClass="errorField alert alert-danger" />
       <form:textarea cssClass=" ${gen:contains(__theForm.readOnlyFields ,EntitatFields.ACCESSIBILITATCA)? 'mceEditorReadOnly':'mceEditor'}"  path="entitat.accessibilitatCa"  />
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.ACCESSIBILITATES)}">
        <tr id="entitat_accessibilitatEs_rowid">
          <td id="entitat_accessibilitatEs_columnlabelid">
            <label for="entitat.accessibilitatEs">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.ACCESSIBILITATES])?'entitat.accessibilitatEs':__theForm.labels[EntitatFields.ACCESSIBILITATES]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.ACCESSIBILITATES]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.ACCESSIBILITATES]}" ></i>
              </c:if>
            </td>
          <td id="entitat_accessibilitatEs_columnvalueid">
              <form:errors path="entitat.accessibilitatEs" cssClass="errorField alert alert-danger" />
       <form:textarea cssClass=" ${gen:contains(__theForm.readOnlyFields ,EntitatFields.ACCESSIBILITATES)? 'mceEditorReadOnly':'mceEditor'}"  path="entitat.accessibilitatEs"  />
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.TEXTINFOTOPES)}">
        <tr id="entitat_textInfoTopEs_rowid">
          <td id="entitat_textInfoTopEs_columnlabelid">
            <label for="entitat.textInfoTopEs">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.TEXTINFOTOPES])?'entitat.textInfoTopEs':__theForm.labels[EntitatFields.TEXTINFOTOPES]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.TEXTINFOTOPES]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.TEXTINFOTOPES]}" ></i>
              </c:if>
            </td>
          <td id="entitat_textInfoTopEs_columnvalueid">
              <form:errors path="entitat.textInfoTopEs" cssClass="errorField alert alert-danger" />
       <form:textarea cssClass=" ${gen:contains(__theForm.readOnlyFields ,EntitatFields.TEXTINFOTOPES)? 'mceEditorReadOnly':'mceEditor'}"  path="entitat.textInfoTopEs"  />
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.TEXTINFOTOPCA)}">
        <tr id="entitat_TextInfoTopCa_rowid">
          <td id="entitat_TextInfoTopCa_columnlabelid">
            <label for="entitat.TextInfoTopCa">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.TEXTINFOTOPCA])?'entitat.TextInfoTopCa':__theForm.labels[EntitatFields.TEXTINFOTOPCA]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.TEXTINFOTOPCA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.TEXTINFOTOPCA]}" ></i>
              </c:if>
            </td>
          <td id="entitat_TextInfoTopCa_columnvalueid">
              <form:errors path="entitat.TextInfoTopCa" cssClass="errorField alert alert-danger" />
       <form:textarea cssClass=" ${gen:contains(__theForm.readOnlyFields ,EntitatFields.TEXTINFOTOPCA)? 'mceEditorReadOnly':'mceEditor'}"  path="entitat.TextInfoTopCa"  />
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.TEXTINFOBOTES)}">
        <tr id="entitat_TextInfoBotEs_rowid">
          <td id="entitat_TextInfoBotEs_columnlabelid">
            <label for="entitat.TextInfoBotEs">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.TEXTINFOBOTES])?'entitat.TextInfoBotEs':__theForm.labels[EntitatFields.TEXTINFOBOTES]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.TEXTINFOBOTES]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.TEXTINFOBOTES]}" ></i>
              </c:if>
            </td>
          <td id="entitat_TextInfoBotEs_columnvalueid">
              <form:errors path="entitat.TextInfoBotEs" cssClass="errorField alert alert-danger" />
       <form:textarea cssClass=" ${gen:contains(__theForm.readOnlyFields ,EntitatFields.TEXTINFOBOTES)? 'mceEditorReadOnly':'mceEditor'}"  path="entitat.TextInfoBotEs"  />
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,EntitatFields.TEXTINFOBOTCA)}">
        <tr id="entitat_TextInfoBotCa_rowid">
          <td id="entitat_TextInfoBotCa_columnlabelid">
            <label for="entitat.TextInfoBotCa">
              <fmt:message key="${(empty __theForm.labels[EntitatFields.TEXTINFOBOTCA])?'entitat.TextInfoBotCa':__theForm.labels[EntitatFields.TEXTINFOBOTCA]}" />
             </label>
              <c:if test="${not empty __theForm.help[EntitatFields.TEXTINFOBOTCA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[EntitatFields.TEXTINFOBOTCA]}" ></i>
              </c:if>
            </td>
          <td id="entitat_TextInfoBotCa_columnvalueid">
              <form:errors path="entitat.TextInfoBotCa" cssClass="errorField alert alert-danger" />
       <form:textarea cssClass=" ${gen:contains(__theForm.readOnlyFields ,EntitatFields.TEXTINFOBOTCA)? 'mceEditorReadOnly':'mceEditor'}"  path="entitat.TextInfoBotCa"  />
           </td>
        </tr>
        </c:if>
        
