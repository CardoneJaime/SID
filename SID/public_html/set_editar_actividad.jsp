<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Edicion de Actividad</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
        
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page"/>
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
        
    <c:if test="${not empty param.codActividadEdicion}">
        <jsp:useBean id="consultarActividad" class="com.cerrejoncoal.sid.controladores.ConsultarActividades"/>
        <c:set target="${consultarActividad}" property="conexion" value="${conexion}"/>
        <c:set target="${consultarActividad}" property="codActividadBusqueda" value="${param.codActividadEdicion}"/>
        <c:set var="actividad" value="${consultarActividad.actividad}"/>
        
        <jsp:useBean id="editar" class="com.cerrejoncoal.sid.controladores.EditarActividad" />
        <c:set target="${editar}" property="conexion" value="${conexion}"/>
        
        <c:set target="${editar}" property="codActividadEdicion" value="${param.codActividadEdicion}" />
        
        <c:choose>
            <c:when test="${empty param.activo}">
                <c:set target="${editar}" property="indActivoEdicion" value="N" />
            </c:when>
            <c:otherwise >
                <c:set target="${editar}" property="indActivoEdicion" value="S" />
            </c:otherwise>
        </c:choose>
        <c:set target="${editar}" property="desActividadEdicion" value="${param.desActividad}" />
        <c:set target="${editar}" property="editarActividad" value="true" />
        
        <jsp:useBean id="adminParam" class="com.cerrejoncoal.sid.controladores.AdminParametros" />
        <c:set target="${adminParam}" property="request" value="<%=request%>" />
        <c:set target="${adminParam}" property="codActividad" value="${actividad.codActividad}" />
        <c:set target="${adminParam}" property="usrRegistro" value="${sessionScope.usuario}"/>
        
        <c:set target="${editar}" property="eliminarUsuarios" value="${adminParam.actividadesUsuario}" />
    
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
                </td>
            </tr>
            <tr><td class="spacer2"></td></tr>
            <tr>
                <td>
                    <div class="opc_admin">
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">
                                    EDICION DE ACTIVIDAD
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/actividades.png" alt="Actividades" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Confirmaci&oacute;n de edici&oacute;n de actividad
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
                        <c:when test="${(editar.numActividadesEditadas>0)||(editar.numUsuariosEliminados>0)}">
                            <div class="msj_endosado">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td height="25px" valign="middle">
                                            <b>SE HA REALIZADO CORRECTAMENTE LA EDICION DE LA ACTIVIDAD</b><br/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td height="30px" valign="middle">
                                            <c:choose>
                                                <c:when test="${editar.numActividadesEditadas>0}">
                                                    <b>DESCRIPCION:</b> <c:out value="${param.desActividad}"/><br/>
                                                    <b>ACTIVO:</b> <c:out value="${editar.indActivoEdicion}"/>
                                                </c:when>    
                                                <c:otherwise>
                                                    <b>DESCRIPCION:</b> <c:out value="${actividad.desActividad}"/><br/>
                                                    <b>ACTIVO:</b> <c:out value="${actividad.indActivo}"/>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left">
                                            <b>USUARIOS ELIMINADOS:</b> <c:out value="${editar.numUsuariosEliminados}"/> usuarios.
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="admin_actividades.jsp">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a las actividades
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
                                            <b>NO SE REALIZARON MODIFICACIONES A LA ACTVIDAD: <c:out value="${actividad.desActividad}"/></b>
                                        </td>
                                    </tr>
                                    <c:if test="${(not empty editar.msjError)&&(editar.msjError!='')}">
                                        <tr>
                                            <td>ERROR : <br/><c:out value="${editar.msjError}"/></td>
                                        </tr>
                                    </c:if>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="editar_actividad.jsp?codActividadEdicion=<c:out  value="${param.codActividadEdicion}" />">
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
        <c:set target="${conexion}" property="cerrarConexion" value="true" />

    </div>
    <div class="pie_marco">
    </div>
  </body>
</html>