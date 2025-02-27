<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Programación Bques</title>
    <%response.setHeader("Cache-uControl","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "eliminar" class = "com.cerrejoncoal.sid.controladores.buquesSuministro.EliminarProgramacionBuque" scope="page" />
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <c:set target="${eliminar}" property="conexion" value="${conexion}" />
    <c:set target="${eliminar}" property="slateEliminar" value="${param.slate}" />
    <c:set target="${eliminar}" property="eliminarBuque" value="true" />
    
    <c:choose>
        <c:when test="${eliminar.numBuquesEliminados > 0}">
            <div class="msj_endosado">
                <table border="0" cellspacing="0" cellpadding="2">
                    <tr>
                        <td height="30px" valign="middle">
                            <b>SE HA ELIMINADO CORRECTAMENTE LA PROGRAMACION DEL BUQUE <c:out value="${param.slate}" /></b>
                        </td>
                     </tr>
                </table>
            </div>
            
        </c:when>
        <c:otherwise>
            <div class="msj_alert">
                <table border="0" cellspacing="0" cellpadding="2">
                    <tr>
                        <td height="20px" valign="middle">
                            <b>NO FUE POSIBLE ELIMINAR LA PROGRAMACION DEL BUQUE <c:out value="${param.slate}" /></b>
                        </td>
                    </tr>
                    <c:if test="${(not empty eliminar.msjError)&&(eliminar.msjError!='')}">
                        <tr>
                            <td>ERROR : <br/><c:out value="${eliminar.msjError}"/></td>
                        </tr>
                    </c:if>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
    
    <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1" colspan="3"></td></tr>
        <tr>
            <td width="180px" align="center" valign="middle">
                <c:choose>
                    <c:when test="${param.otros == 'S'}">
                        <input type="button" value="Volver al Listado" class="boton" style="width:130px"
                               onclick="consultarOtrosBuques()" />
                    </c:when>
                    <c:otherwise>
                        <input type="button" value="Volver al Listado" class="boton" style="width:130px"
                               onclick="consultarBuques()" />
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </table>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>