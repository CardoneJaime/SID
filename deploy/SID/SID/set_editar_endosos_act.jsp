<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Edicion</title>
        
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
    
    <c:if test="${not empty param.cod_endoso}">
        <jsp:useBean id="editar" class="com.cerrejoncoal.sid.controladores.EditarEndoso" />
        <c:set target="${editar}" property="conexion" value="${conexion}"/>
        
        <c:set target="${editar}" property="fecEndosoAnterior" value="${param.fec_endoso_ant}" />
        <c:set target="${editar}" property="horaEndosoAnterior" value="${param.hor_endoso_ant}" />
        <c:set target="${editar}" property="codEndosoEdicion" value="${param.cod_endoso}" />
        <c:set target="${editar}" property="horaEndosoEdicion" value="${param.hor_endoso}" />
        <c:set target="${editar}" property="codJustificacionEdicion" value="${param.cod_justificacion}" />
        <c:set target="${editar}" property="usrEdicion" value="${sessionScope.usuario}" />
        
        <c:set target="${editar}" property="editar" value="true" />
    
    </c:if>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
    <c:choose>
        <c:when test="${editar.numEndososEditados > 0}">
            <div class="msj_endosado">
                <table border="0" cellspacing="0" cellpadding="2">
                    <tr>
                        <td height="30px" valign="middle">
                            <b>SE HA REALIZADO CORRECTAMENTE LA EDICION DE LA HORA DE ENDOSO.
                            </b>
                        </td>
                    </tr>
                    <tr>
                        <td valign="bottom" height="20px">
                            <a href="#" onclick="consultarEndosos(true)">
                            <img src="img/atras.png" alt="Volver" align="middle" /> Volver al endoso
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
                            <b>NO FUE POSIBLE REALIZAR LA EDICION</b>
                        </td>
                    </tr>
                    <tr>
                        <td>ERROR : <br/><c:out value="${editar.msjError}"/></td>
                    </tr>
                    <tr>
                        <td valign="bottom" height="20px">
                            <a href="#" onclick="consultarEndosos(true)">
                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver al endoso
                            </a>
                        </td>
                    </tr>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
  </body>
</html>