<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Nuevo Usuario SID</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <link href="css/tablesorter/style.css"  rel="stylesheet" type="text/css" />
    
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    <script language="JavaScript" type="text/JavaScript" src="js/jquery.js"></script>
    <script language="JavaScript" type="text/JavaScript" src="js/jquery.tablesorter.js"></script>
    
    <script type="text/javascript">
        function validar(){
            var usuario = document.getElementById("usuario").value;
            if(valUsuario.validate()){
                return confirm("Está seguro de registrar al usuario "+usuario+"?");
            }
            return false;
        }
    </script>    
  </head>

  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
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
    <c:set var="auxMenu" value="${menu.htmlMenu}" />
    <c:set var="opcionesMenu" value="${menu.allOpcionesMenu}"/>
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
                                    NUEVO USUARIO
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/usuarios.png" alt="Usuarios" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    El usuario debe estar activo en la red Cerrej&oacute;n
                                </td>
                            </tr>
                        </table>
                    </div>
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
                    <form id="frm_nuevo" action="set_nuevo_usuario.jsp" method="post" onsubmit="return validar()">
                        <table border="0" width="420px" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="15px">
                                    USUARIO
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <span id="valUsuario">
                                        <input type="text" id="usuario" name="usuario" 
                                               style="width:100px" class="tabla_kpi_text_l" onfocus="valUsuario.reset()"/>
                                        <input type="submit" id="registrar" value="Registrar" class="boton2"/>
                                        &nbsp;&nbsp;
                                        <span id="msjRequerido" class="textfieldRequiredMsg">
                                            Debe ingresar un usuario
                                        </span>
                                    </span>
                                    <script type="text/javascript">
                                        var valUsuario = new Spry.Widget.ValidationTextField("valUsuario","none", {useCharacterMasking:false, validateOn:["submit"]});
                                    </script>
                                </td>
                            </tr>
                            <tr><td class="spacer1_5"></td></tr>
                            <tr>
                                <td class="titulo1" valign="middle" height="25px">
                                    OPCION POR DEFECTO
                                </td>
                            </tr>
                            <tr>
                                <td>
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
                            <tr><td class="spacer1_5"></td></tr>
                            <tr>
                                <td class="titulo1" valign="middle" height="25px">
                                    ASIGNACION DE ACTIVIDADES
                                </td>
                            </tr>
                        </table>
                        <table class="tablesorter" cellspacing="1">
                            <thead>
                            <tr>
                                <th width="30px">COD.</th>
                                <th width="300px">ACTVIDAD</th>
                                <th width="50px">ACTIVA</th>
                                <th width="50px">ASIGNAR</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="aux" items="${consultar.actividades}" >
                                <tr>
                                    <td align="center"><c:out value="${aux.codActividad}"/></td>
                                    <td><c:out value="${aux.desActividad}"/></td>
                                    <td align="center"><c:out value="${aux.indActivo}"/></td>
                                    <td align="center">
                                        <input type="checkbox" id="act_<c:out value="${aux.codActividad}"/>"
                                               name="act_<c:out value="${aux.codActividad}"/>" />
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </form>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    <script type="text/javascript">
        $.tablesorter.defaults.widgets = ['zebra'];
        $(".tablesorter").tablesorter({
                headers:{3:{sorter:false}}//No ordenar por icono
        });
    </script>    
    
  </body>
</html>