<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
        <title>SID - Indicadores Diarios</title>
        <link href="css/SID.css" rel="stylesheet" type="text/css"/>
        <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css"/>
        <script src="js/SpryMenuBar.js" type="text/javascript"></script>
    </head>
    <body>
        <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/>
         
        <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/>
         
        <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
         
        <c:set target="${conexion}" property="nombreDb" value="DBSID"/>
         
        <c:if test="${not empty sessionScope.conexion}">
            <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
        </c:if><c:set target="${conexion}" property="conectar" value="true"/>
         
        <jsp:useBean id="sesion" class="com.cerrejoncoal.sid.controladores.AdminSesion" scope="page"/>
         
        <c:set target="${sesion}" property="conexion" value="${conexion}"/>
         
        <c:set target="${sesion}" property="request" value="&lt;%=request%>"/>
         
        <c:if test="${not empty sessionScope.usuario}">
            <jsp:useBean id="consultarUsuario" class="com.cerrejoncoal.sid.controladores.ConsultarUsuarios"/>
            <c:set target="${consultarUsuario}" property="conexion" value="${conexion}"/>
            <c:set target="${consultarUsuario}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
            <c:set var="usuario" value="${consultarUsuario.usuario}"/>
        </c:if>
         
        <c:choose>
            <c:when test="${empty sessionScope.usuario}">
                <c:set target="${conexion}" property="cerrarConexion" value="true"/>
                <c:redirect url="msj.jsp">
                    <c:param name="caso" value="NO_IDENTIFICADO"/>
                </c:redirect>
            </c:when>
            <c:when test="${empty usuario}">
                <c:set target="${conexion}" property="cerrarConexion" value="true"/>
                <c:redirect url="msj.jsp">
                    <c:param name="caso" value="NO_AUTORIZADO"/>
                </c:redirect>
            </c:when>
            <c:when test="${not empty usuario.urlOpcionDefecto}">
                <c:set target="${conexion}" property="cerrarConexion" value="true"/>
                <c:redirect url="${usuario.urlOpcionDefecto}"></c:redirect>
            </c:when>
        </c:choose>
         
        <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
         
        <c:set target="${menu}" property="conexion" value="${conexion}"/>
         
        <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
        <div class="cab_marco">
            <table>
                <tr>
                    <td>
                        Usuario: 
                        <c:out value="${sessionScope.usuario}"/>
                    </td>
                </tr>
            </table>
        </div>
        <div class="marco_principal">
            <c:out value="${menu.htmlMenu}" escapeXml="false"/>
             
            <c:set target="${conexion}" property="cerrarConexion" value="true"/>
            <div class="spacer2"></div>
        </div>
        <div class="pie_marco"></div>
    </body>
</html>