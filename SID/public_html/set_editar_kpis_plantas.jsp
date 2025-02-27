<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Endoso de Indicadores Diarios</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
        
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    
    <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    
    <c:if test="${not empty sessionScope.conexion}">
    <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
    </c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <c:set target="${endosos}" property="conexion" value="${conexion}"/>
   
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
       
    <c:set target="${endosos}" property="codActividadBusqueda" value="30"/>
    <c:set var="endosoActual" value="${endosos.endosoActividad}"/>
    <c:set var ="auxMenu" value="${menu.htmlMenu}" scope="page"/>
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    
    <c:if test="${empty endosoActual}">
        <jsp:useBean id="editar" class="com.cerrejoncoal.sid.controladores.EditarKpisPlantas" />
        <c:set target="${editar}" property="conexion" value="${conexion}"/>
        
        <c:set target="${editar}" property="nuevoValor1" value="${param.kpi_1}"/>
        <c:set target="${editar}" property="nuevoValor2" value="${param.kpi_2}"/>
        <c:set target="${editar}" property="nuevoHrsEfectivas" value="${param.kpi_3}"/>
        <c:set target="${editar}" property="nuevoHrsDt" value="${param.kpi_4}"/>
        <c:set target="${editar}" property="nuevoHrsLp" value="${param.kpi_5}"/>
        <c:set target="${editar}" property="equipo" value="${param.equipo}"/>
        <c:set target="${editar}" property="turno" value="${param.turno}"/>
        <c:set target="${editar}" property="tipo" value="${param.tipo}"/>
        
        <c:set target="${editar}" property="editarKpis" value="true" />
        
        <c:if test="${editar.numKpisEditados>0}">
            <jsp:useBean id="nuevaEntrada" class="com.cerrejoncoal.sid.beans.EntradaManualBean" />
            <jsp:useBean id="insertarEntrada" class="com.cerrejoncoal.sid.controladores.InsertarEntradaManual" />
            <c:set target="${insertarEntrada}" property="conexion" value="${conexion}"/>
            
            <c:set target="${nuevaEntrada}" property="codEntradaManual" value="${insertarEntrada.ultimoCodEntrada + 1}"/>
            <c:set target="${nuevaEntrada}" property="tipo" value="KPIS PLANTAS"/>
            <c:set target="${nuevaEntrada}" property="justificacion" value="${param.justificacion}" />
            <c:set target="${nuevaEntrada}" property="usrRegistro" value="${sessionScope.usuario}" />
            
            <c:set target="${insertarEntrada}" property="nuevaEntrada" value="${nuevaEntrada}"/>
            
            <c:if test="${insertarEntrada.numEntradasInsertadas > 0}">
                <jsp:useBean id="adminParam" class="com.cerrejoncoal.sid.controladores.AdminParametros" />
                <c:set target="${adminParam}" property="tipoEntradaManual" value="KPIS PLANTAS"/>
                <c:set target="${adminParam}" property="request" value="<%=request%>" />
                <c:set target="${adminParam}" property="codEntradaManual" value="${nuevaEntrada.codEntradaManual}" />
                
                <c:set target="${insertarEntrada}" property="nuevosDetallesEntrada" value="${adminParam.detallesEntradaManual}"/>
            </c:if>
        </c:if>
    </c:if>
    <c:choose>
        <c:when test="${empty endosoActual}">
            <c:choose>
                <c:when test="${editar.numKpisEditados>0}">
                    <img src="img/check.png" alt="Actualizado" align="middle"/>
                </c:when>
                <c:otherwise>
                    <img src="img/alert2.png" alt="Error" title="<c:out value="${editar.msjError}"/>" 
                         align="middle"/>
                </c:otherwise>
            </c:choose>
        </c:when>
        <c:otherwise>
            <img src="img/alert2.png" alt="Error" title="Existe un endoso activo para estos indicadores." 
                 align="middle"/>
        </c:otherwise>
    </c:choose>
    
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>