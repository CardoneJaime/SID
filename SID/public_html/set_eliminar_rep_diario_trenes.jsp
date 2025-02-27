<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Datos Reporte Diario Trenes</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    <c:set var="auxMenu" value="${menu.htmlMenu}" />
        
    <jsp:useBean id="eliminarTrenes" class="com.cerrejoncoal.sid.controladores.infoDiarioTrenes.EliminarInfoTrenes"/>
    <c:set target="${eliminarTrenes}" property="conexion" value="${conexion}"/>
    <c:set target="${eliminarTrenes}" property="fechaEliminar" value="${param.fechaReporte}"/>
    <c:set target="${eliminarTrenes}" property="usrElimina" value="${sessionScope.usuario}"/>
    <c:set var="count" value="0"/>
    <c:set var="auxMsj" value=""/>
    <c:choose>
        <c:when test="${param.ind_trenes_agua == 'S'}">
            <c:set target="${eliminarTrenes}" property="eliminarInfoAgua" value="true"/>
        </c:when>
        <c:when test="${param.diesel}">
            <c:set target="${eliminarTrenes}" property="eliminarInfoDiesel" value="true"/>
        </c:when>        
        <c:otherwise>
            <c:set target="${eliminarTrenes}" property="eliminarInfoTrenes" value="true"/>
        </c:otherwise>
    </c:choose>
    <c:set var="count" value="${eliminarTrenes.numEliminados}"/>
        
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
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
            <tr><td class="spacer1"></td></tr>
        </table>
        
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr><td class="spacer1_5" colspan="2"></td></tr>
            <tr>
                <td>
                    <c:choose>
                        <c:when test="${count > 0}">
                            <div class="msj_endosado">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td height="30px" valign="middle">
                                            <b>SE HAN ELIMINADO LOS DATOS DE TRENES DE TRABAJO PARA EL DIA: <c:out value="${param.fechaReporte}"/></b>
                                        </td>
                                     </tr>
                                     <tr>
                                        <td height="30px" valign="middle">
                                            <b>Registros eliminados:</b> <c:out value="${count}"/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="rep_diario_trenes.jsp">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a datos trenes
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
                                        <td height="20px" valign="middle">
                                            <b>NO SE ELIMINARON DATOS DE TRENES DE TRABAJO PARA EL DIA: <c:out value="${param.fechaReporte}"/></b>
                                        </td>
                                    </tr>
                                    <c:if test="${(not empty eliminarTrenes.msjError)&&(eliminarTrenes.msjError!='')}">
                                        <tr>
                                            <td>ERROR : <br/><c:out value="${eliminarTrenes.msjError}"/></td>
                                        </tr>
                                    </c:if>
                                    <td valign="bottom" height="20px">
                                            <a href="rep_diario_trenes.jsp">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a datos trenes
                                            </a>
                                        </td>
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