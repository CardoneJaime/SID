<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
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
    
    <jsp:useBean id="consultarOee" class="com.cerrejoncoal.sid.controladores.indicadoresOee.ConsultarIndicadoresOee"/>
    <c:set target="${consultarOee}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarOee}" property="fechaBusqueda" value="${param.fechaOee}"/>
    <c:set var="indicadores" value="${consultarOee.indicadoresOee}"/>
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>INDICADORES OEE PARA EL DIA: </b><c:out value="${param.fechaOee}"/>
            </td>                                                
        </tr>
    </table>
    <br/>
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun_small" width="100%">
                    <tr>
                        <th align="center">FLOTA</th>
                        <th align="center">DEPTO</th>
                        <th align="right">REAL DIA</th>
                        <th align="right">OEE DIA</th>
                        <th align="right">REAL PERIODO</th>
                        <th align="right">OEE PERIODO</th>
                        <th align="right">REAL YTD</th>
                        <th align="right">OEE YTD</th>
                        <th align="center" width="20px">...</th>
                        <th align="center" width="20px">...</th>
                    </tr>
                    <c:forEach var="oee" items="${indicadores}">
                        <tr>
                            <td align="center">
                                <c:out value="${oee['flota']}"/>
                            </td>
                            <td align="center">
                                <c:out value="${oee['depto']}"/> 
                            </td>
                            <td align="right">
                                <fmt:formatNumber pattern="#,##0.00" value="${oee['prod_real_dia']}"/>
                            </td>
                            <td align="right">
                                <fmt:formatNumber pattern="#,##0.00" value="${oee['oee_dia']}"/>
                            </td>
                            <td align="right">
                                <fmt:formatNumber pattern="#,##0.00" value="${oee['prod_real_periodo']}"/>
                            </td>
                            <td align="right">
                                <fmt:formatNumber pattern="#,##0.00" value="${oee['oee_periodo']}"/>
                            </td>
                            <td align="right">
                                <fmt:formatNumber pattern="#,##0.00" value="${oee['prod_real_ytd']}"/>
                            </td>
                            <td align="right">
                                <fmt:formatNumber pattern="#,##0.00" value="${oee['oee_ytd']}"/>
                            </td>
                            <td align="center">
                                <a href="#" onclick="editar('${oee['flota']}','${param.fechaOee}')">
                                    <img src="img/editar.png" alt="Editar"/>
                                </a>
                            </td>
                            <td align="center">
                                <a href="#" onclick="confimarEliminar('${oee['flota']}','${param.fechaOee}')">
                                    <img src="img/eliminar.png" alt="Eliminar"/>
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