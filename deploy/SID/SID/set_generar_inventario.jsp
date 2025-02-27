<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Generar Inventario</title>
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "ejecutar" class = "com.cerrejoncoal.sid.controladores.EjecutarJob" scope="page" />
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <c:set target="${ejecutar}" property="conexion" value="${conexion}" />
    <c:set target="${ejecutar}" property="procedimiento" value="BEGIN PBD_FOTO_PILA_PBV@DBLDESTEST(); END;" />
    
    <c:set target="${ejecutar}" property="ejecutar" value="true"/>
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    <table border="0" width="100%" style="padding:4px">
        <tr>
            <td align="center" height="60px">
                <c:choose>
                    <c:when test="${ejecutar.ejecutar}">
                        <span class="aviso_ok" >
                        <b>SE HA GENERADO CORRECTAMENTE EL INVETARIO</b><br/>
                           Tiempo de ejecuci&oacute;n: <c:out value="${ejecutar.tiempoEjecucion}"/> segundos.
                           <br/><br/>
                           Generado: <c:out value="${fecha.fechaActual} ${fecha.horaActual}"/>
                        </span>
                    </c:when>
                    <c:otherwise>
                        <span class="aviso_error" >
                            <b>ERROR AL GENERAR INVENTARIO</b><br/><br/>
                            <c:out value="${ejecutar.msjError}"/>
                        </span>
                    </c:otherwise>
                </c:choose>
            </td>
            <td align="right" width="20px" valign="top">
                <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" 
                     title="Cerrar nuevo / Edici&oacute;n"/ onclick="generarInventarioDown.start();"
                     style="cursor:pointer" />
            </td>
        </tr>
        <tr>
            <td align="center">
                <input type="button" value="Generar Nuevamente" class="boton2" style="width:150px"
                       onclick="generarInventario()" />
            </td>
            <td>&nbsp;</td>
        </tr>
    </table>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>