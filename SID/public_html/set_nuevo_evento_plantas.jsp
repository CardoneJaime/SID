<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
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
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <jsp:useBean id="consultarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.ConsultarPlanesPlantas"/>
    <c:set target="${consultarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarPlanes}" property="codEventoBusqueda" value="${param.codEvento}"/>
    <c:set target="${consultarPlanes}" property="equipoBusqueda" value="${param.equipo}"/>
    <c:set target="${consultarPlanes}" property="fechaBusqueda" value="${param.fechaPlan}"/>
    <c:set target="${consultarPlanes}" property="codTipoEventoBusqueda" value="${param.codTipoEvento}"/>
    <c:set var="evento" value="${consultarPlanes.eventoPlanta}"/>
    
    <c:if test="${empty evento}">    
        <jsp:useBean id="insertarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.InsertarPlanesPlantas"/>
        <c:set target="${insertarPlanes}" property="conexion" value="${conexion}"/>
        <c:set target="${insertarPlanes}" property="nuevoCodEvento" value="${param.codEvento}"/>
        <c:set target="${insertarPlanes}" property="nuevoEquipo" value="${param.equipo}"/>
        <c:set target="${insertarPlanes}" property="nuevoFecha" value="${param.fechaPlan}"/>
        <c:set target="${insertarPlanes}" property="nuevoCodTipoEvento" value="${param.codTipoEvento}"/>
        
        <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.duracion}"/>
        <c:set target="${insertarPlanes}" property="usrDigitador" value="${sessionScope.usuario}"/>
        <c:set target="${insertarPlanes}" property="insertarEvento" value="true"/>
    </c:if>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
                    
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td>
                <c:choose>
                    <c:when test="${not empty evento}">
                        <div class="msj_alert">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>YA EXISTE EL EVENTO PARA LA FECHA Y EQUIPO.</b>
                                    </td>
                                </tr>
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>Fecha Plan:</b> <c:out value="${param.fechaPlan}"/><br/>
                                        <b>Evento:</b> <c:out value="${evento.codEvento} - ${evento.desEvento}"/><br/>
                                        <b>Equipo:</b> <c:out value="${evento.equipo} - ${evento.desEquipo}"/><br/>
                                        <b>Duraci&oacute;n:</b> <c:out value="${evento.duracion}"/> Hrs.
                                    </td>
                                </tr>                                
                            </table>
                        </div>
                    </c:when>
                    <c:when test="${insertarPlanes.numPlanesInsertados > 0}">
                        <div class="msj_endosado">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>SE HA REGISTRADO CORRECTAMENTE EL EVENTO: </b>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td height="30px" valign="middle">
                                        Cod Evento: <c:out value="${param.codEvento}"/><br/>
                                        Cod Equipo: <c:out value="${param.equipo}"/>
                                        Duraci&oacute;n: <c:out value="${param.duracion}"/> Hrs.
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="msj_alert">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>NO FUE POSIBLE REGISTRAR EL EVENTO</b>
                                    </td>
                                </tr>
                                <c:if test="${(not empty insertarPlanes.msjError)&&(insertarPlanes.msjError!='')}">
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${insertarPlanes.msjError}"/></td>
                                    </tr>
                                </c:if>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
        <tr>
            <td>
                <table border="0" align="center">
                    <tr><td class="spacer1_5" colspan="2"></td></tr>
                    <tr>
                        <td align="center" width="150px">
                            <input type="button" value="Nuevo Evento" style="width:120px" 
                                   class="boton" onclick="nuevoEvento('<c:out value="${param.fechaPlan}"/>')"/>
                        </td>
                        <td align="center" width="150px">
                            <input type="button" value="Volver al Listado" style="width:120px" class="boton"
                                   onclick="consultarEventos()" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
   
  </body>    
</html>