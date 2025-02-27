<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Buques Programados</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="page"/>
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <%--<c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>--%>
    <c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarBuques" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarProgramacionBuques"/>
    <c:set target="${consultarBuques}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarBuques}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:set var="buques" value="${consultarBuques.buquesProgramados}"/>
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>DATOS PARA EL DIA: </b><c:out value="${param.fechaReporte}"/>
            </td>
        </tr>
    </table>
    <br/>
    <table border="0" width="100%" style="border-collapse:collapse">
        <tr>
            <td valign="middle" height="30">&nbsp;</td>
            <td align="right" id="imgNuevo" width="60">
                <img src="img/add_evento.png" alt="Nuevo buque"/>
            </td>
            <td id="nuevoBuque" width="80">
                <a href="#" class="nuevo" onclick="limpiarConsultaSlate();mostrarNuevo(true);">Nuevo Buque</a>
            </td>
        </tr>
    </table>
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun_small" width="100%">
                    <tr>
                        <th align="center">BUQUE</th>
                        <th align="center" width="60px">NRO SLATE</th>
                        <th align="center" width="60px">R. CARGUE</th>
                        <th align="center" width="60px">LLEGADA</th>
                        <th align="center" width="60px">INICIO<br/>CARGUE</th>
                        <th align="center" width="60px">FIN<br/>CARGUE</th>
                        <th align="center">ESTADO</th>
                        <th align="center" width="60px">T. CARBON</th>
                        <th align="center">ORDEN</th>
                        <th align="center" width="20px">...</th>
                        <th align="center" width="20px">...</th>
                    </tr>
                    <c:forEach var="aux" items="${buques}">
                        <tr>
                            <td align="center">
                                <c:out value="${aux.nombreBuque}"/>
                            </td>
                            <td align="center">
                                <c:out value="${aux.numSlate}"/>    
                            </td>
                            <td align="center">
                                <fmt:formatNumber type="number" value="${aux.rataCargue}" pattern="#,##0"/>    
                            </td>
                            <td align="center">
                                <c:out value="${aux.fechaLlegada}"/>
                            </td>
                            <td align="center">
                                <c:out value="${aux.fechaIniCarguePlan} ${aux.horaIniCarguePlan}"/>
                            </td>
                            <td align="center">
                                <c:out value="${aux.fechaFin}"/>
                            </td>
                            <td align="center">
                                <c:out value="${aux.estado}"/>
                            </td>
                            <td align="center">
                                <c:out value="${aux.tipoCarbon}"/>
                            </td>
                            <td align="center">
                                <c:out value="${aux.ordenCargue}"/>
                            </td>
                            <td>
                                <a href="#" onclick="iniciarEdicion('<c:out value="${param.fechaReporte}"/>','<c:out value="${aux.numSlate}"/>')">
                                    <img src="img/editar.png" alt="Editar Buque <c:out value="${aux.numSlate}"/>"/>
                                </a>
                            </td>
                            <td>
                                <a href="#" onclick="confimarEliminar('<c:out value="${aux.numSlate}"/>','<c:out value="${aux.nombreBuque}"/>','<c:out value="${param.fechaReporte}"/>')">
                                    <img src="img/eliminar.png" alt="Eliminar Buque <c:out value="${aux.numSlate}"/>"/>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </td>
        </tr>
    </table>
    <form id="frmEliminar" action="set_eliminar_rep_diario_trenes.jsp" method="post">
        <input type="hidden" id="fechaReporte" name="fechaReporte" value="<c:out value="${param.fechaReporte}"/>"/>
        <input type="hidden" id="codSlate" name="codSlate" value=""/>
    </form>
    <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1" colspan="3"></td></tr>
        <tr>
            <td width="180px" align="center" valign="middle">
                <jsp:useBean id="consultarUrl" class="com.cerrejoncoal.sid.controladores.ConsultarUrlReporte"/>
                <c:set target="${consultarUrl}" property="conexion" value="${conexion}"/>
                <c:set target="${consultarUrl}" property="nomArchivoBusqueda" value="INFORME DIARIO DESCARGUE"/>
                <c:set var="url" value="${consultarUrl.urlReporte}"/>
                <input type="button" value="Descargue Trenes" class="boton" style="width:130px"
                       onclick="abrirReporte('<c:out value="${url}"/>')" />
            </td>
            <td width="180px" align="center" valign="middle">
                
                <c:set target="${consultarUrl}" property="nomArchivoBusqueda" value="INFORME DIARIO DE PUERTO"/>
                <c:set var="url" value="${consultarUrl.urlReporte}"/>
                
                <jsp:useBean id="fecha" class="com.cerrejoncoal.sid.controladores.AdminParametros"/>
                <c:set target="${fecha}" property="fechaMM_DD_YYYY" value="${param.fechaReporte}"/>
                
                <input type="button" value="Reporte Diario" class="boton" style="width:130px"
                       onclick="abrirReporte('<c:out value="${url}"/>')" />
            </td>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Actualizar" class="boton" style="width:130px"
                       onclick="consultarBuques()" />
            </td>
        </tr>
    </table>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>