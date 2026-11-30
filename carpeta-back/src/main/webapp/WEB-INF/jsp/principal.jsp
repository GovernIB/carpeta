<%@page import="org.springframework.security.core.Authentication"
%><%@page import="org.springframework.context.i18n.LocaleContextHolder"
%><%@page import="org.springframework.security.core.context.SecurityContext"
%><%@page import="org.springframework.security.core.context.SecurityContextHolder"
%><%@ page language="java" 
%><%@ include file="/WEB-INF/jsp/moduls/includes.jsp" 
%>
<div class="clear"></div>
<div class="spacer"></div>

<div>
<br/>
<center>
<img style="padding:10px; margin:15px;background-color:#32814B" src="<c:url value="/img/carpeta.png"/>"  alt="Carpeta"/>

<br/>
<br/>
<span style="font-size: 1.75rem;">Back de Carpeta Ciutadana</span>

<br/>
<br/>
<div style="display: flex; justify-content: center; align-items: flex-start;">
<div aria-hidden="true" style="width: 1.5rem;"></div>
<div>
<a href="http://blog.fundaciobit.org/category/admindigital/" target="_blank">
<img src="<c:url value="/img/fundaciobit.png"/>"  alt="Fundació Bit"/>
</a>
</div>
</div>
<br/>
</center>
 
</div>

<br/>

<c:if test="${car:isDesenvolupament()}">

<b> Only in Development Mode</b>

Username: ${loginInfo.username}<br/>

&#36;{car:hasRole(ROLE_SUPER)}= ${car:hasRole('ROLE_SUPER')}<br/>
&#36;{car:hasRole(ROLE_ADMIN) }= ${car:hasRole('ROLE_ADMIN') }<br/>
Locale = <%=LocaleContextHolder.getLocale() %> <br/>

lang = ${lang} <br/>


</c:if>
