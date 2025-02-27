<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<%response.setHeader("Cache-Control","no-cache");%>
<%response.setHeader("Pragma","no-cache");%>
<%response.setDateHeader("Expires",-1);%>
<jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
<jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
<c:set target="${sesion}" property="request" value="<%=request%>" />    
<c:set target="${conexion}" property="nombreDb" value="DBSID" />
<c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
<jsp:useBean id="eliminarPlan" class="com.cerrejoncoal.sid.controladores.planesMDC.EliminarPlanesPilasAR"/>
<c:set target="${eliminarPlan}" property="conexion" value="${conexion}"/>
<c:set target="${eliminarPlan}" property="usrElimina" value="${sessionScope.usuario}"/>
<c:set target="${eliminarPlan}" property="eliminarPlanes" value="${pageContext.request}"/>
<c:set var="numEliminados" value="${eliminarPlan.numEliminados}"/>
<c:set target="${conexion}" property="cerrarConexion" value="true" />
