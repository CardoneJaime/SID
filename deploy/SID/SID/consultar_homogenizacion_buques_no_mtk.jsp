<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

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
    
    <jsp:useBean id="consultarBuques" class="com.cerrejoncoal.sid.controladores.homogenizacionBuques.ConsultarHomogenizacionBuques"/>
    <c:set target="${consultarBuques}" property="conexion" value="${conexion}"/>
    <c:set var="buquesNoMtk" value="${consultarBuques.slatesNoEncontradosMtk}"/>
    
    <table border="0" class="msj_info">
        <tr>
            <td valign="middle" height="20px">
                <b>CONSULTA REALIZADA PARA BUQUES CON FEC. PLANEADA DE LLEGADA MAYOR A 60 DIAS ANTES </b>
            </td>
        </tr>
    </table>
    <br/>
    <c:choose>
        <c:when test="${consultarBuques.numConsultados >0}">
            <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun_small" width="100%">
                <tr>
                    <th align="center">BUQUE</th>
                    <th align="center" width="60px">NRO SLATE</th>
                    <th align="center">PLAN LLEGADA</th>
                    <th align="center">CLIENTE</th>
                    <th align="center" width="60px">PRODUCTO</th>
                    <th align="center" width="60px">SENSIBLE</th>
                    <th align="center" width="20px">...</th>
                </tr>
                <c:forEach var="aux" items="${buquesNoMtk}">
                    <tr>
                        <td align="center">
                            <c:out value="${aux.buque}"/>
                        </td>
                        <td align="center">
                            <c:out value="${aux.slate}"/>    
                        </td>
                        <td align="center">
                            <c:out value="${aux.fecPlanLlegada}"/>
                        </td>
                        <td align="center">
                            <c:out value="${aux.cliente}"/>
                        </td>
                        <td align="center">
                            <c:out value="${aux.producto}"/>
                        </td>
                        <td align="center">
                            <c:out value="${aux.indSensible}"/>
                        </td>
                        <td>
                            <a href="#" onclick="confimarEliminar2('<c:out value="${aux.slate}"/>','<c:out value="${aux.buque}"/>')">
                                <img src="img/eliminar.png" alt="Eliminar Buque <c:out value="${aux.slate}"/>"/>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:when>
        <c:otherwise>
            <div style="height:70px" class="no_data">NO SE ENCONTRARON INCONSISTENCIAS.</div>
        </c:otherwise>
    </c:choose>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>