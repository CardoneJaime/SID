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
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="page"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/>
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.ConsultarPlanesPlantas"/>
    <c:set target="${consultarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarPlanes}" property="fechaBusqueda" value="${param.fechaPlan}"/>
    <c:set var="eventos" value="${consultarPlanes.eventosPlantas}"/>
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>PLANES DE EVENTOS PARA EL DIA: </b><c:out value="${param.fechaPlan}"/>
            </td>
        </tr>
    </table>
    
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <table border="0" width="100%">
                     <tr><td class="spacer1" colspan="3"></td></tr>
                    <tr>
                        <td class="titulo1" valign="middle" colspan="3">
                            DOWN TIME
                        </td>
                        <td valign="bottom" width="80px" align="right">
                            <img src="img/add_evento.png" alt="Nuevo evento"/>
                        </td>
                        <td class="titulo1" width="75px" align="left" valign="middle">
                            <a href="#" class="nuevo" onclick="nuevoEvento('<c:out value="${param.fechaPlan}"/>')">Nuevo Evento</a>
                        </td>
                    </tr>
                </table>
                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun" width="100%">
                    <tr>
                        <th align="center" width="170px">Equipo</th>
                        <th align="center" width="80px">Fecha</th>
                        <th align="center" >Evento</th>
                        <th align="center" width="90px">Duraci&oacute;n (Hrs)</th>
                        <th align="center" width="20px">...</th>
                        <th align="center" width="20px">...</th>
                    </tr>
                    <c:forEach var="aux" items="${eventos}">
                        <c:if test="${aux.codTipoEvento=='DT'}">
                            <tr>
                                <td align="left" width="170px"><c:out value="${aux.equipo} - ${aux.desEquipo}"/></td>
                                <td align="center" width="80px"><c:out value="${aux.fecha}"/></td>
                                <td><c:out value="${aux.codEvento} - ${aux.desEvento}"/></td>
                                <td align="center" width="80px"><c:out value="${aux.duracion}"/></td>
                                <td>
                                    <a href="#" onclick="iniciarEdicionEvento('<c:out value="${aux.codEvento}"/>','<c:out value="${aux.equipo}"/>','<c:out value="${aux.fecha}"/>','DT')">
                                        <img src="img/editar.png" alt="Editar Evento <c:out value="${aux.codEvento}"/>"/>
                                    </a>
                                </td>
                                <td>
                                    <a href="#" onclick="confimarEliminarEvento('<c:out value="${aux.codEvento}"/>','<c:out value="${aux.equipo}"/>','<c:out value="${aux.fecha}"/>','DT')">
                                        <img src="img/eliminar.png" alt="Eliminar evento <c:out value="${aux.codEvento}"/>"/>
                                    </a>
                                </td>
                            </tr>
                        </c:if>
                    </c:forEach>
                </table>
            </td>
        </tr>
        <tr><td class="spacer1_5" colspan="2"></td></tr>
        <tr>
            <td valign="top">
                <table border="0" width="100%">
                    <tr>
                        <td class="titulo1" valign="middle" height="25px">
                            LOST PRODUCTION
                        </td>
                    </tr>
                </table>
                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun" width="100%">
                   <tr>
                        <th align="center" width="170px">Equipo</th>
                        <th align="center" width="80px">Fecha</th>
                        <th align="center" >Evento</th>
                        <th align="center" width="90px">Duraci&oacute;n (Hrs)</th>
                        <th align="center" width="20px">...</th>
                        <th align="center" width="20px">...</th>
                    </tr>
                    <c:forEach var="aux" items="${eventos}">
                        <c:if test="${aux.codTipoEvento=='LP'}">
                            <tr>
                                <td align="left" width="170px"><c:out value="${aux.equipo} - ${aux.desEquipo}"/></td>
                                <td align="center" width="80px"><c:out value="${aux.fecha}"/></td>
                                <td><c:out value="${aux.codEvento} - ${aux.desEvento}"/></td>
                                <td align="center" width="80px"><c:out value="${aux.duracion}"/></td>
                                <td>
                                    <a href="#" onclick="iniciarEdicionEvento('<c:out value="${aux.codEvento}"/>','<c:out value="${aux.equipo}"/>','<c:out value="${aux.fecha}"/>','LP')">
                                        <img src="img/editar.png" alt="Editar Evento <c:out value="${aux.codEvento}"/>"/>
                                    </a>
                                </td>
                                <td>
                                    <a href="#" onclick="confimarEliminarEvento('<c:out value="${aux.codEvento}"/>','<c:out value="${aux.equipo}"/>','<c:out value="${aux.fecha}"/>','LP')">
                                        <img src="img/eliminar.png" alt="Eliminar evento <c:out value="${aux.codEvento}"/>"/>
                                    </a>
                                </td>
                            </tr>
                        </c:if>
                    </c:forEach>
                </table>
            </td>
        </tr>
    
    </table>
    <form id="frmEliminarEvento" action="set_eliminar_evento_plantas.jsp" method="post">
        <input type="hidden" id="codEvento" name="codEvento" value=""/>
        <input type="hidden" id="equipo" name="equipo" value=""/>
        <input type="hidden" id="codTipoEvento" name="codTipoEvento" value=""/>
        <input type="hidden" id="fechaPlan" name="fechaPlan" value="<c:out value="${param.fechaPlan}"/>"/>
    </form>
    <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1" colspan="3"></td></tr>
        <tr>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Actualizar" class="boton" style="width:130px"
                       onclick="consultarEventos()" />
            </td>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Ver Log" class="boton" style="width:130px"
                       onclick="consultarLogEventos()" />
            </td>
        </tr>
    </table>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>