<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Eliminar Eventos Cargue de Buques</title>
        
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    

    <jsp:useBean id="editarEventos" class="com.cerrejoncoal.sid.controladores.programacionBuques.EditarCargueBuques"/>
    <c:set target="${editarEventos}" property="conexion" value="${conexion}"/>
    <c:set target="${editarEventos}" property="fechaEdicion" value="${param.fechaReporte}"/>
    <c:set target="${editarEventos}" property="eventosEdicion" value=""/>
    <c:set var="numEditados" value="${editarEventos.numBuquesEditados}"/>
       
    <jsp:useBean id="eliminar" class="com.cerrejoncoal.sid.controladores.programacionBuques.EliminarCargueBuques" />
    <c:set target="${eliminar}" property="conexion" value="${conexion}"/>
    <c:set target="${eliminar}" property="fechaEliminar" value="${param.fechaReporte}"/>
    
    <c:set target="${eliminar}" property="eliminarBuqueEvento" value="true" />

    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
    <table border="0" cellpadding="0" cellspacing="0" width="100%" >
        <tr>
            <td>
                <c:choose>
                    <c:when test="${numEditados > 0}">
                        <c:redirect url="consultar_cargue_buques.jsp">
                            <c:param name="fechaReporte" value="${param.fechaReporte}"/>
                        </c:redirect>
                    </c:when>
                    <c:otherwise>
                        <div class="msj_alert">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>NO FUE POSIBLE ELIMINAR LOS EVENTOS DE CARGUE DE BUQUES</b>
                                    </td>
                                </tr>
                                <c:if test="${(not empty editarEventos.msjError)&&(editarEventos.msjError!='')}">
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${editarEventos.msjError}"/></td>
                                    </tr>
                                </c:if>
                                <c:if test="${(not empty eliminar.msjError)&&(eliminar.msjError!='')}">
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${eliminar.msjError}"/></td>
                                    </tr>
                                </c:if>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </table>
    
  </body>
</html>