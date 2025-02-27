<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Notificación</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/>
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}">
    <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
    </c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    
    <div class="cab_marco">
        <table>
            <tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr>
        </table>
    </div>
    <div class="marco_principal">
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr>
                <td>
                    <c:out value="${menu.htmlMenu}" escapeXml="false"/> 
                    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <table class="fecha_kpi" border="0" cellpadding="0" 
                           cellspacing="0" align="center">
                        <tr>
                            <td align="center" colspan="2">
                                <c:out value="${fecha.fechaKpi}"/>
                            </td>
                        </tr>
                        <tr class="info_small">
                            <td width="50%" >Periodo: <c:out value="${fecha.periodoKpi}"/></td>
                            <td>D&iacute;as Periodo: <c:out value="${fecha.nroDiasPeriodo}"/></td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <c:choose>
                        <c:when test="${param.caso == 'NO_IDENTIFICADO'}">
                            <c:set var="msj" value="NO SE HA IDENTIFICADO EL USUARIO DE RED"/>
                        </c:when>
                        <c:when test="${param.caso == 'NO_AUTORIZADO'}">
                            <c:set var="msj" value="NO SE ENCUENTRA AUTORIZADO PARA REALIZAR ESTA ACTIVIDAD"/>
                        </c:when>
                        <c:when test="${param.caso == 'ACT_INACTIVA'}">
                            <c:set var="msj" value="ESTA ACTIVIDAD SE ENCUENTRA DESHABILITADA"/>
                        </c:when>
                        <c:when test="${param.caso == 'NO_ACTIVIDAD'}">
                            <c:set var="msj" value="NO SE HA IDENTIFICADO EL CODIGO DE LA ACTIVIDAD"/>
                        </c:when>
                    </c:choose>
                    <table id="infoKpi" class="msj_alert" width="100%" cellpadding="2">    
                        <tr>
                            <td valign="middle" height="20px">
                                <b><c:out value="${msj}"/></b><br/>
                            </td>                                                
                        </tr>
                        <tr>
                            <td>CONTACTE AL ADMINISTRADOR.</td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">
    </div>
  </body>
</html>