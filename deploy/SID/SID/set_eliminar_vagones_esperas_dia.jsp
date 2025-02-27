<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Planes Plantas</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    <c:set var="auxMsj" value=""/>
    <c:set var="numEliminados" value="0"/>
    <jsp:useBean id="eliminarVagon" class="com.cerrejoncoal.sid.controladores.demorasEsperas.EliminarDemoraEspera"/>
    <c:set target="${eliminarVagon}" property="conexion" value="${conexion}"/>
    <c:set target="${eliminarVagon}" property="fechaInicialEliminar" value="${param.fechaEvento}"/>
    <c:set target="${eliminarVagon}" property="codEquipoEliminar" value="${param.codEquipo}"/>
    <c:set target="${eliminarVagon}" property="eliminarVagonEspera" value="${param.nroVagon}"/>
    <c:set var="numEliminados" value="${numEliminados + eliminarVagon.numEliminados}"/>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    <c:set var="auxMsj" value=""/>
    <c:choose>
        <c:when test="${(numEliminados > 0)}">
            <script type="text/javascript">
                alert("Se eliminó correctamente el vagón <c:out value='${param.nroVagon}'/>");
                consultarDemorasDia();
            </script>
        </c:when>
        <c:otherwise>
            <script type="text/javascript">
                alert("No fue posible eliminar el vagón <c:out value='${param.nroVagon}'/>. \n\nError: <c:out value='${param.msjError}'/>");
                consultarDemorasDia();
            </script>
        </c:otherwise>
    </c:choose>
  </body>    
</html>