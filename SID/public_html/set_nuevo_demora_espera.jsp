<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Programación de Buques</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" /> 
    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    <c:set var="auxMenu" value="${menu.htmlMenu}"/>
    
    <jsp:useBean id="consultarDemoras" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarDemorasEsperas"/>
    <c:set target="${consultarDemoras}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarDemoras}" property="condiciones" value=" AND COD_EVNT='${param.codigo}'"/>
    <c:forEach var="aux" items="${consultarDemoras.demorasEsperas}">
        <c:set var="demora" value="${aux}"/>
    </c:forEach>
    
    <c:if test="${empty demora}">
    
        <jsp:useBean id="nuevaDemora" class="com.cerrejoncoal.sid.beans.demorasEsperas.DemoraEsperaBean"/>
        
        <c:set target="${nuevaDemora}" property="tipo" value="${param.nuevoTipo}"/>
        <c:set target="${nuevaDemora}" property="codigo" value="${param.codigo}"/>
        <c:set target="${nuevaDemora}" property="descripcion" value="${param.descripcion}"/>
        <c:choose>
            <c:when test="${empty param.indAfectaCargue}">
                <c:set target="${nuevaDemora}" property="indAfectaCargue" value="N"/>
            </c:when>
            <c:otherwise>
                <c:set target="${nuevaDemora}" property="indAfectaCargue" value="S"/>
            </c:otherwise>
        </c:choose>
        <c:choose>
            <c:when test="${empty param.indAfectaDescargue}">
                <c:set target="${nuevaDemora}" property="indAfectaDescargue" value="N"/>
            </c:when>
            <c:otherwise>
                <c:set target="${nuevaDemora}" property="indAfectaDescargue" value="S"/>
            </c:otherwise>
        </c:choose>
        
        <c:set target="${nuevaDemora}" property="codigoEquipo" value="${param.equipo}"/>
        
        <jsp:useBean id="insertar" class="com.cerrejoncoal.sid.controladores.demorasEsperas.InsertarDemoraEspera"/>
        <c:set target="${insertar}" property="conexion" value="${conexion}" />
        <c:set target="${insertar}" property="nuevaDemoraEspera" value="${nuevaDemora}" />
    </c:if>
    
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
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
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <c:choose>
                        <c:when test="${not empty demora}">
                            <div class="msj_alert">
                                <table border="0" cellspacing="0" cellpadding="4" width="100%">
                                    <tr>
                                        <td valign="middle" height="30px">
                                            <b>YA EXITE UN DEMORA CON EL CODIO: </b> <c:out value="${demora.codigo} - ${param.desEvento}"/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="demoras_esperas.jsp?">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a demoras y esperas
                                            </a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </c:when>
                        <c:when test="${insertar.numInsertadas > 0}">
                            <div class="msj_endosado">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td height="30px" valign="middle" width="100%">
                                            <b>SE HA REGISTRADO LA DEMORA: </b>
                                            <c:out value="${nuevaDemora.codigo} - ${nuevaDemora.descripcion}"/><br/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="demoras_esperas.jsp?">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a demoras y esperas
                                            </a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="msj_alert">
                                <table border="0" cellspacing="0" cellpadding="4" width="100%">
                                    <tr>
                                        <td valign="middle" height="30px">
                                            <b>NO FUE PROSIBLE REGISTRAR LA DEMORA: </b>
                                               <c:out value="${param.codigo} - ${param.descripcion}"/>
                                        </td>
                                    </tr>
                                    <c:if test="${(not empty insertar.msjError)&&(insertar.msjError!='')}">
                                        <tr>
                                            <td>ERROR : <br/><c:out value="${insertar.msjError}"/></td>
                                        </tr>
                                    </c:if>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="demoras_esperas.jsp?">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a demoras y esperas
                                            </a>
                                        </td>
                                    </tr>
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