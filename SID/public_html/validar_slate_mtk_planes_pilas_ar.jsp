<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<%response.setHeader("Cache-Control","no-cache");%>
<%response.setHeader("Pragma","no-cache");%>
<%response.setDateHeader("Expires",-1);%>
<jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
<c:set target="${conexion}" property="nombreDb" value="DBSID" />
<c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
<jsp:useBean id="consultarPilas" class="com.cerrejoncoal.sid.controladores.planesMDC.ConsultarPlanesPilasAR"/>
<c:set target="${consultarPilas}" property="conexion" value="${conexion}"/>
<c:set target="${consultarPilas}" property="fechaDesde" value="${param.fechaDesde}"/>
<c:set var="pilasMtk" value="${consultarPilas.pilasArMtk}"/>    
<c:set  target="${conexion}" property="cerrarConexion" value="true" />

<form id="frm_planes" action="" method="post">
 <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun_small" width="100%"
       id="tbl_planes">
    <tr>
        <th align="center">PILA</th>
        <th align="center">TIPO</th>
        <th align="center">ANTIGUEDAD</th>
        <th align="center">INV. INICIAL</th>
        <th align="center">SLATE</th>
        <th align="center">TONS. PLAN</th>
        <th align="center">FEC. PLAN</th>
    </tr>
    <c:forEach var="pila" items="${pilasMtk}" varStatus="i">
        <tr>
            <td>
                <c:out value="${pila['pila']}"/>
                <input type="hidden" name='pila_${(i.index+1)}' value="${pila['pila']}"/>
            </td>
            <td align="center"><c:out value="${pila['producto']}"/></td>
            <td align="center"><c:out value="${pila['edad']}"/></td>
            <td align="center"><c:out value="${pila['tonelaje']}"/></td>
            <td align="center">
                <input type='text' class='caja_texto_tbl' name='embarque_${(i.index+1)}'/>
            </td>
            <td align="center">
                <input type='text' class='caja_texto_tbl' name='plan_${(i.index+1)}'/>
            </td>
            <td align="center">
                <input type='text' class='caja_texto_tbl' id='fec_plan_${(i.index+1)}' name='fec_plan_${(i.index+1)}' readonly="readonly"
                onclick="return showCalendar(this.id, 'mm/dd/y');"/>
            </td>
        </tr>
    </c:forEach>
</table>
<div style="text-align:center;padding-top:15px;">
    <input type="button" value="Registrar Planes" class="boton" onclick="validar();"/>
</div>
</form>