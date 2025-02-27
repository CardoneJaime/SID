<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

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
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    <jsp:useBean id="nuevoVagon" class="com.cerrejoncoal.sid.beans.demorasEsperas.VagonBean"/>
    <jsp:useBean id="insertarVagon" class="com.cerrejoncoal.sid.controladores.demorasEsperas.InsertarDemoraEspera"/>
    <c:set target="${insertarVagon}" property="conexion" value="${conexion}"/>
    <c:set  target="${nuevoVagon}" property="fechaEvento" value="${param.fecha}" />
    <c:set  target="${nuevoVagon}" property="codEquipo" value="${param.equipo}" />
    <c:set  target="${nuevoVagon}" property="codEvento" value="${param.cod_evento}" />
    <c:set  target="${nuevoVagon}" property="usrDigitador" value="${sessionScope.usuario}" />
    <c:set var="auxMsj" value=""/>
    <c:set var="insertados" value="0"/>
    <c:forEach var="prm" items="${paramValues}">
        <c:if test="${fn:substring(prm.key,0,10)=='nro_vagon_'}">
            <c:if test="${not empty prm.value[0]}">
                <c:set  target="${nuevoVagon}" property="nroVagon" value="${prm.value[0]}" />
                <c:set var="auxPrm" value="c_${prm.key}"/>
                <c:set  target="${nuevoVagon}" property="comentarios" value="${param[auxPrm]}" />
                <c:set  target="${insertarVagon}" property="nuevoVagonEspera" value="${nuevoVagon}" />
                <c:if test="${insertarVagon.numInsertadas > 0}">
                    <c:set var="insertados" value="${insertados + 1}"/>
                    <c:set var="auxPrm" value="causas_${fn:replace(prm.key,'nro_vagon_','')}"/>
                    <c:forTokens delims="," items="${param[auxPrm]}" var="falla">
                        <c:set  target="${insertarVagon}" property="nuevaCodFalla" value="${falla}"/>
                    </c:forTokens>
                </c:if>
            </c:if>
        </c:if>
    </c:forEach>
    
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    <c:set var="auxMsj" value=""/>
    <c:choose>
        <c:when test="${(insertados > 0)}">
            <div class="msj_endosado">
                <table border="0" cellspacing="0" cellpadding="2">
                    <tr>
                        <td height="30px" valign="middle">
                            <b>INSERTADOS <c:out value="${insertados}"/> VAGONES</b>
                        </td>
                     </tr>
                     <tr>
                        <td height="30px" valign="middle">
                            <c:out value="${auxMsj}" escapeXml="false"/>
                        </td>
                    </tr>
                    <tr>
                        <td valign="bottom" height="20px">
                            <a href="#" onclick="return consultarDemorasDia()">
                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a las esperas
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
                            <b>NO SE REALIZARON CAMBIOS</b>
                        </td>
                    </tr>
                    <c:if test="${(not empty insertarVagon.msjError)&&(insertarVagon.msjError!='')}">
                        <tr>
                            <td>ERROR : <br/><c:out value="${insertarVagon.msjError}"/></td>
                        </tr>
                    </c:if>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
                
  </body>    
</html>