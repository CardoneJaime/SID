<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Demoras y Esperas</title>
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <jsp:useBean id="consultarDemoras" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarDemorasEsperas"/>
    <c:set target="${consultarDemoras}" property="conexion" value="${conexion}"/>
    <c:if test="${not empty param.tipo}">
        <c:set target="${consultarDemoras}" property="condiciones" value=" AND  TIPO_EVNT='${param.tipo}' AND IND_ACTIVO = 'S' "/>
    </c:if>
    <c:set var="demoras" value="${consultarDemoras.demorasEsperas}"/>
       
    <select id="codEvento" name="codEvento" style="width:260px" onchange="setDescripcionSelect(this.id,'desEvento')">
        <c:forEach var="aux" items="${demoras}">
            <option value="<c:out value="${aux.codigo}"/>"><c:out value="${aux.descripcion}"/></option>
        </c:forEach>
    </select>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
    <script type="text/javascript">
        setDescripcionSelect('codEvento','desEvento');
    </script> 
  </body>
</html>