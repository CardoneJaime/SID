<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Ejecucion de Jobs</title>
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "ejecutar" class = "com.cerrejoncoal.sid.controladores.EjecutarJob" scope="page" />
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <c:set target="${ejecutar}" property="conexion" value="${conexion}" />
    <c:set target="${ejecutar}" property="nombreJob" value="${param.nombreJob}" />
    <c:set target="${ejecutar}" property="ejecutar" value="true" />
    
    <c:choose>
        <c:when test="${ejecutar.ejecutar}">
            <jsp:useBean id="insertar" class="com.cerrejoncoal.sid.controladores.InsertarEjecucionJob"/>
            <c:set target="${insertar}" property="conexion" value="${conexion}" />
            <c:set target="${insertar}" property="nombreJob" value="${param.idJob}" />
            <c:set target="${insertar}" property="justificacion" value="${param.justificacion}" />
            <c:set target="${insertar}" property="usrEjecucion" value="${sessionScope.usuario}" />
            
            <c:set target="${insertar}" property="insertar" value="true" />
            
            <span class="aviso_ok" >
            <b>SE HA EJECUTADO CORRECTAMENTE EL PROCEDIMIENTO</b><br/>
               Tiempo de ejecuci&oacute;n: <c:out value="${ejecutar.tiempoEjecucion}"/> segundos.
            </span>
        </c:when>
        <c:otherwise>
            <span class="aviso_error" >
                <b>ERROR AL EJECUTAR EL PROCEDIMIENTO:</b><br/><br/>
                <c:out value="${ejecutar.msjError}"/>
            </span>
        </c:otherwise>
    </c:choose>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
  </body>
</html>