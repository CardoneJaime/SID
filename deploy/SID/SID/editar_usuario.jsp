<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Edición Usuario SID</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/tablesorter/style.css"  rel="stylesheet" type="text/css" />

    <script src="js/SpryMenuBar.js" type="text/javascript"></script>
    <script language="JavaScript" type="text/JavaScript" src="js/jquery.js"></script>
    <script language="JavaScript" type="text/JavaScript" src="js/jquery.tablesorter.js"></script>
    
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
    <c:set var="opcionesMenu" value="${menu.allOpcionesMenu}"/>
    
    <jsp:useBean id="consultarUsuario" class="com.cerrejoncoal.sid.controladores.ConsultarUsuarios"/>
    <c:set target="${consultarUsuario}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarUsuario}" property="usuarioBusqueda" value="${param.usuario}"/>
    <c:set var="usuario" value="${consultarUsuario.usuario}"/>
    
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
                    <c:choose>
                        <c:when test="${usuario.indActivo=='S'}">
                            <c:set var = "auxCk" value="checked='checked'"/>
                            <c:set var = "auxClase" value="class='msj_info'"/>
                        </c:when>
                        <c:otherwise>
                            <c:set var = "auxCk" value=""/>
                            <c:set var = "auxClase" value="class='msj_alert'"/>
                        </c:otherwise>
                    </c:choose>
                    <table  width="100%" <c:out value="${auxClase}" escapeXml="false"/>>
                        <tr>
                            <td>
                                <b>INFORMACION GENERAL DEL USUARIO.</b>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <label><b>USUARIO:</b> </label>
                                       <c:out value="${usuario.usuario}"/> 
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <label><b>ACTIVO:</b> </label>
                                <c:out value="${usuario.indActivo}"/>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <label><b>REGISTRO:</b></label> 
                                <c:out value="${usuario.usrRegistro}"/> 
                                <c:out value="${usuario.fecRegistro}"/>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td valign="bottom" height="20px">
                    <a href="#" onclick="javascript:history.back();">
                    <img src="img/atras.png" alt="Volver" align="middle"/> Volver a los usuarios
                    </a>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <jsp:useBean id="consultar" class="com.cerrejoncoal.sid.controladores.ConsultarActividades"/>
                    <c:set target="${consultar}" property="conexion" value = "${conexion}"/>
                    <c:set target="${consultar}" property="usuarioBusqueda" value = "${param.usuario}"/>
                    
                    <form id="frm_nuevo" action="set_editar_usuario.jsp" method="post">
                        <table border="0" width="99.5%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" width="60px">
                                    ESTADO
                                </td>
                                <td width="20px" valign="middle">
                                    <input type="checkbox" id="activo" name="activo" 
                                    <c:out value="${auxCk}" escapeXml="false"/>/>
                                </td>
                                <td width="220px"> ACTIVO</td>
                                <td align="right">
                                    <input type="hidden" id="usuario" name="usuario" value="<c:out value="${usuario.usuario}"/>"/>
                                    <input type="submit" id="editar" value="Editar Usuario" class="boton"/>
                                </td>
                            </tr>
                            <tr><td class="spacer1" colspan="4"></td></tr>
                            <tr>
                                <td class="titulo1" valign="middle" height="25px" colspan="4">
                                    OPCION POR DEFECTO
                                </td>
                            </tr>
                            <tr>
                                <td colspan="4">
                                    <select id="codOpcionDefecto" name="codOpcionDefecto">
                                        <option value="0">
                                            (Ninguna)
                                        </option>
                                        <c:forEach var="aux" items="${opcionesMenu}">
                                            <option value="<c:out value="${aux.codOpcion}"/>">
                                                <c:out value="${aux.desOpcion1}"/>
                                            </option>
                                        </c:forEach>
                                    </select>
                                </td>
                            </tr>
                            <tr><td class="spacer1" colspan="4"></td></tr>
                            <tr>
                                <td class="titulo1" valign="middle" height="25px" colspan="4">
                                    ASIGNACION DE ACTIVIDADES
                                </td>
                            </tr>
                        </table>
                        <table class="tablesorter" cellspacing="1" width="99.5%">
                            <thead>
                            <tr>
                                <th width="60px">ASIGNAR</th>
                                <th>ACTVIDAD</th>
                                <th width="65px">ACTIVA</th>
                                <th width="115px">FEC ASIGNACION</th>
                                <th width="115px">ASIGNADA POR</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="aux" items="${consultar.actividadesUsuario}" varStatus="i">
                                <c:choose>
                                    <c:when test="${not empty aux.usuario}">
                                        <c:set var = "auxCk" value="checked='checked'"/>
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var = "auxCk" value=""/>
                                    </c:otherwise>
                                </c:choose>
                                <tr>
                                    <td align="center">
                                        <input type="checkbox" id="act_<c:out value="${aux.codActividad}"/>"
                                               name="act_<c:out value="${aux.codActividad}"/>" 
                                               <c:out value="${auxCk}" escapeXml="false"/>
                                               />
                                    </td>
                                    <td><c:out value="${aux.desActividad}"/></td>
                                    <td align="center"><c:out value="${aux.indActivo}"/></td>
                                    <td align="center"><c:out value="${aux.fecRegistro}"/></td>
                                    <td align="center"><c:out value="${aux.usrRegistro}"/></td>
                                    
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </form>
                </td>
            </tr>
        </table>
        <script type="text/javascript">
            document.getElementById("codOpcionDefecto").value = <c:out value="${usuario.codOpcionDefecto}"/>
        </script>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    <script type="text/javascript">
        $.tablesorter.defaults.widgets = ['zebra'];
        $(".tablesorter").tablesorter({
                headers:{0:{sorter:false}}//No ordenar por icono
        });
    </script>    
    
  </body>
</html>