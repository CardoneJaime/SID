<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Indicadores Diarios</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="5" />
    
    <c:if test="${empty sessionScope.usuario}"> <c:set  target="${conexion}" property="cerrarConexion" value="true" /> <c:redirect url="msj.jsp"> <c:param name="caso" value="NO_IDENTIFICADO"/> </c:redirect> </c:if> <c:if test="${sesion.usuarioActividad == false}">
        <c:set  target="${conexion}" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="NO_AUTORIZADO"/>
        </c:redirect>
    </c:if>
    
    <c:if test="${sesion.actividadActiva == false}">
        <c:set  target="${conexion}" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="ACT_INACTIVA"/>
        </c:redirect>
    </c:if>
    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    <c:set var="auxMenu" value="${menu.htmlMenu}" />
    
    <jsp:useBean id="validarDB" class="com.cerrejoncoal.sid.controladores.ValidarDBLinks"/>
    <c:set target="${validarDB}" property="conexion" value="${conexion}"/>
    <c:set var="dblinks" value="${validarDB.dblinks}"/>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    <div class="cab_marco">
        <table>
            <tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr>
        </table>
    </div>
    <div class="marco_principal">
        <table border="0" cellpadding="0" cellspacing="0" width="100%" >
            <tr>
                <td>
                    <c:out value="${auxMenu}" escapeXml="false"/>
                </td>
            </tr>
            <tr><td class="spacer1"></td></tr>
        </table>
        
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <c:forEach var="aux" items="${dblinks}">
            <c:choose>
                <c:when test="${aux.validado}">
                    <c:set var="auxClase" value="msj_endosado"/>
                </c:when>
                <c:otherwise>
                    <c:set var="auxClase" value="msj_alert"/>
                </c:otherwise>
            </c:choose>
            <tr>
                <td>
                    <table border="0" cellpadding="0" cellspacing="0" width="100%" 
                           class="<c:out value="${auxClase}"/>">
                        <tr>
                            <td align="left">
                                <b><c:out value="${aux.nomDBLink}"/></b><br/>
                                <c:out value="${aux.desDBLink}"/><br/>
                                <c:if test="${aux.validado==false}">
                                    <span class="aviso_error">
                                        <b>Error:</b><c:out value="${aux.errorValidacion}"/>
                                    </span>
                                </c:if>
                            </td>
                            <td width="50px" align="center">
                                <c:choose>
                                    <c:when test="${aux.validado}">
                                        <img src="img/dblink_ok.png" alt="Validado"/>
                                    </c:when>
                                    <c:otherwise>
                                        <img src="img/dblink_error.png" alt="DBLink Invalido"/>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
        </c:forEach>
        </table>
    </div>
    <div class="pie_marco">
    </div>
  </body>
</html>