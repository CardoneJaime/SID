<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Reporte de Plantas</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.ConsultarPlanesPlantas"/>
    <c:set target="${consultarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarPlanes}" property="fechaBusqueda" value="${param.fechaPlan}"/>
    
    <c:set var="planes" value="${consultarPlanes.planPlantas}"/>
    <c:set var="infoMims" value="${consultarPlanes.infoPlantasMims}"/>
    
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>VERIFICACION DE INFORMACION PARA REPORTE DEL DIA: </b><c:out value="${param.fechaPlan}"/>
            </td>
        </tr>
    </table>
    
    <table border="0" cellpadding="0" cellspacing="0" width="100%" align="center" >
        <tr><td class="spacer1" colspan="2"></td></tr>
        <tr>
            <td align="center" valign="top" width="100%">
                 <c:choose>
                    <c:when test="${(empty infoMims.plantaLavadoMims)||(empty infoMims.plantaPrincipalMims)||
                                    (empty infoMims.plantaSecundariaMins)||(empty planes.plantaPrincipal)||
                                    (empty planes.plantaSecundaria)||(empty planes.carbonAlimentado)||
                                    (empty planes.carbonRecuperado)||(empty planes.invSilos)||
                                    (empty planes.trenes)||(empty planes.capacidadPlantas)||
                                    (empty planes.capacidadProduccion)||(empty planes.carbonTransportado)}">
                        
                        <table class="msj_alert">
                            <tr>
                                <td align="left" height="30px" valign="top">
                                    <b>FALTA INFORMACION REQUERIDA PARA EL REPORTE</b>
                                </td>
                            </tr>
                            <c:if test="${empty infoMims.plantaLavadoMims}">
                                <tr><td align="left">- Informaci&oacute;n de planta de lavado en MIMS</td></tr>
                            </c:if>
                            <c:if test="${empty infoMims.plantaPrincipalMims}">
                                <tr><td align="left">- Informaci&oacute;n de la planta trituradora principal en MIMS</td></tr>
                            </c:if>
                            <c:if test="${empty infoMims.plantaSecundariaMins}">
                                <tr><td align="left">- Informaci&oacute;n de la planta trituradora secundaria en MIMS</td></tr>
                            </c:if>
                            <c:if test="${empty planes.plantaPrincipal}">
                                <tr><td align="left">- Plan de trituraci&oacute;n planta principal</td></tr>
                            </c:if>
                            <c:if test="${empty planes.plantaSecundaria}">
                                <tr><td align="left">- Plan de trituraci&oacute;n planta secundaria</td></tr>
                            </c:if>
                            <c:if test="${empty planes.carbonAlimentado}">
                                <tr><td align="left">- Plan de carb&oacute;n alimentado</td></tr>
                            </c:if>
                            <c:if test="${empty planes.carbonRecuperado}">
                                <tr><td align="left">- Plan de carb&oacute;n recuperado</td></tr>
                            </c:if>
                            <c:if test="${empty planes.invSilos}">
                                <tr><td align="left">- Inventario en Silos</td></tr>
                            </c:if>
                            <c:if test="${empty planes.trenes}">
                                <tr><td align="left">- Plan de trenes</td></tr>
                            </c:if>
                            <c:if test="${empty planes.capacidadPlantas}">
                                <tr><td align="left">- Plan de capacidad de plantas</td></tr>
                            </c:if>
                            <c:if test="${empty planes.capacidadProduccion}">
                                <tr><td align="left">- Plan de capacidad de producci&oacute;n</td></tr>
                            </c:if>
                            <c:if test="${empty planes.carbonTransportado}">
                                <tr><td align="left">- Plan de carb&oacute;n transportado</td></tr>
                            </c:if>
                            <tr>
                                <td valign="bottom" height="20px" align="left">
                                    <a href="#" onclick="consultarPlanes()">
                                    <img src="img/atras.png" alt="Volver" align="middle"/> Volver a los planes
                                    </a>
                                </td>
                            </tr>
                        </table>
                    </c:when>
                    <c:otherwise>
                        <table class="aviso_ok" align="center" border="0">
                            <tr>
                                <td align="center">VERIFICADA CORRECTAMENTE LA INFORMACION REQUERIDA PARA EL REPORTE</td>
                            </tr>
                        </table>
                    </c:otherwise>
                 </c:choose>
            </td>
        </tr>
        <tr><td class="spacer1" ></td></tr>
        <tr>
            <td align="center">
                <jsp:useBean id="consultarUrl" class="com.cerrejoncoal.sid.controladores.ConsultarUrlReporte"/>
                <c:set target="${consultarUrl}" property="conexion" value="${conexion}"/>
                <c:set target="${consultarUrl}" property="nomArchivoBusqueda" value="INFORME DIARIO DE PLANTA"/>
                <c:set var="url" value="${consultarUrl.urlReporte}"/>
                
                <jsp:useBean id="fecha" class="com.cerrejoncoal.sid.controladores.AdminParametros"/>
                <c:set target="${fecha}" property="fechaMM_DD_YYYY" value="${param.fechaPlan}"/>
                <a href="<c:out value="${url}${fecha.fechaYYYYMMDD}"/>" target="_blank">
                    ABRIR REPORTE DIARIO DE PLANTAS
                </a>
            </td>
        </tr>
    </table>                
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>