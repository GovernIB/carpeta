  <c:if test="${empty logCarpetaItems}">
     <%@include file="logCarpetaListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty logCarpetaItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="logCarpetaListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="logCarpetaListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="logCarpetaListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="logCarpeta" items="${logCarpetaItems}">

        <tr id="logCarpeta_rowid_${logCarpeta.logID}">
          <%@include file="logCarpetaListCoreMultipleSelect.jsp" %>

          <%@include file="logCarpetaListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="logCarpetaListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
