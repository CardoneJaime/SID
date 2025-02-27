<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<%response.setHeader("Cache-Control","no-cache");%>
<%response.setHeader("Pragma","no-cache");%>
<%response.setDateHeader("Expires",-1);%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
  
<jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
<c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
<c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
<c:set target="${conexion}" property="nombreDb" value="DBSID" />
<c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>

<jsp:useBean id="consultarPilas" class="com.cerrejoncoal.sid.controladores.planesMDC.ConsultarPlanesPilasAR"/>
<c:set target="${consultarPilas}" property="conexion" value="${conexion}"/>
<c:set target="${consultarPilas}" property="fechaDesde" value="${param.fechaDesde}"/>
<c:set target="${consultarPilas}" property="fechaHasta" value="${param.fechaHasta}"/>
<c:set var="planes" value="${consultarPilas.planesVsReal}"/>
<c:set var="numConsultados" value="${consultarPilas.numConsultados}"/>
<table border="0" class="msj_info">
    <tr>
        <td valign="top" height="20px">
            <span class="info_small">DATOS ENTRE <b><c:out value="${param.fechaDesde}"/></b> -  <b><c:out value="${param.fechaHasta}"/></b></span>
            <c:if test="${numConsultados>0}"><br/><br/>
                <span class="info_small">ULT. ACTUALIZACION: <b id="usr_ult_act">-</b> EL DIA <b id="fec_ult_act">-</b>. <a href="#" onclick="consultarPlanesPilasArLog();">VER HISTORIAL DE EDICION</a></span>
            </c:if>
        </td>
    </tr>
</table>
<br/>
<table border="0" cellpadding="0" cellspacing="0" width="100%">
    <tr>
        <td valign="top">
            <c:choose>
                <c:when test="${numConsultados > 0}">
                    <div class="borde_scroll" style="max-width:715px;border-left-style:none !important;">
                        <table border="0" cellpadding="0" cellspacing="1" class="tablesorter" width="100%">
                            <thead>
                                <tr>
                                    <th align="center">FEC. PLAN</th>
                                    <th align="center">PILA</th>
                                    <th align="center">TIPO</th>
                                    <th align="center">ANTIGUEDAD</th>
                                    <th align="center">INV. INICIAL</th>
                                    <th align="center">BUQUE</th>
                                    <th align="center">PLAN</th>
                                    <th align="center">REAL</th>
                                    <th align="center">...</th>
                                    <th align="center">...</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="plan" items="${planes}" varStatus="i">
                                    <tr>
                                        <td align="center"><c:out value="${plan['fec_plan']}"/></td>
                                        <td align="center"><c:out value="${plan['pila']}"/></td>
                                        <td align="center"><c:out value="${plan['producto']}"/></td>
                                        <td align="center"><c:out value="${plan['edad']}"/></td>
                                        <td align="center"><c:out value="${plan['tonelaje']}"/></td>
                                        <td title="${plan['embarque']}"><c:out value="${plan['nom_embarque']}"/></td>
                                        <td align="center"><fmt:formatNumber value="${plan['tons_plan']}" pattern="#,##0"/></td>
                                        <td align="center"><fmt:formatNumber value="${plan['tons_real']}" pattern="#,##0"/></td>
                                        <td align="center">
                                            <c:if test="${not empty plan['tons_plan']}">
                                                <img src="img/editar.png" alt="" onclick="editar_plan('${plan['fec_plan']}','${plan['embarque']}','${plan['pila']}','${plan['tons_plan']}',this);"/>
                                            </c:if>
                                        </td>
                                        <td align="center">
                                            <c:if test="${not empty plan['tons_plan']}">
                                                <img src="img/eliminar.png" alt="" onclick="eliminar_plan('${plan['fec_plan']}','${plan['embarque']}','${plan['pila']}','${plan['tons_plan']}',this);"/>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                    <script type="text/javascript">
                        $("#fec_ult_act").html('${fec_ult_act}');
                        $("#usr_ult_act").html('${usr_ult_act}');
                    </script>
                </c:when>
                <c:otherwise>
                    <div class="sutil" style="padding:20px 0 20px 0;text-align:center">NO SE ENCONTRARON PLANES O REALES PARA ESTA FECHA</div>
                    <!--<div style="text-align:center">
                        <input type="button" value="Registrar Planes" class="boton" onclick="editarPlan();"/>
                    </div>-->
                </c:otherwise>
            </c:choose>
        </td>
    </tr>
</table>
<c:set  target="${conexion}" property="cerrarConexion" value="true" />
<script type="text/javascript">
    $.tablesorter.defaults.widgets = ['zebra'];
    $(".tablesorter").tablesorter({
            headers:{6:{sorter:false}}//No ordenar por icono
    });
</script>  