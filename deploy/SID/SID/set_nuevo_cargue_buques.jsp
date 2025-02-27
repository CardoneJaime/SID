<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Nuevo Cargue de Buques</title>
        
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
       
    <jsp:useBean id="nuevo" class="com.cerrejoncoal.sid.controladores.programacionBuques.InsertarCargueBuques" />
    <c:set target="${nuevo}" property="conexion" value="${conexion}"/>
    <c:set target="${nuevo}" property="usrDigitador" value="${sessionScope.usuario}" />
    <c:set target="${nuevo}" property="nuevosCargueBuques" value="${buques}" />

    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
    <table border="0" cellpadding="0" cellspacing="0" width="100%" >
        <tr>
            <td>
                <c:choose>
                    <c:when test="${nuevo.numBuquesInsertados > 0}">
                        <c:redirect url="consultar_cargue_buques.jsp">
                            <c:param name="fechaReporte" value="${param.fechaReporte}"/>
                        </c:redirect>
                    </c:when>
                    <c:otherwise>
                        <div class="msj_alert">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>NO FUE POSIBLE OBTENER LOS DATOS DE CARGUE DE BUQUES</b>
                                    </td>
                                </tr>
                                <c:if test="${(not empty nuevo.msjError)&&(nuevo.msjError!='')}">
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${nuevo.msjError}"/></td>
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