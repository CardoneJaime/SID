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
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/>
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/>
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarBuques" class="com.cerrejoncoal.sid.controladores.buquesSuministro.ConsultarProgramacionBuques"/>
    <c:set target="${consultarBuques}" property="conexion" value="${conexion}"/>
    <c:choose>
        <c:when test="${param.otros == 'S'}">
            <c:set target="${consultarBuques}" property="condiciones" value=" AND IND_BUQUE = 'OTROS'"/>
        </c:when>
        <c:otherwise>
            <c:set target="${consultarBuques}" property="condiciones" value=" AND IND_BUQUE = 'SUMINISTRO'"/>
        </c:otherwise>
    </c:choose>
    <c:set target="${consultarBuques}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:set target="${consultarBuques}" property="fechaBusquedaHasta" value="${param.fechaReporteH}"/>
    <c:set var="buques" value="${consultarBuques.buquesProgramados}"/>
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>DATOS PARA EL DIA: </b><c:out value="${param.fechaReporte}"/> <b>HASTA</b> <c:out value="${param.fechaReporteH}"/>
            </td>
        </tr>
    </table>
    <br/>
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun_small" width="100%">
                    <tr>
                        <th align="center">BUQUE</th>
                        <th align="center" width="60px">SLATE</th>
                        <th align="center" width="60px">LLEGADA</th>
                        <c:if test="${empty param.otros}">
                            <th align="center" width="60px">INICIO<br/>DESCARGUE</th>
                            <th align="center" width="60px">FIN<br/>DESCARGUE</th>
                        </c:if>
                        <th align="center" width="60px">SALIDA</th>
                        <th align="center">ESTADO</th>
                        <th align="center">TIPO</th>
                        <th align="center" width="20px">...</th>
                        <th align="center" width="20px">...</th>
                    </tr>
                    <c:forEach var="aux" items="${buques}">
                        <tr>
                            <td align="center">
                                <c:out value="${aux.nomBuque}"/>    
                            </td>
                            <td align="center">
                                <c:out value="${aux.slate}"/>    
                            </td>
                            <td align="center">
                                <c:out value="${aux.fecLlegada} ${aux.horLlegada}"/>
                            </td>
                            <c:if test="${empty param.otros}">
                                <td align="center">
                                    <c:out value="${aux.fecIniDescargue} ${aux.horIniDescargue}"/>
                                </td>
                                <td align="center">
                                    <c:out value="${aux.fecFinDescargue} ${aux.horFinDescargue}"/>
                                </td>
                            </c:if>
                            <td align="center">
                                <c:out value="${aux.fecSalidaBuque} ${aux.horSalidaBuque}"/>
                            </td>
                            <td align="center">
                                <span title='<c:out value="${aux.desEstado}"/>'>
                                    <c:out value="${aux.estado}"/>
                                </span>
                            </td>
                            <td align="center">
                                <c:out value="${aux.tipo}"/>
                            </td>
                            <c:choose>
                                <c:when test="${param.otros == 'S'}">
                                    <td>
                                        <a href="#" onclick="iniciarEdicionOtros('<c:out value="${param.fechaReporte}"/>','<c:out value="${param.fechaReporteH}"/>','<c:out value="${aux.slate}"/>')">
                                            <img src="img/editar.png" alt="Editar Buque <c:out value="${aux.slate}"/>"/>
                                        </a>
                                    </td>
                                    <td>
                                        <a href="#" onclick="confimarEliminarOtros('<c:out value="${aux.slate}"/>','<c:out value="${aux.nomBuque}"/>','<c:out value="${param.fechaReporte}"/>')">
                                            <img src="img/eliminar.png" alt="Eliminar Buque <c:out value="${aux.slate}"/>"/>
                                        </a>
                                    </td>
                                </c:when>
                                <c:otherwise>
                                    <td>
                                        <a href="#" onclick="iniciarEdicion('<c:out value="${param.fechaReporte}"/>','<c:out value="${param.fechaReporteH}"/>','<c:out value="${aux.slate}"/>')">
                                            <img src="img/editar.png" alt="Editar Buque <c:out value="${aux.slate}"/>"/>
                                        </a>
                                    </td>
                                    <td>
                                        <a href="#" onclick="confimarEliminar('<c:out value="${aux.slate}"/>','<c:out value="${aux.nomBuque}"/>','<c:out value="${param.fechaReporte}"/>')">
                                            <img src="img/eliminar.png" alt="Eliminar Buque <c:out value="${aux.slate}"/>"/>
                                        </a>
                                    </td>
                                </c:otherwise>
                            </c:choose>
                            
                        </tr>
                    </c:forEach>
                </table>
            </td>
        </tr>
    </table>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>