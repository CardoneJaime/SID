<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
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
    
    <jsp:useBean id="eliminarPlanes" class="com.cerrejoncoal.sid.controladores.planesMDC.EliminarPlanesMDC"/>
    <c:set target="${eliminarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${eliminarPlanes}" property="usrElimina" value="${sessionScope.usuario}"/>
    
    <c:set var="count" value="0"/>
    <c:set var="auxMsj" value=""/>
    <c:set target="${eliminarPlanes}" property="eliminarPlanesDiarios" value="${pageContext.request}"/>
    <c:set var="count" value="${eliminarPlanes.numEliminados}"/>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td>
                <c:choose>
                    <c:when test="${count > 0}">
                        <div class="msj_endosado">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>SE HAN ELIMINADOS LOS PLANES</b>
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
                                        <b>NO SE ELIMINARON PLANES</b>
                                    </td>
                                </tr>
                                <c:if test="${(not empty eliminarPlanes.msjError)&&(eliminarPlanes.msjError!='')}">
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${eliminarPlanes.msjError}"/></td>
                                    </tr>
                                </c:if>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </table>
     <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1" colspan="3"></td></tr>
        <tr>
           <td align="center" width="170px">
                <input type="button" value="Volver a los planes" style="width:150px" class="boton"
                       onclick="consultarPlanes()" />
            </td>
        </tr>
    </table>
  </body>    
</html>