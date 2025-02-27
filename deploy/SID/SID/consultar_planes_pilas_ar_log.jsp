<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
<c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
<c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
<c:set target="${conexion}" property="nombreDb" value="DBSID" />
<c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>

<%response.setHeader("Cache-Control","no-cache");%>
<%response.setHeader("Pragma","no-cache");%>
<%response.setDateHeader("Expires",-1);%>

<jsp:useBean id="consultarPilas" class="com.cerrejoncoal.sid.controladores.planesMDC.ConsultarPlanesPilasAR"/>
<c:set target="${consultarPilas}" property="conexion" value="${conexion}"/>
<c:set target="${consultarPilas}" property="fechaDesde" value="${param.fechaDesde}"/>
<c:set target="${consultarPilas}" property="fechaHasta" value="${param.fechaHasta}"/>
<c:set var="logs" value="${consultarPilas.logPlanes}"/>
<c:set var="numConsultados" value="${consultarPilas.numConsultados}"/>
<table border="0" class="msj_info">
    <tr>
        <td valign="top" height="20px">
            <span class="info_small">DATOS ENTRE <b><c:out value="${param.fechaDesde}"/></b> - <b><c:out value="${param.fechaHasta}"/></b></span>
        </td>
    </tr>
</table>
<br/>
<table border="0" cellpadding="0" cellspacing="0" width="100%">
    <tr>
        <td valign="top">
            <c:choose>
                <c:when test="${numConsultados > 0}">
                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun_small" width="100%">
                        <tr>
                            <th align="center">PILA</th>
                            <th align="center">BUQUE</th>
                            <th align="center">DESCRIPCION</th>
                            <th align="center">USUARIO</th>
                            <th align="center">FEC. HISTORIAL</th>
                        </tr>
                        <c:forEach var="log" items="${logs}">
                            <tr>
                                <td align="center"><c:out value="${log['pila']}"/></td>
                                <td align="center"><c:out value="${log['buque']}"/></td>
                                <td align="left"><c:out value="${log['des_log']}"/></td>
                                <td align="center"><c:out value="${log['usuario']}"/></td>
                                <td align="center"><c:out value="${log['fec_log']}"/></td>
                            </tr>
                        </c:forEach>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="sutil" style="padding:20px 0 20px 0;text-align:center">NO SE HAN REGISTRADO ACTIVIDADES EN EL HISTORIAL</div>
                </c:otherwise>
            </c:choose>
        </td>
    </tr>
</table>
<c:set  target="${conexion}" property="cerrarConexion" value="true" />