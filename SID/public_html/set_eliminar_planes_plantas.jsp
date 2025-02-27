<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Planes Plantas</title>
    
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
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    <c:set var="auxMenu" value="${menu.htmlMenu}" />
    
    <jsp:useBean id="consultarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.ConsultarPlanesPlantas"/>
    <c:set target="${consultarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarPlanes}" property="fechaBusqueda" value="${param.fechaPlan}"/>
    <c:set var="planes" value="${consultarPlanes.planPlantas}"/>
    
    <jsp:useBean id="eliminarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.EliminarPlanesPlantas"/>
    <c:set target="${eliminarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${eliminarPlanes}" property="fechaEliminar" value="${param.fechaPlan}"/>
    <c:set target="${eliminarPlanes}" property="usrElimina" value="${sessionScope.usuario}"/>
    <c:set var="count" value="0"/>
    <c:set var="auxMsj" value=""/>
    
    <c:choose>
        <c:when test="${param.tipo==1}">
            <c:set target="${eliminarPlanes}" property="materialEliminar" value="521"/>
            <c:set target="${eliminarPlanes}" property="desLog" value="[521] Trituracion Planta Principal: ${planes.plantaPrincipal}"/>
            <c:set target="${eliminarPlanes}" property="eliminarPrhPlanes" value="true"/>
            <c:set var="count" value="${eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados> 0}">
                <c:set var="auxMsj" value="Trituracion Planta Principal <br/>"/>
            </c:if>

            <c:set target="${eliminarPlanes}" property="materialEliminar" value="522"/>
            <c:set target="${eliminarPlanes}" property="desLog" value="[522] Trituracion Planta Secundaria: ${planes.plantaSecundaria}"/>
            <c:set target="${eliminarPlanes}" property="eliminarPrhPlanes" value="true"/>
            <c:set var="count" value="${count + eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados> 0}">
                <c:set var="auxMsj" value="${auxMsj}Trituracion Planta Secundaria <br/>"/>
            </c:if>
            
            <c:set target="${eliminarPlanes}" property="idKpiEliminar" value="9000"/>
            <c:set target="${eliminarPlanes}" property="desLog" value="[9000] Notas de plantas de trituración: ${planes.notasPlantasTrituracion}"/>
            <c:set target="${eliminarPlanes}" property="eliminarComentariosPrhKpi" value="true"/>
            <c:set var="count" value="${count + eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados > 0}">
                <c:set var="auxMsj" value="${auxMsj}Notas de plantas de trituración"/>
            </c:if>
        </c:when>
        
        <c:when test="${param.tipo==2}">
            <c:set target="${eliminarPlanes}" property="materialEliminar" value="50"/>
            <c:set target="${eliminarPlanes}" property="desLog" value="[50] Material Alimentado: ${planes.carbonAlimentado}"/>
            <c:set target="${eliminarPlanes}" property="eliminarPrhPlanes" value="true"/>
            <c:set var="count" value="${eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados> 0}">
                <c:set var="auxMsj" value="Material Alimentado <br/>"/>
            </c:if>

            <c:set target="${eliminarPlanes}" property="materialEliminar" value="51"/>
            <c:set target="${eliminarPlanes}" property="desLog" value="[51] Carbón Recuperado: ${planes.carbonRecuperado}"/>
            <c:set target="${eliminarPlanes}" property="eliminarPrhPlanes" value="true"/>
            <c:set var="count" value="${count + eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados> 0}">
                <c:set var="auxMsj" value="${auxMsj}Carbón Recuperado <br/>"/>
            </c:if>
            
            <c:set target="${eliminarPlanes}" property="idKpiEliminar" value="9001"/>
            <c:set target="${eliminarPlanes}" property="desLog" value="[9001] Notas de planta de lavado: ${planes.notasPlantaLavado}"/>
            <c:set target="${eliminarPlanes}" property="eliminarComentariosPrhKpi" value="true"/>
            <c:set var="count" value="${count + eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados > 0}">
                <c:set var="auxMsj" value="${auxMsj}Notas de planta de lavado"/>
            </c:if>
        </c:when>
        
        <c:when test="${param.tipo==3}">
            <c:set target="${eliminarPlanes}" property="idKpiEliminar" value="509"/>
            <c:set target="${eliminarPlanes}" property="desLog" value="[509] Inventario en Silos: ${planes.invSilos}"/>
            <c:set target="${eliminarPlanes}" property="eliminarComentariosPrhKpi" value="true"/>
            <c:set var="count" value="${count + eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados > 0}">
                <c:set var="auxMsj" value="Inventario en Silos <br/>"/>
            </c:if>
        </c:when>
        
        <c:when test="${param.tipo==4}">
            <%--
            <c:set target="${eliminarPlanes}" property="idKpiEliminar" value="3920"/>
            <c:set target="${eliminarPlanes}" property="eliminarMetasKpi" value="true"/>
            <c:set var="count" value="${eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados> 0}">
                <c:set var="auxMsj" value="Trenes <br/>"/>
            </c:if>
            --%>
            <c:set target="${eliminarPlanes}" property="idKpiEliminar" value="3921"/>
            <c:set target="${eliminarPlanes}" property="desLog" value="[3921] Capacidad de plantas: ${planes.capacidadPlantas}"/>
            <c:set target="${eliminarPlanes}" property="eliminarMetasKpi" value="true"/>
            <c:set var="count" value="${count + eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados> 0}">
                <c:set var="auxMsj" value="${auxMsj}Capacidad de plantas <br/>"/>
            </c:if>
            
            <c:set target="${eliminarPlanes}" property="idKpiEliminar" value="3922"/>
            <c:set target="${eliminarPlanes}" property="desLog" value="[3922] Capacidad de producción: ${planes.capacidadProduccion}"/>
            <c:set target="${eliminarPlanes}" property="eliminarMetasKpi" value="true"/>
            <c:set var="count" value="${count + eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados > 0}">
                <c:set var="auxMsj" value="${auxMsj}Capacidad de producción <br/>"/>
            </c:if>
            
            <c:set target="${eliminarPlanes}" property="idKpiEliminar" value="3923"/>
            <c:set target="${eliminarPlanes}" property="desLog" value="[3923] Rata de cargue tren: ${planes.rataCargueTren}"/>
            <c:set target="${eliminarPlanes}" property="eliminarMetasKpi" value="true"/>
            <c:set var="count" value="${count + eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados > 0}">
                <c:set var="auxMsj" value="${auxMsj}Rata de cargue tren <br/>"/>
            </c:if>
            
            <%--
            <c:set target="${eliminarPlanes}" property="materialEliminar" value="55"/>
            <c:set target="${eliminarPlanes}" property="eliminarPrhPlanes" value="true"/>
            <c:set var="count" value="${count + eliminarPlanes.numPlanesEliminados}"/>
            <c:if test="${eliminarPlanes.numPlanesEliminados> 0}">
                <c:set var="auxMsj" value="${auxMsj}Carbón transportado <br/>"/>
            </c:if>
            --%>
        </c:when>
    </c:choose>  
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td>
                <c:choose>
                    <c:when test="${count > 0}">
                        <div class="msj_endosado">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>SE HAN ELIMINADOS LOS SIGUIENTES PLANES: </b>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td height="30px" valign="middle">
                                        <c:out value="${auxMsj}" escapeXml="false"/>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="msj_alert">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="20px" valign="middle">
                                        <b>NO SE ELIMINARON PLANES</b>
                                    </td>
                                </tr>
                                <c:if test="${(not empty eliminarPlanes.msjError)&&(eliminarPlanes.msjError!='')}">
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${eliminarPlanes.msjError}"/></td>
                                    </tr>
                                </c:if>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </table>
     <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1" colspan="3"></td></tr>
        <tr>
           <td align="center" width="170px">
                <input type="button" value="Volver a los planes" style="width:150px" class="boton"
                       onclick="consultarPlanes()" />
            </td>
        </tr>
    </table>
  </body>    
</html>