<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<%response.setHeader("Cache-Control","no-cache");%>
<%response.setHeader("Pragma","no-cache");%>
<%response.setDateHeader("Expires",-1);%>
<jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
<c:set target="${conexion}" property="nombreDb" value="DBSID" />
<c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    

<jsp:useBean id="editar" class="com.cerrejoncoal.sid.controladores.planesMDC.InsertarPlanesPilasAR"/>
<c:set target="${editar}" property="conexion" value="${conexion}" />
<c:set target="${editar}" property="usrDigitador" value="${sessionScope.usuario}" />
<c:set target="${editar}" property="nuevoPlanesPilasAR" value="${pageContext.request}" />

<c:set target="${conexion}" property="cerrarConexion" value="true" />
