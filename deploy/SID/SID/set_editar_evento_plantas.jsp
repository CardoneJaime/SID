<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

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
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <jsp:useBean id="editarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.EditarPlanesPlantas"/>
    <c:set target="${editarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${editarPlanes}" property="codEventoEdicion" value="${param.codEvento}"/>
    <c:set target="${editarPlanes}" property="equipoEdicion" value="${param.equipo}"/>
    <c:set target="${editarPlanes}" property="fechaEdicion" value="${param.fechaPlan}"/>
    <c:set target="${editarPlanes}" property="codTipoEventoEdicion" value="${param.codTipoEvento}"/>
    
    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.duracion}"/>
        <c:set target="${editarPlanes}" property="usrEdicion" value="${sessionScope.usuario}"/>
    <c:set target="${editarPlanes}" property="editarEvento" value="true"/>
        
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
     
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td>
                <c:choose>
                    <c:when test="${editarPlanes.numPlanesEditados > 0}">
                        <div class="msj_endosado">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>SE HA ACTUALIZADO LA DURACION DEL EVENTO: </b>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td height="30px" valign="middle">
                                        Cod Evento: <c:out value="${param.codEvento}"/><br/>
                                        Cod Equipo: <c:out value="${param.equipo}"/>
                                        Actualizado a: <c:out value="${param.duracion}"/> Hrs.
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
                                        <b>NO FUE POSIBLE REALIZAR LA EDICION</b>
                                    </td>
                                </tr>
                                <c:if test="${(not empty editarPlanes.msjError)&&(editarPlanes.msjError!='')}">
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${editarPlanes.msjError}"/></td>
                                    </tr>
                                </c:if>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
                
                <table border="0" cellpadding="0" cellspacing="0" align="center">
                    <tr><td class="spacer1" colspan="3"></td></tr>
                    <tr>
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