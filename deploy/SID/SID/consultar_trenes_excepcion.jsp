<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Trenes con excepci&oacute;n</title>
    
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
    
    <jsp:useBean id="consultarTrenes" class="com.cerrejoncoal.sid.controladores.trenesExcepcion.ConsultarTrenesExcepcion"/>
    <c:set target="${consultarTrenes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarTrenes}" property="trenBusqueda" value="${param.trenConsulta}"/>
    <c:set target="${consultarTrenes}" property="fechaDesde" value="${param.fechaConsulta}"/>
    <c:set target="${consultarTrenes}" property="fechaHasta" value="${param.fechaConsultaH}"/>
    <c:set var="trenes" value="${consultarTrenes.trenesExcepcion}"/>
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <c:if test="${not empty param.fechaConsulta}">
                    <b>DATOS DESDE </b><c:out value="${param.fechaConsulta}"/>
                </c:if>
                <c:if test="${not empty param.fechaConsultaH}">
                    <b> HASTA </b> <c:out value="${param.fechaConsultaH}"/>
                </c:if>
            </td>
        </tr>
    </table>
    <br/>
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun_small" width="100%">
                    <tr>
                        <th align="center">TREN</th>
                        <th align="center">FEC. SALIDA</th>
                        <th align="center">TONELADAS</th>
                        <th align="center">NRO EQUIPOS</th>
                        <th align="center">COMENTARIOS</th>
                        <th align="center">FEC.REGISTRO</th>
                        <th align="center" width="20px">...</th>
                    </tr>
                    <c:forEach var="aux" items="${trenes}">
                        <tr>
                            <td align="center"><c:out value="${aux['cod_tren']}"/></td>
                            <td align="center"><c:out value="${aux['fec_salida']}"/></td>
                            <td align="center"><c:out value="${aux['can_toneladas']}"/></td>
                            <td align="center"><c:out value="${aux['vagones']}"/></td>
                            <td align="left"><c:out value="${aux['comentarios']}"/></td>
                            <td align="center"><c:out value="${aux['fec_creacion']}"/></td>
                            <td align="center">
                                <a href="#" onclick="confimarEliminar('<c:out value="${aux['cod_tren']}"/>')">
                                    <img src="img/eliminar.png" alt="Eliminar Tren <c:out value="${aux['cod_tren']}"/>"/>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </td>
        </tr>
    </table>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>