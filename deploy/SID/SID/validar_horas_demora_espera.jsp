<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Ejecucion de Jobs</title>
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "consultar" class = "com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarProgramacionBuques" scope="page" />
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <c:set target="${consultar}" property="conexion" value="${conexion}" />
    <c:set target="${consultar}" property="fechaBusqueda" value="${param.fechaIniCarguePlan}" />
    <c:set target="${consultar}" property="tonsSolicitadasBusqueda" value="${param.tonsSolicitadas}" />
    <c:set target="${consultar}" property="rataCargueBusqueda" value="${param.rataCargue}" />
    
    <script type="text/javascript">
        document.getElementById("fechaFin").value = '<c:out value="${consultar.fechaFinSlate}"/>';
        document.getElementById("fechaSalida").value = '<c:out value="${consultar.fechaSalidaSlate}"/>';
    </script>
    
    <c:set target = "${conexion}" property = "cerrarConexion" value = "true" />
    
  </body>
</html>