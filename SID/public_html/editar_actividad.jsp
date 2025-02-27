<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Edición de Actividad</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />

    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    <script type="text/javascript">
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
    
    <jsp:useBean id="consultarActividad" class="com.cerrejoncoal.sid.controladores.ConsultarActividades"/>
    <c:set target="${consultarActividad}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarActividad}" property="codActividadBusqueda" value="${param.codActividadEdicion}"/>
    <c:set var="actividad" value="${consultarActividad.actividad}"/>
    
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
                        <c:when test="${actividad.indActivo=='S'}">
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
                                <b>INFORMACION GENERAL DE LA ACTIVIDAD.</b>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <label><b>DESCRIPCION ACTUAL:</b> </label>
                                       <c:out value="${actividad.desActividad}"/> 
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <label><b>ACTIVO:</b> </label>
                                <c:out value="${actividad.indActivo}"/>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <label><b>REGISTRO:</b></label> 
                                <c:out value="${actividad.usrRegistro}"/> 
                                <c:out value="${actividad.fecRegistro}"/>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td valign="bottom" height="20px">
                    <a href="#" onclick="javascript:history.back();">
                    <img src="img/atras.png" alt="Volver" align="middle"/> Volver a las actividades
                    </a>
                </td>
            </tr>
            <tr><td class="spacer1"></td></tr>
            <tr>
                <td>
                    <form id="frm_editar" action="set_editar_actividad.jsp" method="post">
                        <table border="0" width="99.5%" cellpadding="4" cellspacing="0">
                            <tr>
                                <td valign="middle" width="75px" align="right">
                                    <label><b>DESCRIPCION</b></label>
                                </td>
                                <td valign="middle" align="left" colspan="2">
                                    <span id="valActividad">
                                        <input type="text" id="desActividad" name="desActividad" 
                                               style="width:300px" class="tabla_kpi_text_l" 
                                               value="<c:out value="${actividad.desActividad}"/>"/>
                                        &nbsp;&nbsp;
                                        <span id="msjRequerido" class="textfieldRequiredMsg">
                                            Debe ingresar un la descripci&oacute;n
                                        </span>
                                    </span>
                                    <script type="text/javascript">
                                        var valActividad = new Spry.Widget.ValidationTextField("valActividad","none", {useCharacterMasking:false, validateOn:["submit"]});
                                    </script>
                                </td>
                            </tr>
                            <tr>
                                <td align="right"><label><b>ACTIVO</b></label></td>
                                <td align="left" width="400px">
                                    <input type="checkbox" id="activo" name="activo" 
                                    <c:out value="${auxCk}" escapeXml="false"/>/>
                                </td>
                                <td align="right">
                                    <input type="hidden" id="codActividadEdicion" name="codActividadEdicion" value="<c:out value="${actividad.codActividad}"/>"/>
                                    <input type="submit" id="editar" value="Editar Actividad" class="boton"/>
                                </td>
                            </tr>
                            <tr><td class="spacer1" colspan="4"></td></tr>
                            <tr>
                                <td class="titulo1" valign="middle" height="25px" colspan="4">
                                    USUARIOS AUTORIZADOS
                                </td>
                            </tr>
                        </table>
                        <table class="tabla_comun" cellspacing="1" width="99.5%">
                            <tr>
                                <th width="20px">#</th>
                                <th >USUARIO</th>
                                <th>FEC. CREACION</th>
                                <th>CREADO POR</th>
                                <th>ELIMINAR</th>
                                
                            </tr>
                            <c:forEach var="aux" items="${consultarActividad.usuariosActividad}" varStatus="i">
                                <tr>
                                    <td align="center"><c:out value="${i.index+1}"/></td>
                                    
                                    <td><c:out value="${aux.usuario}"/></td>
                                    <td align="center"><c:out value="${aux.fecRegistro}"/></td>
                                    <td align="center"><c:out value="${aux.usrRegistro}"/></td>
                                    <td align="center">
                                        <input type="checkbox" id="act_<c:out value="${aux.usuario}"/>"
                                               name="act_<c:out value="${aux.usuario}"/>"/>
                                    </td>
                                </tr>
                            </c:forEach>
                        </table>
                    </form>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>