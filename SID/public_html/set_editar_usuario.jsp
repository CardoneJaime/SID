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
        
    <c:if test="${not empty param.usuario}">
        <jsp:useBean id="consultarUsuario" class="com.cerrejoncoal.sid.controladores.ConsultarUsuarios"/>
        <c:set target="${consultarUsuario}" property="conexion" value="${conexion}"/>
        <c:set target="${consultarUsuario}" property="usuarioBusqueda" value="${param.usuario}"/>
        <c:set var="usuario" value="${consultarUsuario.usuario}"/>
        
        <jsp:useBean id="editar" class="com.cerrejoncoal.sid.controladores.EditarUsuario" />
        <c:set target="${editar}" property="conexion" value="${conexion}"/>
        
        <c:set target="${editar}" property="usuarioEdicion" value="${param.usuario}" />
        
        <c:choose>
            <c:when test="${(empty param.activo)&&(usuario.indActivo=='S')}">
                <c:set target="${editar}" property="activarUsuario" value="false" />
            </c:when>
            <c:when test="${(not empty param.activo)&&(usuario.indActivo=='N')}">
                <c:set target="${editar}" property="activarUsuario" value="true" />
            </c:when>
        </c:choose>
        <c:if test="${param.codOpcionDefecto!=usuario.codOpcionDefecto}">
            <c:set target="${editar}" property="nuevoCodOpcionDefecto" value="${param.codOpcionDefecto}" />
        </c:if>
        
        <jsp:useBean id="adminParam" class="com.cerrejoncoal.sid.controladores.AdminParametros" />
        <c:set target="${adminParam}" property="request" value="<%=request%>" />
        <c:set target="${adminParam}" property="usuario" value="${usuario.usuario}" />
        <c:set target="${adminParam}" property="usrRegistro" value="${sessionScope.usuario}"/>
        
        <c:set target="${editar}" property="nuevasActividades" value="${adminParam.actividadesUsuario}" />
    
    </c:if>
            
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
                                    EDICION DE USUARIO
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/usuarios.png" alt="Usuarios" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Confirmaci&oacute;n de edici&oacute;n de usuario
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
                        <c:when test="${(editar.numUsuariosEditados>0)||(editar.numActInsertadas>0)||(editar.numActEliminadas>0)}">
                            <div class="msj_endosado">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td height="30px" valign="middle">
                                            <b>SE HA REALIZADO CORRECTAMENTE LA EDICION DEL USUARIO  
                                            <c:out value="${usuario.usuario}"/></b><br/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left">
                                            Insertadas <c:out value="${editar.numActInsertadas}"/> actividades.
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left">
                                            Eliminadas <c:out value="${editar.numActEliminadas}"/> actividades.
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="admin_usuarios.jsp">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a los usuarios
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
                                            <b>NO SE REALIZARON MODIFICACIONES AL USUARIO <c:out value="${param.usuario}"/></b>
                                        </td>
                                    </tr>
                                    <c:if test="${(not empty editar.msjError)&&(editar.msjError!='')}">
                                        <tr>
                                            <td>ERROR : <br/><c:out value="${editar.msjError}"/></td>
                                        </tr>
                                    </c:if>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="editar_usuario.jsp?usuario=<c:out  value="${param.usuario}" />">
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