<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Env&iacute;o de Indicadores</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script> 
    <script language="javascript" type="text/javascript" src="js/SpryUtils.js"></script> 
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
    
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
        
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    
    <jsp:useBean id="mail" class="com.cerrejoncoal.sid.controladores.ConsultarEnvioMailIndicadores"/>
    <c:set target="${mail}" property="conexion" value="${conexion}"/>
    <c:set target="${mail}" property="idBusqueda" value="${param.id}"/>
    <c:forEach var="aux" items="${mail.datosEnvioMail}">
        <c:set var="datosEnvio" value="${aux}"/>
    </c:forEach>
    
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
                                    ENVIO DE INDICADORES
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/mail.png" alt="" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Edici&oacute;n de par&aacute;metros para el env&iacute;o de indicadores diarios.
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <form id="frm_mail" action="set_editar_mail_ind.jsp" method="post">
                        <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi" width="99%">
                            <tr>
                                <th width="130px" align="left" height="20">ID</th>
                                <td align="left" class="small">
                                    <b><c:out value="${datosEnvio['id']}"/></b>
                                    <input type="hidden" id="id" name="id" value="<c:out value="${datosEnvio['id']}"/>"/>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Asunto</th>
                                <td align="left" class="small">
                                    <input type="text" id="asunto" name="asunto" class="text_left2" style="width:95%"
                                           value="<c:out value="${datosEnvio['asunto']}"/>"/>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Remitente</th>
                                <td align="left" class="small">
                                    <input type="text" id="remitente" name="remitente" class="text_left2" style="width:95%"
                                           value="<c:out value="${datosEnvio['remitente']}"/>"/>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Destinatarios</th>
                                <td align="left" class="small">
                                    <input type="text" id="destinatarios" name="destinatarios" class="text_left2" style="width:95%"
                                           value="<c:out value="${datosEnvio['destinatarios']}"/>"/>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Importancia</th>
                                <td align="left" class="small">
                                    <input type="text" id="importancia" name="importancia" class="text_left2" style="width:95%"
                                           value="<c:out value="${datosEnvio['Importancia']}"/>"/>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Mime Type Adjunto</th>
                                <td align="left" class="small">
                                    <input type="text" id="mimetype_adj" name="mimetype_adj" class="text_left2" style="width:95%"
                                           value="<c:out value="${datosEnvio['mimetype_adj']}"/>"/>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Nombre Adjunto</th>
                                <td align="left" class="small">
                                    <input type="text" id="nom_adjunto" name="nom_adjunto" class="text_left2" style="width:95%"
                                           value="<c:out value="${datosEnvio['nom_adjunto']}"/>"/>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Ubicaci&oacute;n Adjunto</th>
                                <td align="left" class="small">
                                    <input type="text" id="ubicacion_adj" name="ubicacion_adj" class="text_left2" style="width:95%"
                                           value="<c:out value="${datosEnvio['ubicacion_adj']}"/>"/>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Ubicaci&oacute;n HTML</th>
                                <td align="left" class="small">
                                    <input type="text" id="ubicacion_html" name="ubicacion_html" class="text_left2" style="width:95%"
                                           value="<c:out value="${datosEnvio['ubicacion_html']}"/>"/>
                                </td>
                            </tr>
                        </table>
                    </form>
                </td>
            </tr>
        </table>
        <table align="center" width="99%" cellpadding="0" cellspacing="0">
            <tr>
                <td height="60" valign="bottom" align="center" width="50%">
                    <input type="button" id="bt_volver" value="Volver" class="boton" onclick="volver()" style="width:130px"/>
                </td>
                <td height="60" valign="bottom" align="center">
                    <input type="submit" id="bt_enviar" value="Actualizar Par&aacute;metros" class="boton" onclick="editar()" style="width:130px"/>
                </td>
            </tr>
        </table>
        <div id="msj_enviar_correo"></div>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
     <script type="text/javascript">
        function editar(){
            document.getElementById("frm_mail").submit();
        }
        function volver(){
            history.back();
        }
    </script>    
  </body>
</html>