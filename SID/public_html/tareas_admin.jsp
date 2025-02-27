<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Administración</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/calendar.css" rel="stylesheet" type="text/css" />

    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/calendar.js" type="text/javascript"></script>
    <script src="js/calendar_var.js" type="text/javascript"></script>
    
    <script type="text/javascript">
    </script>    
  </head>

  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="5" />
    
    <c:if test="${empty sessionScope.usuario}"> <c:set  target="${conexion}" property="cerrarConexion" value="true" /> <c:redirect url="msj.jsp"> <c:param name="caso" value="NO_IDENTIFICADO"/> </c:redirect> </c:if> <c:if test="${sesion.usuarioActividad == false}">
        <c:set  target="${conexion}" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="NO_AUTORIZADO"/>
        </c:redirect>
    </c:if>
    
    <c:if test="${sesion.actividadActiva == false}">
        <c:set  target="${conexion}" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="ACT_INACTIVA"/>
        </c:redirect>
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
                                    <a href="admin_usuarios.jsp">
                                        USUARIOS
                                    </a>
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/usuarios.png" alt="Usuarios" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Registro, consulta y modificaci&oacute;n de usuarios con acceso al sistema.
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <div class="opc_admin">
                        <table border="0" width="100%"  cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">
                                    <a href="admin_mail_ind.jsp">
                                        CORREO DE INDICADORES DIARIOS
                                    </a>
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/mail.png" alt="" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Enviar correo de indicadores diarios.
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <div class="opc_admin">
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">
                                    <a href="admin_actividades.jsp">
                                    ACTIVIDADES
                                    </a>
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/actividades.png" alt="Actividades" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Actividades disposibles para usuarios del sistema.
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <div class="opc_admin">
                        <table border="0" width="100%"  cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">
                                    <a href="admin_lim_endosos.jsp">
                                    LIMITES DE ENDOSO
                                    </a>
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/limite_endoso.png" alt="Limites de endoso" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Hora l&iacute;mite para actividades de endoso.
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <div class="opc_admin">
                        <table border="0" width="100%"  cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">
                                    <a href="admin_kpis.jsp">
                                    INDICADORES
                                    </a>
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/kpis.png" alt="Indicadores" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Consulta y modificación de nombres, unidades y formato de indicadores
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <div class="opc_admin">
                        <table border="0" width="100%"  cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">
                                    <a href="validar_conexiones.jsp">
                                        ESTADO DE DBLINKS
                                    </a>
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/dblink_ok.png" alt="DBLinks" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Validaci&oacute;n del estado de los DBlinks usados por SID.
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <div class="opc_admin">
                        <table border="0" width="100%"  cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">
                                    <a href="editar_endosos.jsp">
                                        EDITAR ENDOSOS
                                    </a>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Actualizar la hora de endosos endosos realizados.
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <div class="opc_admin">
                        <table border="0" width="100%"  cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">
                                    ASOCIAR PROCEDIMIENTOS
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Procedimientos asociados al endoso de datos del d&iacute;a
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
        </table>
        
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>