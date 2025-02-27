<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>

<%response.setHeader("Cache-Control","no-cache");%>
<%response.setHeader("Pragma","no-cache");%>
<%response.setDateHeader("Expires",-1);%>

<jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
<c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
<c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
<c:if test="${not empty sessionScope.conexion}">
    <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
</c:if><c:set target="${conexion}" property="conectar" value="true"/>
<jsp:useBean id="consultarDemoras" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarDemorasEsperas"/>
<c:set target="${consultarDemoras}" property="conexion" value="${conexion}"/>
<c:set target="${consultarDemoras}" property="fechaBusqueda" value="${param.diasAntes}"/>
<c:set target="${consultarDemoras}" property="codigoEquipoBusqueda" value="${param.locomotoras}"/>
<c:set var="vagones" value="${consultarDemoras.paretoVagones}"/>
<c:set var="numVagones" value="${consultarDemoras.numConsultados}"/>

<table border="0" cellpadding="0" cellspacing="0" width="100%">
    <tr>
        <td valign="top">
            <c:choose>
                <c:when test="${numVagones > 0}">
                    <table class="tabla_listado" cellspacing="1" cellpadding="0" width="30%">
                        <thead></thead>
                        <tfoot></tfoot>
                        <tbody>
                            <tr>
                                <th width="50%" height="20px">Vagon</th>
                                <th>Nro Eventos</th>
                            </tr>
                            <c:forEach var="vagon" items="${vagones}" varStatus="i">
                                <tr>
                                    <td align="center"><c:out value="${vagon['nro_vagon']}"/></td>
                                    <td align="center"><c:out value="${vagon['num_eventos']}"/></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="no_vagones">NO SE HAN REGISTRADO VAGONES PARA EL DIA <c:out value="${param.fechaBusqueda}"/></div>
                </c:otherwise>
            </c:choose>
        </td>
    </tr>
</table>
<c:set  target="${conexion}" property="cerrarConexion" value="true" />
  