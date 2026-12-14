  <c:if test="${empty notificacioAppItems}">
     <%@include file="notificacioAppListEmpty.jsp" %>

  </c:if>
  
  <c:if test="${not empty notificacioAppItems}">

  <div class="row" style="margin-left: 0px;">
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  <fieldset>
  <legend class="sr-only">Selecci&oacute; d'elements de la llista</legend>
  </c:if>
  <table class="table table-sm table-bordered table-striped table-genapp table-genapp-list" style="width:auto;" > 
    <thead>
      <tr>

          <%@include file="notificacioAppListCoreHeaderMultipleSelect.jsp" %>

          <%@include file="notificacioAppListCoreHeader.jsp" %>

          <%-- ADD HERE NEW COLUMNS HEADER  --%>

          <%@include file="notificacioAppListButtonsHeader.jsp" %>

      </tr>
    </thead>
    <tbody>

      <c:forEach var="notificacioApp" items="${notificacioAppItems}">

        <tr id="notificacioApp_rowid_${notificacioApp.notificacioAppID}">
          <%@include file="notificacioAppListCoreMultipleSelect.jsp" %>

          <%@include file="notificacioAppListCoreContent.jsp" %>

          <%--  ADD HERE NEW COLUMNS CONTENT --%>


          <%@include file="notificacioAppListButtons.jsp" %>


        </tr>

      </c:forEach>

    </tbody>
  </table>
  <c:if test="${__theFilterForm.visibleMultipleSelection}">
  </fieldset>
  </c:if>
  </div>
  </c:if>
  
