<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Planes Plantas</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}">
        <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
    </c:if>
    
    <c:set target="${conexion}" property="conectar" value="true"/>    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    <c:set var="auxMenu" value="${menu.htmlMenu}" />
    
    <jsp:useBean id="consultarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.ConsultarPlanesPlantas"/>
    <c:set target="${consultarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarPlanes}" property="fechaBusqueda" value="${param.fechaPlan}"/>
    <c:set var="planes" value="${consultarPlanes.planPlantas}"/>
    
     <c:set  target="${conexion}" property="cerrarConexion" value="true" />
     <c:set target="${conexion}" property="nombreDb" value="DBSID" />
     <c:set target="${conexion}" property="conectar" value="true"/>  
    
    <jsp:useBean id="insertarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.InsertarPlanesPlantas"/>
    <c:set target="${insertarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${insertarPlanes}" property="nuevoFecha" value="${param.fechaPlan}"/>
    <c:set target="${insertarPlanes}" property="usrDigitador" value="${sessionScope.usuario}"/>
    
    <jsp:useBean id="editarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.EditarPlanesPlantas"/>
    <c:set target="${editarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${editarPlanes}" property="fechaEdicion" value="${param.fechaPlan}"/>
    <c:set target="${editarPlanes}" property="usrEdicion" value="${sessionScope.usuario}"/>
    
    <c:set var="count" value="0"/>
    <c:set var="auxMsj" value=""/>
    
    <c:if test="${(param.tipo==1)||(param.tipo==0)}">
        <c:if test="${planes.plantaPrincipal != param.plantaPrincipal}">
            <c:choose>
                <c:when test="${empty planes.plantaPrincipal}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.plantaPrincipal}"/>
                    <c:set target="${insertarPlanes}" property="nuevoMaterial" value="521"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[521] Trituracion Planta Principal: ${param.plantaPrincipal}"/>
                    <c:set target="${insertarPlanes}" property="insertarPrhPlanes" value="true"/>
                    <c:set var="count" value="${insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Trituracion Planta Principal (${param.plantaPrincipal})<br/>"/>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.plantaPrincipal}"/>
                    <c:set target="${editarPlanes}" property="materialEdicion" value="521"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[521] Trituracion Planta Principal: ${param.plantaPrincipal}"/>
                    <c:set target="${editarPlanes}" property="editarPrhPlanes" value="true"/>
                    <c:set var="count" value="${editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Trituracion Planta Principal (${param.plantaPrincipal})<br/>"/>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </c:if>
        
        <c:if test="${planes.plantaSecundaria != param.plantaSecundaria}">
            <c:choose>
                <c:when test="${empty planes.plantaSecundaria}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.plantaSecundaria}"/>
                    <c:set target="${insertarPlanes}" property="nuevoMaterial" value="522"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[522] Trituracion Planta Secundaria: ${param.plantaSecundaria}"/>
                    <c:set target="${insertarPlanes}" property="insertarPrhPlanes" value="true"/>
                    <c:set var="count" value="${count + insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Trituracion Planta Secundaria (${param.plantaSecundaria})<br/>"/>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.plantaSecundaria}"/>
                    <c:set target="${editarPlanes}" property="materialEdicion" value="522"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[522] Trituracion Planta Secundaria: ${param.plantaSecundaria}"/>
                    <c:set target="${editarPlanes}" property="editarPrhPlanes" value="true"/>
                    <c:set var="count" value="${count + editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Trituracion Planta Secundaria (${param.plantaSecundaria})<br/>"/>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </c:if>
        
        <c:if test="${planes.notasPlantasTrituracion != param.notasPlantasTrituracion}">
            <c:choose>
                <c:when test="${(empty planes.notasPlantasTrituracion) && (not empty param.notasPlantasTrituracion) && (param.notasPlantasTrituracion != '')}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.notasPlantasTrituracion}"/>
                    <c:set target="${insertarPlanes}" property="nuevoIdKpi" value="9000"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[9000] Notas Trituracion: ${param.notasPlantasTrituracion}"/>
                    <c:set target="${insertarPlanes}" property="insertarPrhKpi" value="true"/>
                    <c:set var="count" value="${count + insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Notas Trituración (${param.notasPlantasTrituracion})<br/>"/>
                    </c:if>
                </c:when>
                <c:when test="${not empty planes.notasPlantasTrituracion}">
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.notasPlantasTrituracion}"/>
                    <c:set target="${editarPlanes}" property="idKpiEdicion" value="9000"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[9000] Notas Trituracion: ${param.notasPlantasTrituracion}"/>
                    <c:set target="${editarPlanes}" property="editarComentariosPrhKpi" value="true"/>
                    <c:set var="count" value="${count + editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Notas Trituración"/>
                    </c:if>
                </c:when>
            </c:choose>
        </c:if>
    </c:if>
    
    <c:if test="${(param.tipo==2)||(param.tipo==0)}">
        <c:if test="${planes.carbonAlimentado != param.carbonAlimentado}">
             <c:choose>
                <c:when test="${empty planes.carbonAlimentado}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.carbonAlimentado}"/>
                    <c:set target="${insertarPlanes}" property="nuevoMaterial" value="50"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[50] Carbón alimentado: ${param.carbonAlimentado}"/>
                    <c:set target="${insertarPlanes}" property="insertarPrhPlanes" value="true"/>
                    <c:set var="count" value="${count + insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Carbón alimentado (${param.carbonAlimentado})<br/>"/>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.carbonAlimentado}"/>
                    <c:set target="${editarPlanes}" property="materialEdicion" value="50"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[50] Carbón alimentado: ${param.carbonAlimentado}"/>
                    <c:set target="${editarPlanes}" property="editarPrhPlanes" value="true"/>
                    <c:set var="count" value="${editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Carbón alimentado (${param.carbonAlimentado})<br/>"/>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </c:if>
        
        <c:if test="${planes.carbonRecuperado != param.carbonRecuperado}">
            <c:choose>
                <c:when test="${empty planes.carbonRecuperado}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.carbonRecuperado}"/>
                    <c:set target="${insertarPlanes}" property="nuevoMaterial" value="51"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[51] Carbón recuperado: ${param.carbonRecuperado}"/>
                    <c:set target="${insertarPlanes}" property="insertarPrhPlanes" value="true"/>
                    <c:set var="count" value="${count + insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Carbón recuperado (${param.carbonRecuperado})<br/>"/>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.carbonRecuperado}"/>
                    <c:set target="${editarPlanes}" property="materialEdicion" value="51"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[51] Carbón recuperado: ${param.carbonRecuperado}"/>
                    <c:set target="${editarPlanes}" property="editarPrhPlanes" value="true"/>
                    <c:set var="count" value="${count + editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Carbón recuperado (${param.carbonRecuperado})<br/>"/>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </c:if>
        
        <c:if test="${planes.notasPlantaLavado != param.notasPlantaLavado}">
            <c:choose>
                <c:when test="${(empty planes.notasPlantaLavado) && (not empty param.notasPlantaLavado) && (param.notasPlantaLavado != '')}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.notasPlantaLavado}"/>
                    <c:set target="${insertarPlanes}" property="nuevoIdKpi" value="9001"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[9001] Notas Lavado: ${param.notasPlantaLavado}"/>
                    <c:set target="${insertarPlanes}" property="insertarPrhKpi" value="true"/>
                    <c:set var="count" value="${count + insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Notas Lavado (${param.notasPlantaLavado})<br/>"/>
                    </c:if>
                </c:when>
                <c:when test="${not empty planes.notasPlantaLavado}">
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.notasPlantaLavado}"/>
                    <c:set target="${editarPlanes}" property="idKpiEdicion" value="9001"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[9001] Notas Lavado: ${param.notasPlantaLavado}"/>
                    <c:set target="${editarPlanes}" property="editarComentariosPrhKpi" value="true"/>
                    <c:set var="count" value="${count + editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Notas Lavado"/>
                    </c:if>
                </c:when>
            </c:choose>
        </c:if>
    </c:if>
        
    <c:if test="${(param.tipo==3)||(param.tipo==0)}">
        <c:if test="${planes.invSilos != param.invSilos}">
            <c:choose>
                <c:when test="${empty planes.invSilos}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.invSilos}"/>
                    <c:set target="${insertarPlanes}" property="nuevoIdKpi" value="509"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[509] Inventario en Silos: ${param.invSilos}"/>
                    <c:set target="${insertarPlanes}" property="insertarPrhKpi" value="true"/>
                    <c:set var="count" value="${count + insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Inventario en Silos (${param.invSilos})<br/>"/>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.invSilos}"/>
                    <c:set target="${editarPlanes}" property="idKpiEdicion" value="509"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[509] Inventario en Silos: ${param.invSilos}"/>
                    <c:set target="${editarPlanes}" property="editarPrhKpi" value="true"/>
                    <c:set var="count" value="${editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Inventario en Silos (${param.invSilos})<br/>"/>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </c:if>
    </c:if>
        
    <c:if test="${(param.tipo==4)||(param.tipo==0)}">
        <c:if test="${planes.trenes != param.trenes}">
            <c:choose>
                <c:when test="${empty planes.trenes}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.trenes}"/>
                    <c:set target="${insertarPlanes}" property="nuevoIdKpi" value="3920"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[3920] Trenes: ${param.trenes}"/>
                    <c:set target="${insertarPlanes}" property="insertarMetasKpi" value="true"/>
                    <c:set var="count" value="${count + insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Trenes (${param.trenes})<br/>"/>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.trenes}"/>
                    <c:set target="${editarPlanes}" property="idKpiEdicion" value="3920"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[3920] Trenes: ${param.trenes}"/>
                    <c:set target="${editarPlanes}" property="editarMetasKpi" value="true"/>
                    <c:set var="count" value="${editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Trenes (${param.trenes})<br/>"/>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </c:if>
        
        <c:if test="${planes.capacidadPlantas != param.capacidadPlantas}">
            <c:choose>
                <c:when test="${empty planes.capacidadPlantas}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.capacidadPlantas}"/>
                    <c:set target="${insertarPlanes}" property="nuevoIdKpi" value="3921"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[3921] Capacidad de plantas: ${param.capacidadPlantas}"/>
                    <c:set target="${insertarPlanes}" property="insertarMetasKpi" value="true"/>
                    <c:set var="count" value="${count + insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Capacidad de plantas (${param.capacidadPlantas})<br/>"/>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.capacidadPlantas}"/>
                    <c:set target="${editarPlanes}" property="idKpiEdicion" value="3921"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[3921] Capacidad de plantas: ${param.capacidadPlantas}"/>
                    <c:set target="${editarPlanes}" property="editarMetasKpi" value="true"/>
                    <c:set var="count" value="${editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Capacidad de plantas (${param.capacidadPlantas})<br/>"/>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </c:if>
        
        <c:if test="${planes.capacidadProduccion != param.capacidadProduccion}">
            <c:choose>
                <c:when test="${empty planes.capacidadProduccion}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.capacidadProduccion}"/>
                    <c:set target="${insertarPlanes}" property="nuevoIdKpi" value="3922"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[3922] Capacidad de producción: ${param.capacidadProduccion}"/>
                    <c:set target="${insertarPlanes}" property="insertarMetasKpi" value="true"/>
                    <c:set var="count" value="${count + insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Capacidad de producción (${param.capacidadProduccion})<br/>"/>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.capacidadProduccion}"/>
                    <c:set target="${editarPlanes}" property="idKpiEdicion" value="3922"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[3922] Capacidad de producción: ${param.capacidadProduccion}"/>
                    <c:set target="${editarPlanes}" property="editarMetasKpi" value="true"/>
                    <c:set var="count" value="${editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Capacidad de producción (${param.capacidadProduccion})<br/>"/>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </c:if>
        
        <c:if test="${planes.rataCargueTren != param.rataCargueTren}">
            <c:choose>
                <c:when test="${empty planes.rataCargueTren}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.rataCargueTren}"/>
                    <c:set target="${insertarPlanes}" property="nuevoIdKpi" value="3923"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[3923] Rata de cargue tren: ${param.rataCargueTren}"/>
                    <c:set target="${insertarPlanes}" property="insertarMetasKpi" value="true"/>
                    <c:set var="count" value="${count + insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Rata de cargue tren (${param.rataCargueTren})<br/>"/>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.rataCargueTren}"/>
                    <c:set target="${editarPlanes}" property="idKpiEdicion" value="3923"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[3923] Rata de cargue tren: ${param.rataCargueTren}"/>
                    <c:set target="${editarPlanes}" property="editarMetasKpi" value="true"/>
                    <c:set var="count" value="${editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Rata de cargue tren (${param.rataCargueTren})<br/>"/>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </c:if>
        
        <c:if test="${planes.carbonTransportado != param.carbonTransportado}">
            <c:choose>
                <c:when test="${empty planes.carbonTransportado}">
                    <c:set target="${insertarPlanes}" property="nuevoValorPlan" value="${param.carbonTransportado}"/>
                    <c:set target="${insertarPlanes}" property="nuevoMaterial" value="55"/>
                    <c:set target="${insertarPlanes}" property="desLog" value="[55] Carbón transportado: ${param.carbonTransportado}"/>
                    <c:set target="${insertarPlanes}" property="insertarPrhPlanes" value="true"/>
                    <c:set var="count" value="${count + insertarPlanes.numPlanesInsertados}"/>
                    <c:if test="${insertarPlanes.numPlanesInsertados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Carbón transportado (${param.carbonTransportado})<br/>"/>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:set target="${editarPlanes}" property="nuevoValorPlan" value="${param.carbonTransportado}"/>
                    <c:set target="${editarPlanes}" property="materialEdicion" value="55"/>
                    <c:set target="${editarPlanes}" property="desLog" value="[55] Carbón transportado: ${param.carbonTransportado}"/>
                    <c:set target="${editarPlanes}" property="editarPrhPlanes" value="true"/>
                    <c:set var="count" value="${count + editarPlanes.numPlanesEditados}"/>
                    <c:if test="${editarPlanes.numPlanesEditados > 0}">
                        <c:set var="auxMsj" value="${auxMsj}Carbón transportado (${param.carbonTransportado})<br/>"/>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </c:if>
    </c:if>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    <div class="cab_marco">
        <table>
            <tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr>
        </table>
    </div>
    <div class="marco_principal">
        <table border="0" cellpadding="0" cellspacing="0" width="100%" >
            <tr>
                <td>
                    <c:out value="${auxMenu}" escapeXml="false"/>
                </td>
            </tr>
            <tr><td class="spacer1"></td></tr>
        </table>
        
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr><td class="spacer1_5" colspan="2"></td></tr>
            <tr>
                <td>
                    <c:choose>
                        <c:when test="${count > 0}">
                            <div class="msj_endosado">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td height="30px" valign="middle">
                                            <b>SE HAN ACTUALIZADO LOS SIGUIENTE PLANES: </b>
                                        </td>
                                     </tr>
                                     <tr>
                                        <td height="30px" valign="middle">
                                            <c:out value="${auxMsj}" escapeXml="false"/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="planes_plantas.jsp">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a los planes
                                            </a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="msj_alert">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td height="30px" valign="middle">
                                            <b>NO SE REALIZARON ACTUALIZACIONES EN LOS PLANES</b>
                                        </td>
                                    </tr>
                                    <c:if test="${(not empty editarPlanes.msjError)&&(editarPlanes.msjError!='')}">
                                        <tr>
                                            <td>ERROR : <br/><c:out value="${editarPlanes.msjError}"/></td>
                                        </tr>
                                    </c:if>
                                </table>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">
    </div>
  </body>    
</html>