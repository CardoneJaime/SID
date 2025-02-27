<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Editar Eventos Cargue de Buques</title>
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
    
    <jsp:useBean id="consultarBuques" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarCargueBuques"/>
    <c:set target="${consultarBuques}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarBuques}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:set var="buques" value="${consultarBuques.cargueBuques}"/>
    <c:set var="buqueEvento" value="${consultarBuques.buqueEvento}"/>
    
    <c:set var="numBuques" value="0"/>
    <c:set var="numEditados" value="0"/>
    
    <c:forEach var="aux" items="${buques}" varStatus="stat">
        <c:if test="${not empty aux.nroSlate}">
            <c:set var="numBuques" value="${numBuques + 1}"/>
        </c:if>
    </c:forEach>
    <c:choose>
        <c:when test="${(numBuques > 0)||(not empty buqueEvento)}">
            <jsp:useBean id="editarEventos" class="com.cerrejoncoal.sid.controladores.programacionBuques.EditarCargueBuques"/>
            <c:set target="${editarEventos}" property="conexion" value="${conexion}"/>
            <c:set target="${editarEventos}" property="fechaEdicion" value="${param.fechaReporte}"/>
            <c:set target="${editarEventos}" property="eventosEdicion" value="${param.eventos}"/>
            <c:set var="numEditados" value="${editarEventos.numBuquesEditados}"/>
        </c:when>
        <c:otherwise>
            <jsp:useBean id="insertar" class="com.cerrejoncoal.sid.controladores.programacionBuques.InsertarCargueBuques"/>
            <jsp:useBean id="nuevoEvento" class="com.cerrejoncoal.sid.beans.programacionBuques.CargueBuqueBean"/>
            <c:set target="${insertar}" property="conexion" value="${conexion}"/>
            
            <c:set target="${nuevoEvento}" property="fechaIngreso" value="${param.fechaReporte}"/>
            <c:set target="${nuevoEvento}" property="eventos" value="${param.eventos}"/>
            <c:set target="${insertar}" property="nuevoEvento" value="${nuevoEvento}"/>
            <c:set var="numEditados" value="${insertar.numBuquesInsertados}"/>
        </c:otherwise>
    </c:choose> 
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td>
                <c:choose>
                    <c:when test="${numEditados > 0}">
                        <div class="msj_endosado">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>SE HAN ACTUALIZADO LOS EVENTOS </b>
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
                                        <b>NO FUE POSIBLE REALIZAR LA ACTUALIZACION</b>
                                    </td>
                                </tr>
                                <c:if test="${(not empty editarEventos.msjError)&&(editarEventos.msjError!='')}">
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${editarEventos.msjError}"/></td>
                                    </tr>
                                </c:if>
                                <c:if test="${(not empty insertar.msjError)&&(insertar.msjError!='')}">
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${insertar.msjError}"/></td>
                                    </tr>
                                </c:if>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
                
                <table border="0" cellpadding="0" cellspacing="0" align="center">
                    <tr><td class="spacer1" colspan="3"></td></tr>
                    <tr>
                       <td align="center" width="150px">
                            <input type="button" value="Volver al Listado" style="width:120px" class="boton"
                                   onclick="consultarCargueBuques()" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
    
  </body>    
</html>