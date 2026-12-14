  <c:if test="${empty seccioItems}">
     <%@include file="seccioListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty seccioItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="seccioListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="seccioListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="seccioListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="seccio" items="${seccioItems}">

        <tr id="seccio_rowid_${seccio.seccioID}">
          <%@include file="seccioListCoreMultipleSelect.jsp" %>

          <%@include file="seccioListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="seccioListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
