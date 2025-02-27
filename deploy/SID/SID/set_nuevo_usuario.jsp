<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Nuevo Usuario</title>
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
        <jsp:useBean id="nuevoUsuario" class="com.cerrejoncoal.sid.beans.UsuarioBean" />
        <jsp:useBean id="insertar" class="com.cerrejoncoal.sid.controladores.InsertarUsuario" />
        <c:set target="${insertar}" property="conexion" value="${conexion}"/>
        
        <c:set target="${nuevoUsuario}" property="usuario" value="${param.usuario}" />
        <c:set target="${nuevoUsuario}" property="usrRegistro" value="${sessionScope.usuario}"/>
        <c:set target="${nuevoUsuario}" property="codOpcionDefecto" value="${param.codOpcionDefecto}"/>
        
        <c:set target="${insertar}" property="nuevoUsuario" value="${nuevoUsuario}" />
        
        <c:if test="${insertar.numUsuariosInsertados > 0}">
            <jsp:useBean id="adminParam" class="com.cerrejoncoal.sid.controladores.AdminParametros" />
            <c:set target="${adminParam}" property="request" value="<%=request%>" />
            <c:set target="${adminParam}" property="usuario" value="${nuevoUsuario.usuario}" />
            <c:set target="${adminParam}" property="usrRegistro" value="${sessionScope.usuario}"/>
            
            <c:set target="${insertar}" property="nuevasActividades" value="${adminParam.actividadesUsuario}" />
        </c:if>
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
                                    REGISTRO DE USUARIO
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/usuarios.png" alt="Usuarios" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Confirmaci&oacute;n de registro de usuario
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
                        <c:when test="${insertar.numUsuariosInsertados>0}">
                            <div class="msj_endosado">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td height="30px" valign="middle" width="100%">
                                            <b>SE HA REGISTRADO CORRECTAMENTE EL USUARIO  
                                            <c:out value="${nuevoUsuario.usuario}"/></b><br/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left">
                                            CON <c:out value="${insertar.numActInsertadas}"/> ACTIVIDADES.
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="admin_usuarios.jsp?codActividad=5">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a los usuarios
                                            </a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="msj_alert">
                                <table border="0" cellspacing="0" cellpadding="4" width="100%">
                                    <tr>
                                        <td valign="middle" height="30px">
                                            <b>NO FUE PROSIBLE REGISTRAR EL USUARIO <c:out value="${param.usuario}"/></b>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>ERROR : <br/><c:out value="${insertar.msjError}"/></td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="nuevo_usuario.jsp?codActividad=5">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a nuevo usuario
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