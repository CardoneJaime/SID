<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Consulta de Slate</title>
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/>
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <jsp:useBean id="consultar" class="com.cerrejoncoal.sid.controladores.trenesExcepcion.ConsultarTrenesExcepcion"/>
    <c:set target="${consultar}" property="conexion" value="${conexion}" />
    <c:set target="${consultar}" property="trenBusqueda" value="${param.nro_tren}" />
    <c:set target="${consultar}" property="fechaDesde" value="${param.fecSalida}" />
    <c:set target="${consultar}" property="fechaHasta" value="${param.fecSalidaH}" />
    <c:set var="trenesC" value="${consultar.trenesCarboneros}"/>
    <c:set var="numTrenesC" value="${consultar.numConsultados}"/>
    <c:set var="trenesS" value="${consultar.trenesSuministro}"/>
    <c:set var="numTrenesS" value="${consultar.numConsultados}"/>
    
    <form id="frm_add_trenes" action="set_nuevo_trenes_excepcion.jsp" method="post">
        <b>Trenes encontrados (<c:out value="${numTrenesC + numTrenesS}"/>)</b>
        <div class="contenido_scroll" style="max-height:200px;margin-top:5px">
            <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun_small" width="97.5%">
                <tr>
                    <th align="center">TREN</th>
                    <th align="center">FEC. SALIDA</th>
                    <th align="center">VAGONES</th>
                    <th align="center">TONELADAS</th>
                    <th align="center">TIPO</th>
                    <th align="center">COMENTARIOS</th>
                    <th align="center" width="80px">EXCEPCION?</th>
                </tr>
                <c:forEach var="aux" items="${trenesC}" varStatus="i">
                    <tr id="fila_${i.index}">
                        <td align="center">
                            <c:out value="${aux['cod_tren']}"/>
                            <input type="hidden" id="tren_${i.index}"
                                   name="tren_${i.index}"
                                   value="${aux['cod_tren']}"/>
                        </td>
                        <td align="center"><c:out value="${aux['fec_salida']}"/></td>
                        <td align="center"><c:out value="${aux['vagones']}"/></td>
                        <td align="center"><c:out value="${aux['can_toneladas']}"/></td>
                        <td align="center"><c:out value="${aux['tipo']}"/></td>
                        <td align="center">
                            <c:choose>
                                <c:when test="${empty aux['comentarios']}">
                                    <input type="text" id="com_ind_excepcion_${i.index}" name="com_ind_excepcion_${i.index}" 
                                           class="tabla_kpi_text_l"/>
                                </c:when>
                                <c:otherwise><span><c:out value="${aux['comentarios']}"/></span></c:otherwise>
                            </c:choose>
                        </td>
                        <td align="center">
                            <c:choose>
                                <c:when test="${empty aux['excepcion']}">
                                    <input type="checkbox" id="ind_excepcion_${i.index}" name="ind_excepcion_${i.index}" value="${aux['cod_tren']}"/>
                                </c:when>
                                <c:otherwise><span>S</span></c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
                <c:forEach var="aux" items="${trenesS}" varStatus="i">
                    <tr id="fila_${i.index}">
                        <td align="center">
                            <c:out value="${aux['cod_tren']}"/>
                            <input type="hidden" id="tren_${i.index}"
                                   name="tren_${i.index}"
                                   value="${aux['cod_tren']}"/>
                        </td>
                        <td align="center"><c:out value="${aux['fec_salida']}"/></td>
                        <td align="center"><c:out value="${aux['vagones']}"/></td>
                        <td align="center"><c:out value="${aux['can_toneladas']}"/></td>
                        <td align="center"><c:out value="${aux['tipo']}"/></td>
                        <td align="center">
                            <c:choose>
                                <c:when test="${empty aux['comentarios']}">
                                    <input type="text" id="com_ind_excepcion_${i.index}" name="com_ind_excepcion_${i.index}" 
                                           class="tabla_kpi_text_l"/>
                                </c:when>
                                <c:otherwise><span><c:out value="${aux['comentarios']}"/></span></c:otherwise>
                            </c:choose>
                        </td>
                        <td align="center">
                            <c:choose>
                                <c:when test="${empty aux['excepcion']}">
                                    <input type="checkbox" id="ind_excepcion_${i.index}" name="ind_excepcion_${i.index}" value="${aux['cod_tren']}"/>
                                </c:when>
                                <c:otherwise><span>S</span></c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </div>
        <div style="text-align:center;padding:10px;">
            <input type="button" id="buscarTren" value="Registrar Trenes" class="boton2" style="width:120px" onclick="validar()"/>
        </div>
    </form>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>