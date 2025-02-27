<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Planes Plantas</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    
    <jsp:useBean id="eliminarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.EliminarPlanesPlantas"/>
    <c:set target="${eliminarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${eliminarPlanes}" property="codEventoEliminar" value="${param.codEvento}"/>
    <c:set target="${eliminarPlanes}" property="equipoEliminar" value="${param.equipo}"/>
    <c:set target="${eliminarPlanes}" property="fechaEliminar" value="${param.fechaPlan}"/>
    <c:set target="${eliminarPlanes}" property="codTipoEventoEliminar" value="${param.codTipoEvento}"/>
    <c:set target="${eliminarPlanes}" property="usrElimina" value="${sessionScope.usuario}"/>
    
    <c:set target="${eliminarPlanes}" property="eliminarEvento" value="true"/>
        
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td>
                <c:choose>
                    <c:when test="${eliminarPlanes.numPlanesEliminados > 0}">
                        <div class="msj_endosado">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>SE HA ELIMINADO CORRECTAMENTE EL EVENTO: </b>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td height="30px" valign="middle">
                                        Cod Evento: <c:out value="${param.codEvento}"/><br/>
                                        Cod Equipo: <c:out value="${param.equipo}"/>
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
                                        <b>NO FUE POSIBLE ELIMINAR EL EVENTO</b>
                                    </td>
                                </tr>
                                <c:if test="${(not empty eliminarPlanes.msjError)&&(eliminarPlanes.msjError!='')}">
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${eliminarPlanes.msjError}"/></td>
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