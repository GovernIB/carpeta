<%-- ========= FITXER AUTOGENERAT - NO MODIFICAR !!!!! --%>
<%@ include file="/WEB-INF/jsp/moduls/includes.jsp"%>
<un:useConstants var="PreguntesFrequentsFields" className="es.caib.carpeta.model.fields.PreguntesFrequentsFields"/>
  
        <c:if test="${!gen:contains(__theForm.hiddenFields,PreguntesFrequentsFields.ENUNCIATID)}">
        <tr id="preguntesFrequents_enunciatID_rowid">
          <td id="preguntesFrequents_enunciatID_columnlabelid">
            <label id="preguntesFrequents_enunciatID_labelid">
              <fmt:message key="${(empty __theForm.labels[PreguntesFrequentsFields.ENUNCIATID])?'preguntesFrequents.enunciatID':__theForm.labels[PreguntesFrequentsFields.ENUNCIATID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[PreguntesFrequentsFields.ENUNCIATID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[PreguntesFrequentsFields.ENUNCIATID]}" ></i>
              </c:if>
            </td>
          <td id="preguntesFrequents_enunciatID_columnvalueid">
       <form:errors path="preguntesFrequents.enunciat" cssClass="errorField alert alert-danger" />
       <div class="row-fluid col-md-9-optional">
         <ul class="nav nav-tabs" style="margin: 0 15px -1px;">
             <c:forEach items="${__theForm.idiomesTraduccio}" var="idioma" varStatus="counter">
            <li class="nav-item ">
                 <a class="nav-link ${(counter.index == 0)? 'active':''}" href="#tab_${counter.index}_enunciat_${idioma.idiomaID}" lang="${idioma.idiomaID}" data-toggle="tab">${idioma.nom}</a>
            </li>
          </c:forEach>
           
         </ul>
         <div class="tab-content well well-white" style="padding:8px;margin:0px;">
           <c:forEach items="${__theForm.idiomesTraduccio}" var="idioma" varStatus="counter">
           <div class="tab-pane ${(counter.index == 0)? 'active':'' }" id="tab_${counter.index}_enunciat_${idioma.idiomaID}">
               <form:errors path="preguntesFrequents.enunciat.traduccions['${idioma.idiomaID}'].valor" cssClass="errorField alert alert-danger"/>
               <form:input required="required"  aria-required="true"  aria-labelledby="preguntesFrequents_enunciatID_labelid" path="preguntesFrequents.enunciat.traduccions['${idioma.idiomaID}'].valor" cssClass="form-control  ${gen:contains(__theForm.readOnlyFields ,PreguntesFrequentsFields.ENUNCIATID)? ' uneditable-input' : ''}" readonly="${gen:contains(__theForm.readOnlyFields ,PreguntesFrequentsFields.ENUNCIATID)}" maxlength="4000" />
           </div>
           </c:forEach>
         </div>
       </div>

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,PreguntesFrequentsFields.ORDRE)}">
        <tr id="preguntesFrequents_ordre_rowid">
          <td id="preguntesFrequents_ordre_columnlabelid">
            <label for="preguntesFrequents.ordre">
              <fmt:message key="${(empty __theForm.labels[PreguntesFrequentsFields.ORDRE])?'preguntesFrequents.ordre':__theForm.labels[PreguntesFrequentsFields.ORDRE]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[PreguntesFrequentsFields.ORDRE]}">
              <i class="fas fa-info-circle" title="${__theForm.help[PreguntesFrequentsFields.ORDRE]}" ></i>
              </c:if>
            </td>
          <td id="preguntesFrequents_ordre_columnvalueid">
            <form:errors path="preguntesFrequents.ordre" cssClass="errorField alert alert-danger" />
            <form:input readonly="${gen:contains(__theForm.readOnlyFields ,PreguntesFrequentsFields.ORDRE)? 'true' : 'false'}" cssClass="w-25 form-control  ${gen:contains(__theForm.readOnlyFields ,PreguntesFrequentsFields.ORDRE)? ' uneditable-input' : ''}"  style=""  path="preguntesFrequents.ordre"  required="required"  aria-required="true"   />

           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,PreguntesFrequentsFields.ENTITATID)}">
        <tr id="preguntesFrequents_entitatID_rowid">
          <td id="preguntesFrequents_entitatID_columnlabelid">
            <label for="preguntesFrequents.entitatID">
              <fmt:message key="${(empty __theForm.labels[PreguntesFrequentsFields.ENTITATID])?'preguntesFrequents.entitatID':__theForm.labels[PreguntesFrequentsFields.ENTITATID]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[PreguntesFrequentsFields.ENTITATID]}">
              <i class="fas fa-info-circle" title="${__theForm.help[PreguntesFrequentsFields.ENTITATID]}" ></i>
              </c:if>
            </td>
          <td id="preguntesFrequents_entitatID_columnvalueid">
          <form:errors path="preguntesFrequents.entitatID" cssClass="errorField alert alert-danger" />
          <c:if test="${gen:contains(__theForm.readOnlyFields ,PreguntesFrequentsFields.ENTITATID)}" >
          <form:hidden path="preguntesFrequents.entitatID"/>
          <input type="text" readonly="true" class="form-control col-md-9-optional uneditable-input" value="${gen:findValue(__theForm.preguntesFrequents.entitatID,__theForm.listOfEntitatForEntitatID)}" aria-label="preguntesFrequents.entitatID"   required aria-required="true"  />
          </c:if>
          <c:if test="${!gen:contains(__theForm.readOnlyFields ,PreguntesFrequentsFields.ENTITATID)}" >
          <c:set var="containEmptyValue"  value="false" />
          <form:select path="preguntesFrequents.entitatID" cssClass="form-control col-md-9-optional"  required="required"  aria-required="true"  onchange="if(typeof onChangeEntitatID == 'function') {  onChangeEntitatID(this); };">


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
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,PreguntesFrequentsFields.RESPOSTACA)}">
        <tr id="preguntesFrequents_RespostaCa_rowid">
          <td id="preguntesFrequents_RespostaCa_columnlabelid">
            <label for="preguntesFrequents.RespostaCa">
              <fmt:message key="${(empty __theForm.labels[PreguntesFrequentsFields.RESPOSTACA])?'preguntesFrequents.RespostaCa':__theForm.labels[PreguntesFrequentsFields.RESPOSTACA]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[PreguntesFrequentsFields.RESPOSTACA]}">
              <i class="fas fa-info-circle" title="${__theForm.help[PreguntesFrequentsFields.RESPOSTACA]}" ></i>
              </c:if>
            </td>
          <td id="preguntesFrequents_RespostaCa_columnvalueid">
              <form:errors path="preguntesFrequents.RespostaCa" cssClass="errorField alert alert-danger" />
  <table style="width:100%">
  <tr>
  <td>
       <form:textarea rows="3" wrap="soft" style="overflow:auto;display: inline;resize:both;" cssClass="form-control col-md-9-optional" readonly="${gen:contains(__theForm.readOnlyFields ,PreguntesFrequentsFields.RESPOSTACA)? 'true' : 'false'}" path="preguntesFrequents.RespostaCa"  required="required"  aria-required="true"  />
   </td>
   <td style="width:40px">
      <div id="dropdownMenuButton_RespostaCa" style="vertical-align:top;display:inline;position:relative;">
        <button  class="btn btn-secondary btn-sm dropdown-toggle" type="button" style="margin-left:0px;" aria-label="Opcions de format"><span class="caret"></span></button>
        <div id="dropdownMenuContainer_RespostaCa" class="dropdown-menu dropdown-menu-right">
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('preguntesFrequents.RespostaCa'); ta.wrap='off';" >No Wrap</a>
          <a class="dropdown-item"  href="#" onclick="javascript:var ta=document.getElementById('preguntesFrequents.RespostaCa'); ta.wrap='soft';">Soft Wrap</a>
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('preguntesFrequents.RespostaCa'); ta.wrap='hard';">Hard Wrap</a>
        </div>
      </div>
      <script>
			$('#dropdownMenuButton_RespostaCa').on('click', function(){
					var valor = ($('#dropdownMenuContainer_RespostaCa').css('display') != 'none') ? 'none' : 'block';
                 $('#dropdownMenuContainer_RespostaCa').css('display', valor);
                 return false;
				});
      </script>   </td>
   </tr>
   </table>
           </td>
        </tr>
        </c:if>
        
        <c:if test="${!gen:contains(__theForm.hiddenFields,PreguntesFrequentsFields.RESPOSTAES)}">
        <tr id="preguntesFrequents_RespostaEs_rowid">
          <td id="preguntesFrequents_RespostaEs_columnlabelid">
            <label for="preguntesFrequents.RespostaEs">
              <fmt:message key="${(empty __theForm.labels[PreguntesFrequentsFields.RESPOSTAES])?'preguntesFrequents.RespostaEs':__theForm.labels[PreguntesFrequentsFields.RESPOSTAES]}" />&nbsp;<span class="text-danger" aria-hidden="true">(*)</span><span class="sr-only">(obligatori, obligatorio)</span>
             </label>
              <c:if test="${not empty __theForm.help[PreguntesFrequentsFields.RESPOSTAES]}">
              <i class="fas fa-info-circle" title="${__theForm.help[PreguntesFrequentsFields.RESPOSTAES]}" ></i>
              </c:if>
            </td>
          <td id="preguntesFrequents_RespostaEs_columnvalueid">
              <form:errors path="preguntesFrequents.RespostaEs" cssClass="errorField alert alert-danger" />
  <table style="width:100%">
  <tr>
  <td>
       <form:textarea rows="3" wrap="soft" style="overflow:auto;display: inline;resize:both;" cssClass="form-control col-md-9-optional" readonly="${gen:contains(__theForm.readOnlyFields ,PreguntesFrequentsFields.RESPOSTAES)? 'true' : 'false'}" path="preguntesFrequents.RespostaEs"  required="required"  aria-required="true"  />
   </td>
   <td style="width:40px">
      <div id="dropdownMenuButton_RespostaEs" style="vertical-align:top;display:inline;position:relative;">
        <button  class="btn btn-secondary btn-sm dropdown-toggle" type="button" style="margin-left:0px;" aria-label="Opcions de format"><span class="caret"></span></button>
        <div id="dropdownMenuContainer_RespostaEs" class="dropdown-menu dropdown-menu-right">
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('preguntesFrequents.RespostaEs'); ta.wrap='off';" >No Wrap</a>
          <a class="dropdown-item"  href="#" onclick="javascript:var ta=document.getElementById('preguntesFrequents.RespostaEs'); ta.wrap='soft';">Soft Wrap</a>
          <a class="dropdown-item" href="#" onclick="javascript:var ta=document.getElementById('preguntesFrequents.RespostaEs'); ta.wrap='hard';">Hard Wrap</a>
        </div>
      </div>
      <script>
			$('#dropdownMenuButton_RespostaEs').on('click', function(){
					var valor = ($('#dropdownMenuContainer_RespostaEs').css('display') != 'none') ? 'none' : 'block';
                 $('#dropdownMenuContainer_RespostaEs').css('display', valor);
                 return false;
				});
      </script>   </td>
   </tr>
   </table>
           </td>
        </tr>
        </c:if>
        
