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
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/>
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.ConsultarPlanesPlantas"/>
    <c:set target="${consultarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarPlanes}" property="codEventoBusqueda" value="${param.codEvento}"/>
    <c:set target="${consultarPlanes}" property="equipoBusqueda" value="${param.equipo}"/>
    <c:set target="${consultarPlanes}" property="fechaBusqueda" value="${param.fechaPlan}"/>
    <c:set target="${consultarPlanes}" property="codTipoEventoBusqueda" value="${param.codTipoEvento}"/>
    <c:set var="evento" value="${consultarPlanes.eventoPlanta}"/>
    
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>PLANES DE PLANTAS PARA EL DIA: </b><c:out value="${param.fechaPlan}"/>
            </td>
        </tr>
    </table>
    <form action="set_editar_evento_plantas.jsp" id="frm_editar" method="post">
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr><td class="spacer1_5" colspan="2"></td></tr>
        <tr>
            <td align="center" valign="top" height="150px">
                <div class="titulo1">EDICION DE EVENTO</div>
                <table border="0" cellpadding="0" cellspacing="4">
                    <tr><td class="spacer1_5" colspan="3"></td></tr>
                    <tr>
                        <th width="260px" align="right">
                            Tipo Evento :
                        </th>
                        <td align="left" colspan="2">
                            <c:out value="${evento.desTipoEvento}"/>
                            <input type="hidden" id="codTipoEvento" name="codTipoEvento" 
                                   value="<c:out value="${evento.codTipoEvento}"/>"/>
                        </td>
                    </tr>
                    <tr>
                        <th align="right">
                            Equipo :
                        </th>
                        <td align="left" colspan="2">
                            <c:out value="${evento.equipo} - ${evento.desEquipo}"/>
                            <input type="hidden" id="equipo" name="equipo" 
                                   value="<c:out value="${evento.equipo}"/>"/>
                        </td>
                    </tr>
                    <tr>
                        <th align="right">
                            Evento :
                        </th>
                        <td align="left" colspan="2">
                            <c:out value="${evento.codEvento} - ${evento.desEvento}"/>
                            <input type="hidden" id="codEvento" name="codEvento" 
                                   value="<c:out value="${evento.codEvento}"/>"/>
                        </td>
                    </tr>
                    <tr id="valDuracion">
                        <th  align="right">
                            Duraci&oacute;n :
                        </th>
                        <td width="50px" align="left">
                            <input type="text" id="duracion" name="duracion" 
                                   value="<c:out value="${evento.duracion}"/>" class="tabla_kpi_text_r"/>
                        </td>
                        <td width="200px" align="left">
                            <span class="textfieldRequiredMsg">Falta duraci&oacute;n del evento</span>
                            <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                        </td>
                    </tr>
                </table>
                <script type="text/javascript">
                    valDuracion = new Spry.Widget.ValidationTextField("valDuracion", "real", {isRequired:true});
                </script>
            </td>
        </tr>
        <tr><td class="spacer1_5"></td></tr>
        <tr>
            <td>
                <table border="0" align="center">
                    <tr>
                        <td align="center" width="150px">
                            <input type="hidden" id="fechaPlan" name="fechaPlan" 
                                   value="<c:out value="${param.fechaPlan}"/>"/>
                            <input type="button" value="Editar Planes" style="width:120px" 
                                   class="boton" onclick="editarEvento('<c:out value="${param.codEvento}"/>','<c:out value="${param.equipo}"/>','<c:out value="${param.fechaPlan}"/>','<c:out value="${param.codTipoEvento}"/>')"/>
                        </td>
                        <td align="center" width="150px">
                            <input type="button" value="Cancelar Edici&oacute;n" style="width:120px" class="boton"
                                   onclick="consultarEventos()" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        
        </table>
    </form>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>