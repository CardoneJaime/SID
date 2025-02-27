<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Demoras y Esperas</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:if test="${not empty sessionScope.conexion}">
        <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
    </c:if>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarDemoras" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarDemorasEsperas"/>
    <c:set target="${consultarDemoras}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarDemoras}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:set var="logs" value="${consultarDemoras.log}"/>
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <div style="width:100%;height:450px" class="contenido_scroll">
                <table border="0" cellpadding="0" cellspacing="1" class="tablesorter" style="width:97% !important">
                    <thead>
                    <tr>
                        <th>FEC. LOG</th>
                        <th>USUARIO</th>
                        <th>DESCRIPCION</th>
                        <th>ACCION</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="aux" items="${logs}">
                        <tr>
                            <td><c:out value="${aux['fec_log']}"/></td>
                            <td><c:out value="${aux['usuario']}"/></td>
                            <td>
                                <c:forTokens var="desc" delims="," items="${aux['des_log']}">
                                    <div style="width:200px;float:left;"><c:out value="${desc}"/></div>
                                </c:forTokens>
                            </td>
                            <td><c:out value="${aux['accion']}"/></td>
                        </tr>
                    </c:forEach>
                </tbody>
                </table>
                </div>
            </td>
        </tr>
    </table>
    
    <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1"></td></tr>
        <tr>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Actualizar" class="boton" style="width:130px"
                       onclick="consultarDemorasLog()" />
            </td>
        </tr>
    </table>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
  </body>
</html>