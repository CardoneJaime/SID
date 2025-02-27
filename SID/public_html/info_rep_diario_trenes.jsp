<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Trenes</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarTrenes" class="com.cerrejoncoal.sid.controladores.infoDiarioTrenes.ConsultarInfoTrenes"/>
    <c:set target="${consultarTrenes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarTrenes}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:set var="trenesCarbon" value="${consultarTrenes.trenesCarbon}"/>
    <c:set var="trenesSuministro" value="${consultarTrenes.trenesSuministro}"/>
    <c:set var="trenesTrabajo" value="${consultarTrenes.infoTrenesTrabajo}"/>
    <c:set var="trenesAgua" value="${consultarTrenes.infoTrenesAgua}"/>
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>DATOS PARA REPORTE DEL DIA: </b><c:out value="${param.fechaReporte}"/>
            </td>
        </tr>
    </table>
    
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr><td class="spacer1" colspan="2"></td></tr>
        <tr>
            <td valign="top">
                <div class="area_sombreada">
                <table border="0" width="100%">
                    <tr>
                        <td class="titulo1" valign="middle" align="left">
                            TRENES DE TRABAJO
                        </td>
                        <td width="20px" rowspan="2"></td>
                        <td class="titulo1" valign="middle" width="150px" align="left">
                            DIESEL
                        </td>
                    </tr>
                    
                    <tr>
                        <td>
                            <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun" width="100%">
                                <tr>
                                    <th align="center" width="25%">TRENES DESP.</th>
                                    <th align="center" width="25%">BALASTO</th>
                                    <th align="center" width="25%">AGUA CUMUNIDADES</th>
                                    <th align="center" width="25%">OTROS</th>
                                </tr>
                                <tr>
                                    <td align="center">
                                        &nbsp;<fmt:formatNumber type="number" value="${trenesTrabajo.trenes}" pattern="0"/>    
                                    </td>
                                    <td align="center">
                                        &nbsp;<fmt:formatNumber type="number" value="${trenesTrabajo.balasto}" pattern="#,##0"/>
                                    </td>
                                    <td align="center">
                                        &nbsp;<fmt:formatNumber type="number" value="${trenesTrabajo.aguaComunidad}" pattern="#,##0"/>    
                                    </td>
                                    <td align="center">
                                        &nbsp;<fmt:formatNumber type="number" value="${trenesTrabajo.otros}" pattern="#,##0"/>    
                                    </td>
                                </tr>
                            </table>
                            <table border="0" align="left">
                                <td align="center" width="25px">
                                    <a href="#" onclick="iniciarEdicion('<c:out value="${param.fechaReporte}"/>',false)">
                                        <img src="img/editar.png" alt="Editar datos de trenes"/>
                                    </a>
                                </td>
                                <td align="center" width="25px">
                                    <a href="#" onclick="confimarEliminar(false)">
                                        <img src="img/eliminar.png" alt="Eliminar datos de trenes"/>
                                    </a>
                                </td>
                            </table>
                        </td>
                        <td>
                            <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun" width="100%">
                                <tr>
                                    <th align="center">INVETARIO MINA (GI)</th>
                                </tr>
                                <tr>
                                    <td align="center">
                                        &nbsp;<fmt:formatNumber type="number" value="${trenesTrabajo.diesel}" pattern="#,##0"/>        
                                    </td>
                                </tr>
                            </table>
                            <table border="0" align="left">
                                <td align="center" width="25px">
                                    <a href="#" onclick="iniciarEdicion('<c:out value="${param.fechaReporte}"/>',true)">
                                        <img src="img/editar.png" alt="Editar Diesel"/>
                                    </a>
                                </td>
                                <td align="center" width="25px">
                                    <a href="#" onclick="confimarEliminar(true)">
                                        <img src="img/eliminar.png" alt="Eliminar Diesel"/>
                                    </a>
                                </td>
                            </table>
                        </td>
                    </tr>
                </table>
                </div>
            </td>
        </tr>
        <tr><td class="spacer1" colspan="1_5"></td></tr>
        <tr><td class="spacer1" colspan="1_5"></td></tr>
        <tr>
            <td valign="top">
                <div class="area_sombreada">
                <table border="0" width="100%">
                    <tr>
                        <td class="titulo1" valign="middle" align="left">
                            TRENES DE AGUA
                        </td>
                        <td width="20px" rowspan="2"></td>
                        <td class="titulo1" valign="middle" width="150px" align="left">
                            &nbsp;
                        </td>
                    </tr>
                    
                    <tr>
                        <td>
                            <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun" width="100%">
                                <tr>
                                    <th align="center" width="50%">TRENES DESP.</th>
                                    <th align="center" width="50%">AGUA CUMUNIDADES</th>
                                </tr>
                                <tr>
                                    <td align="center">
                                        &nbsp;<fmt:formatNumber type="number" value="${trenesAgua.trenes}" pattern="0"/>    
                                    </td>
                                    <td align="center">
                                        &nbsp;<fmt:formatNumber type="number" value="${trenesAgua.aguaComunidad}" pattern="#,##0"/>    
                                    </td>
                                </tr>
                            </table>
                            <table border="0" align="left">
                                <tr>
                                <td align="center" width="25px">
                                    <a href="#" onclick="iniciarEdicion('<c:out value="${param.fechaReporte}"/>',3)">
                                        <img src="img/editar.png" alt="Editar datos de trenes"/>
                                    </a>
                                </td>
                                <td align="center" width="25px">
                                    <a href="#" onclick="confimarEliminar(3)">
                                        <img src="img/eliminar.png" alt="Eliminar datos de trenes"/>
                                    </a>
                                </td>
                                </tr>
                            </table>
                        </td>
                        <td>&nbsp;</td>
                    </tr>
                </table>
                </div>
            </td>
        </tr>
        <tr><td class="spacer1" colspan="1_5"></td></tr>
        <tr><td class="spacer1" colspan="1_5"></td></tr>
        <tr>
            <td valign="top">
                <table border="0" width="100%">
                    <tr>
                        <td class="titulo1" valign="middle">
                            TRENES DE CARBON
                        </td>
                    </tr>
                </table>
                <c:choose>
                    <c:when test="${consultarTrenes.numTrenesCarbon > 0}">
                        <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun" width="100%">
                            <tr>
                                <th align="center">TRENES DESP.</th>
                                <th align="center">CONSECUTIVO TRENES</th>
                                <th align="center">VAGONES VIEJOS</th>
                                <th align="center">VAGONES NUEVOS</th>
                                <th align="center">TREN PROMEDIO</th>
                                <th align="center">TONELADAS TRANS.</th>
                            </tr>
                            <c:forEach var="aux" items="${trenesCarbon}">
                                <tr>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.trenesDespachados}" pattern="#,##0"/>    
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.consecutivo}" pattern="0"/>    
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.vagonesViejos}" pattern="#,##0"/>    
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.vagonesNuevos}" pattern="#,##0"/>    
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.trenPromedio}" pattern="#,##0"/>    
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.tonsTransportadas}" pattern="#,##0"/>
                                    </td>
                                </tr>
                            </c:forEach>
                        </table>
                    </c:when>
                    <c:otherwise>
                        &nbsp;<span class="no_data">NO SE ENCONTRARON TRENES</span>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
        <tr><td class="spacer1_5" colspan="2"></td></tr>
        <tr>
            <td valign="top">
                <table border="0" width="100%">
                    <tr>
                        <td class="titulo1" valign="middle">
                            TRENES DE SUMINISTRO
                        </td>
                    </tr>
                </table>
                <c:choose>
                    <c:when test="${consultarTrenes.numTrenesSuministro > 0}">
                        <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun" width="100%">
                            <tr>
                                <th align="center">TRENES DESP.</th>
                                <th align="center">DIESEL</th>
                                <th align="center">AGUA</th>
                                <th align="center">NITRATO</th>
                                <th align="center">MICIAS</th>
                                <th align="center">OTROS</th>
                                <th align="center">TOTAL TONELADAS</th>
                                <th align="center">AGUA TRANS.</th>
                                <th align="center">DIESEL TRANS.</th>
                            </tr>
                            <c:forEach var="aux" items="${trenesSuministro}">
                                <tr>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.trenesDespachados}" pattern="0"/>
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.diesel}" pattern="#,##0"/>
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.agua}" pattern="#,##0"/>
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.nitrato}" pattern="#,##0"/>
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.micias}" pattern="#,##0"/>
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.otros}" pattern="#,##0"/>
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.totalTons}" pattern="#,##0"/>
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.aguaTransportada}" pattern="#,##0"/>
                                    </td>
                                    <td align="center">
                                        <fmt:formatNumber type="number" value="${aux.dieselTransportado}" pattern="#,##0"/>
                                    </td>
                                </tr>
                            </c:forEach>
                        </table>
                    </c:when>
                    <c:otherwise>
                        &nbsp;<span class="no_data">NO SE ENCONTRARON TRENES</span>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </table>
    <form id="frmEliminar" action="set_eliminar_rep_diario_trenes.jsp" method="post">
        <input type="hidden" id="fechaReporte" name="fechaReporte" value="<c:out value="${param.fechaReporte}"/>"/>
        <input type="hidden" id="diesel" name="diesel" value="false"/>
        <input type="hidden" id="ind_trenes_agua" name="ind_trenes_agua" value="N"/>
    </form>
    <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1" colspan="3"></td></tr>
        <tr>
            <td width="180px" align="center" valign="middle">
                <jsp:useBean id="consultarUrl" class="com.cerrejoncoal.sid.controladores.ConsultarUrlReporte"/>
                <c:set target="${consultarUrl}" property="conexion" value="${conexion}"/>
                <c:set target="${consultarUrl}" property="nomArchivoBusqueda" value="INFORME DIARIO FERROCARRIL"/>
                <c:set var="url" value="${consultarUrl.urlReporte}"/>
                
                <jsp:useBean id="fecha" class="com.cerrejoncoal.sid.controladores.AdminParametros"/>
                <c:set target="${fecha}" property="fechaMM_DD_YYYY" value="${param.fechaReporte}"/>
                
                <input type="button" value="Reporte Diario" class="boton" style="width:130px"
                       onclick="abrirReporte('<c:out value="${url}${fecha.fechaYYYYMMDD}"/>')" />
            </td>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Actualizar" class="boton" style="width:130px"
                       onclick="consultarTrenes()" />
            </td>
            
        </tr>
    </table>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>