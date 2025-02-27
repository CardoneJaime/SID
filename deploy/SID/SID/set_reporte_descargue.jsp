<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Reporte Descargue</title>
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "ejecutar" class = "com.cerrejoncoal.sid.controladores.EjecutarJob" scope="page" />
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <%--<c:set target="${ejecutar}" property="conexion" value="${conexion}" />
    <c:set target="${ejecutar}" property="procedimiento" 
           value="BEGIN PBD_INFORME_DIARIO_DESCARGUE2@DBLMNTKPRD10(TO_DATE('${param.fechaInicio} ${param.horaInicio}','MM/DD/YYYY HH24:MI'),TO_DATE('${param.fechaFin}','MM/DD/YYYY HH24:MI')); END;" />
    <c:set target="${ejecutar}" property="ejecutar" value="true" />--%>
    
    <c:choose>
        <c:when test="${ejecutar.ejecutar}">
            <span class="aviso_ok" >
            <b>SE HAN GENERADO CORRECTAMENTE LOS DATOS</b><br/>
               Tiempo de ejecuci&oacute;n: <c:out value="${ejecutar.tiempoEjecucion}"/> segundos.
            </span>
            <%--<c:set target="${conexion}" property="nombreDb" value="DBSICO" />--%>
            <%--<c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/> --%>   
            <jsp:useBean id="consultarUrl" class="com.cerrejoncoal.sid.controladores.ConsultarUrlReporte"/>
            <c:set target="${consultarUrl}" property="conexion" value="${conexion}"/>
            <c:set target="${consultarUrl}" property="nomArchivoBusqueda" value="INFORME DIARIO DESCARGUE"/>
            <c:set var="url" value="${consultarUrl.urlReporte}"/>
            <br/>
            <a href="<c:out value="${url}${fn:split(param.fechaInicio,'/')[2]}${fn:split(param.fechaInicio,'/')[0]}${fn:split(param.fechaInicio,'/')[1]}"/>" target="_blank">
                ABRIR INFORME DIARIO DESCARGUE
            </a>
        </c:when>
        <c:otherwise>
            <span class="aviso_error" >
                <b>ERROR AL GENERAR DATOS PARA EL REPORTE</b><br/><br/>
                <c:out value="${ejecutar.msjError}"/>
            </span>
        </c:otherwise>
    </c:choose>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
  </body>
</html>