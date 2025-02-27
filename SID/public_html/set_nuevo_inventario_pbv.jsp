<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Invetario Pbv</title>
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
    
    <jsp:useBean id="nuevaCalidad" class="com.cerrejoncoal.sid.beans.programacionBuques.CalidadBean"/>
    <c:set target="${nuevaCalidad}" property="calidad" value="${param.calidad}"/>
    <c:set target="${nuevaCalidad}" property="fecha" value="${param.fecha}"/>
    <c:set target="${nuevaCalidad}" property="toneladas" value="${param.toneladas - param.actToneladas}"/>
    
    <jsp:useBean id="insertarInv" class="com.cerrejoncoal.sid.controladores.programacionBuques.InsertarInventarioCalidad"/>
    <c:set target="${insertarInv}" property="conexion" value="${conexion}"/>
    <c:set target="${insertarInv}" property="nuevaCalidad" value="${nuevaCalidad}"/>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
                    
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td>
                <c:choose>
                    <c:when test="${insertarInv.numCalidadesInsertadas > 0}">
                        <div class="msj_endosado">
                            <table border="0" cellspacing="0" cellpadding="2">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>SE HA INGRESADO CORRECTAMENTE EL REGISTRO DE CALIDAD </b>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td height="30px" valign="middle">
                                        Calidad: <c:out value="${param.calidad}"/><br/>
                                        Toneladas Reales: <c:out value="${param.toneladas}"/>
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
                                        <b>NO FUE POSIBLE INGRESAR EL REGITRO DE CALIDAD</b>
                                    </td>
                                </tr>
                                <c:if test="${(not empty insertarInv.msjError)&&(insertarInv.msjError!='')}">
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${insertarInv.msjError}"/></td>
                                    </tr>
                                </c:if>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
        <tr>
            <td>
                <table border="0" align="center">
                    <tr><td class="spacer1_5" colspan="2"></td></tr>
                    <tr>
                        <td align="center" width="150px">
                            <input type="button" value="Volver al Listado" style="width:120px" class="boton"
                                   onclick="consultarInventario()" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
   
  </body>    
</html>