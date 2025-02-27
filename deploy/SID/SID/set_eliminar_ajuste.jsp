<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Eliminar Ajustes Inventarios</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
        
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "eliminar" class = "com.cerrejoncoal.sid.controladores.EliminarAjustesInventario" scope="page" />
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <c:set target="${eliminar}" property="conexion" value="${conexion}" />
    <c:set target="${eliminar}" property="eliminar" value="true" />
    
    <c:choose>
        <c:when test="${eliminar.numAjustesEliminados > 0}">
            SE HAN ELIMINADO CORRECTAMENTE <c:out value="${eliminar.numAjustesEliminados}"/> REGISTROS.
        </c:when>
        <c:otherwise>
            ERROR AL ELIMINAR LOS AJUSTES:<br/><br/>
            <c:out value="${eliminar.msjError}"/>
        </c:otherwise>
    </c:choose>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>