<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Edicion de Usuario</title>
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
        
    <jsp:useBean id="editar" class="com.cerrejoncoal.sid.controladores.EditarKpi" />
    <c:set target="${editar}" property="conexion" value="${conexion}"/>
    
    <c:set target="${editar}" property="idKpiEdicion" value="${param.idKpi}" />
    <c:set target="${editar}" property="desKpiEdicion" value="${param.desKpi}" />
    <c:set target="${editar}" property="undKpiEdicion" value="${param.und}" />
    <c:if test="${not empty param.indValidacion}">
        <c:set target="${editar}" property="valorMinEdicion" value="${param.valorMin}" />    
        <c:set target="${editar}" property="valorMaxEdicion" value="${param.valorMax}" />    
    </c:if>
    <c:set target="${editar}" property="formatoKpiEdicion" value="${param.formato}" />
    
    <c:set target="${editar}" property="editar" value="true" />
            
   <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    
    <div class="cab_marco">
        <table>
            <tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr>
        </table>
    </div>
    <div class="marco_principal">
        <table border="0" cellpadding="0" cellspacing="0" width="100%" >
            <tr>
                <td>
                    <c:out value="${menu.htmlMenu}" escapeXml="false"/>
                    <c:set target="${conexion}" property="cerrarConexion" value="true" />
                </td>
            </tr>
            <tr><td class="spacer2"></td></tr>
            <tr>
                <td>
                    <div class="opc_admin">
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">
                                    EDICION DE INDICADOR <c:out value="${param.idKpi}" />
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/usuarios.png" alt="Usuarios" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Confirmaci&oacute;n de edici&oacute;n de indicador
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <c:choose>
                        <c:when test="${(editar.numKpisEditados>0)}">
                            <div class="msj_endosado">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td height="30px" valign="middle">
                                            <b>SE HA REALIZADO CORRECTAMENTE LA EDICION DEL INDICADOR</b>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="admin_kpis.jsp">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a los indicadores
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
                                            <b>NO SE REALIZARON MODIFICACIONES AL INDICADOR <c:out value="${param.idKpi}" /></b>
                                        </td>
                                    </tr>
                                    <c:if test="${(not empty editar.msjError)&&(editar.msjError!='')}">
                                        <tr>
                                            <td>ERROR : <br/><c:out value="${editar.msjError}"/></td>
                                        </tr>
                                    </c:if>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="editar_kpi.jsp?idKpi=<c:out  value="${param.idKpi}" />">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a la edici&oacute;n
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