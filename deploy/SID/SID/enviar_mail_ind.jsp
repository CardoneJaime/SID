<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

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
    
    <c:if test="${not empty sessionScope.conexion}">
    <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
    </c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    
    
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="7" />
    <c:if test="${empty sessionScope.usuario}"> 
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    <c:redirect url="msj.jsp"> 
        <c:param name="caso" value="NO_IDENTIFICADO"/> 
    </c:redirect> </c:if> <c:if test="${sesion.usuarioActividad == false}">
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
    
    
    
   
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    
    
    <jsp:useBean id="mail" class="com.cerrejoncoal.sid.controladores.ConsultarEnvioMailIndicadores"/>
    <c:set target="${mail}" property="conexion" value="${conexion}"/>
    
    
    
    <c:set var="idBusqueda" value="1"/>
    <c:if test="${not empty param.id}">
        <c:set var="idBusqueda" value="${param.id}"/>
    </c:if>
    <c:set var="envios" value="${mail.datosEnvioMail}"/>
    
    <c:forEach var="aux" items="${envios}">
        <c:if test="${aux['id']== idBusqueda}">
            <c:set var="datosEnvio" value="${aux}"/>
        </c:if>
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
                    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
                    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
                    <c:set target="${conexion}" property="conectar" value="true"/>
                    <c:out value="${menu.htmlMenu}" escapeXml="false"/>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <table class="fecha_kpi" border="0" cellpadding="0" 
                           cellspacing="0" align="center">
                        <tr>
                            <td align="center" colspan="2">
                                <c:out value="${fecha.fechaKpi}"/>
                                <input type="hidden" id="fechaKpi" name="fechaKpi" value="<c:out value="${fecha.fechaKpi}"/>"/>
                            </td>
                        </tr>
                        <tr class="info_small">
                            <td width="50%" >Periodo: <c:out value="${fecha.periodoKpi}"/></td>
                            <td>D&iacute;as Periodo: <c:out value="${fecha.nroDiasPeriodo}"/></td>
                        </tr>
                    </table>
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
                                    Env&iacute;o de correo de indicadores diarios.
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <form id="frm_mail" action="set_enviar_mail_ind.jsp"  enctype="multipart/form-data" method="post"
                           onsubmit="return enviar()" >
                        <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi" width="99%">
                            <tr>
                                <th width="130px" align="left" height="20">Asunto</th>
                                <td align="left" class="small">
                                    <span id="lb_cambiar_rep">
                                        <c:out value="${datosEnvio['asunto']}"/>
                                        &nbsp; | &nbsp;<a href="#" onclick="return cambiar_rep(1)">Cambiar reporte</a>
                                        <input type="hidden" id="asunto" name="asunto" value="<c:out value="${datosEnvio['asunto']}"/>"/>
                                    </span>
                                    <span id="sel_cambiar_rep" style="display:none">
                                        <select id="sel_reporte" name="sel_reporte" style="width:97%"
                                                onchange="cambiar_reporte(this)">
                                            <option value=""></option>
                                            <c:forEach var="aux" items="${envios}">
                                                <option value="<c:out value="${aux['id']}"/>">
                                                    <c:out value="${aux['asunto']}"/>
                                                </option>
                                            </c:forEach>
                                        </select>
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <th width="130px" align="left" height="20">Remitente</th>
                                <td align="left" class="small">
                                    <c:out value="${datosEnvio['remitente']}"/>
                                    <input type="hidden" id="remitente" name="remitente" value="<c:out value="${datosEnvio['remitente']}"/>"/>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Destinatarios</th>
                                <td align="left" class="small">
                                    <textarea cols="30" rows="4" id="para" name="para" style="width:97%"
                                    ><c:out value="${datosEnvio['destinatarios']}"/></textarea>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Mensaje</th>
                                <td align="left" class="small">
                                    <textarea cols="30" rows="4" id="mensaje" name="mensaje" style="width:97%"
                                    ></textarea>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Importancia</th>
                                <td align="left" class="small">
                                    <c:out value="${datosEnvio['importancia']}"/>
                                    <input type="hidden" id="importancia" name="importancia" value="<c:out value="${datosEnvio['importancia']}"/>"/>
                                </td>
                            </tr>
                            <c:set var="can_adj" value="0"/>
                            <c:forTokens var="adj" items="${datosEnvio['nom_adjunto']}" delims=";" varStatus="i">
                            <c:set var="can_adj" value="${i.index+1}"/>
                            <c:set var="array_tipo" value="${fn:split(datosEnvio['mimetype_adj'],';')}"/>
                            <c:set var="array_ubic" value="${fn:split(datosEnvio['ubicacion_adj'],';')}"/>
                            <tr>
                                <th align="left" height="20">Mime Type Adjunto ${i.index+1}</th>
                                <td align="left" class="small">
                                    <c:out value="${array_tipo[i.index]}"/>
                                    <input type="hidden" id="mimetype_adj_${i.index+1}" name="mimetype_adj_${i.index+1}" value="<c:out value="${array_tipo[i.index]}"/>"/>
                                </td>
                            </tr>
                            
                            <tr>
                                <th align="left" height="20">Nombre Adjunto ${i.index+1}</th>
                                <td align="left" class="small">
                                    <c:out value="${adj}"/>
                                    <input type="hidden" id="nom_adjunto_${i.index+1}" name="nom_adjunto_${i.index+1}" value="<c:out value="${adj}"/>"/>
                                </td>
                            </tr>
                            <tr>
                                <th align="left" height="20">Ubicaci&oacute;n Adjunto ${i.index+1}</th>
                                <td align="left" class="small">
                                    <span id="lb_ubicacion_adj_${i.index+1}">
                                        <c:out value="${array_ubic[i.index]}"/>
                                        <input type="hidden" id="ruta_adj_${i.index+1}" name="ruta_adj_${i.index+1}" value="<c:out value="${array_ubic[i.index]}"/>"/>
                                        &nbsp; | &nbsp;<a href="#" onclick="return mostrar_adj(${i.index+1})">Adjuntar archivo local</a>
                                        
                                    </span>
                                    <span id="f_ubicacion_adj_${i.index+1}" style="display:none">
                                        <input type="file" id="archivo_adjunto_${i.index+1}" name="archivo_adjunto_${i.index+1}" disabled="disabled" style="width:450px"
                                                class="text_left"/>
                                        &nbsp; | &nbsp;<a href="#" onclick="return cancelar_adj(${i.index+1})">Cancelar</a>
                                    </span>
                                </td>
                            </tr>
                            </c:forTokens>
                            <c:set var="can_cont" value="0"/>
                            <c:forTokens var="adj" items="${datosEnvio['ubicacion_html']}" delims=";" varStatus="i">
                                <c:set var="can_cont" value="${i.index+1}"/>
                                <tr>
                                    <th align="left" height="20">Ubicaci&oacute;n HTML</th>
                                    <td align="left" class="small">
                                        <span id="lb_ubicacion_html_${i.index+1}">
                                            <c:out value="${adj}"/>
                                            <input type="hidden" id="ruta_html_${i.index+1}" name="ruta_html_${i.index+1}" value="<c:out value="${adj}"/>"/>
                                            &nbsp; | &nbsp;<a href="#" onclick="return mostrar_html(${i.index+1})">Adjuntar archivo local</a>
                                        </span>
                                        <span id="f_ubicacion_html_${i.index+1}" style="display:none">
                                            <input type="file" id="archivo_contenido_${i.index+1}" name="archivo_contenido_${i.index+1}" disabled="disabled" style="width:450px"
                                                   class="text_left"/>
                                            &nbsp; | &nbsp;<a href="#" onclick="return cancelar_html(${i.index+1})">Cancelar</a>
                                        </span>
                                    </td>
                                </tr>
                            </c:forTokens>
                            <tr>
                                <th align="left" height="20">&Uacute;ltimo Env&iacute;o</th>
                                <td align="left" class="small">
                                    <c:out value="${datosEnvio['fec_ult_envio']} por ${datosEnvio['usr_ult_envio']}"/>
                                    <input type="hidden" id="id_envio" name="id_envio" value="${datosEnvio['id']}"/>
                                </td>
                            </tr>
                        </table>
                        <table align="center" width="99%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td height="60" valign="bottom" align="center">
                                    <input type="submit" id="bt_enviar" value="Enviar Correo" class="boton" />
                                    <input type="hidden" id="can_adj" name="can_adj" value="${can_adj}"/>
                                    <input type="hidden" id="can_cont" name="can_cont" value="${can_cont}"/>
                                </td>
                            </tr>
                            
                        </table>
                    </form>
                </td>
            </tr>
        </table>
        
        <div id="msj_enviar_correo"></div>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
     <script type="text/javascript">
        function enviar(){
            if(confirm("Está seguro de enviar el correo de indicadores diarios ?")){
                if("<c:out value="${datosEnvio['hoy']}"/>"=="S"){
                    if(!confirm("El día de hoy ya se envió un correo de indicadores a las <c:out value="${datosEnvio['fec_ult_envio']}"/>,\n\nEstá seguro de enviarlo nuevamente?")){
                        return false;
                    }
                }
                //var htmlCargando = "<div class='consultando_kpis' style='min-height:30px !important;'>Enviando correo de inidicadores<\/div>";
                if(document.getElementById("archivo_adjunto").disabled == false){
                    document.getElementById("ruta_adj").value = "";
                }
                
                if(document.getElementById("archivo_contenido").disabled == false){
                    document.getElementById("ruta_html").value = "";
                }
                document.getElementById("bt_enviar").disabled = true;
                /*Spry.Utils.submitForm(document.getElementById("frm_mail"),function(req){
                    Spry.Utils.setInnerHTML("msj_enviar_correo",req.xhRequest.responseText);
                });
                document.getElementById("msj_enviar_correo").innerHTML = htmlCargando;*/
                return true;
            }
            return false;
        }
        
        function mostrar_adj(index){

                if(index == 1){
                    document.getElementById("lb_ubicacion_adj_1").style.display = "none";
                    document.getElementById("f_ubicacion_adj_1").style.display = "inline";
                    document.getElementById("archivo_adjunto_1").disabled = false;
                }

                              
                 if(index == 2){
                    document.getElementById("lb_ubicacion_adj_2").style.display = "none";
                    document.getElementById("f_ubicacion_adj_2").style.display = "inline";
                    document.getElementById("archivo_adjunto_2").disabled = false;
                }

              
            return false;
        }
        
        function cancelar_adj(index){
        
            if(index == 1){
                    document.getElementById("lb_ubicacion_adj_1").style.display = "inline";
                    document.getElementById("f_ubicacion_adj_1").style.display = "none";
                    document.getElementById("archivo_adjunto_1").disabled = true;
                }
                        
            if(index == 2){
                    document.getElementById("lb_ubicacion_adj_2").style.display = "inline";
                    document.getElementById("f_ubicacion_adj_2").style.display = "none";
                    document.getElementById("archivo_adjunto_2").disabled = true;
                }
            
            return false;
        }
        
        
        function mostrar_html(index){

               
                if(index == 1){
                    document.getElementById("lb_ubicacion_html_1").style.display = "none";
                    document.getElementById("f_ubicacion_html_1").style.display = "inline";
                    document.getElementById("archivo_contenido_1").disabled = false;
                }
                
                if(index == 2){
                    document.getElementById("lb_ubicacion_html_2").style.display = "none";
                    document.getElementById("f_ubicacion_html_2").style.display = "inline";
                    document.getElementById("archivo_contenido_2").disabled = false;
                }


            return false;
        }
        
        function cancelar_html(index){
        
            if(index == 1){
                    document.getElementById("lb_ubicacion_adj_1").style.display = "inline";
                    document.getElementById("f_ubicacion_adj_1").style.display = "none";
                    document.getElementById("archivo_adjunto_1").disabled = true;
                }
            if(index == 1){
                    document.getElementById("lb_ubicacion_html_1").style.display = "inline";
                    document.getElementById("f_ubicacion_html_1").style.display = "none";
                    document.getElementById("archivo_contenido_1").disabled = true;
                }
            
            if(index == 2){
                    document.getElementById("lb_ubicacion_adj_2").style.display = "inline";
                    document.getElementById("f_ubicacion_adj_2").style.display = "none";
                    document.getElementById("archivo_adjunto_2").disabled = true;
                }
            if(index == 2){
                    document.getElementById("lb_ubicacion_html_2").style.display = "inline";
                    document.getElementById("f_ubicacion_html_2").style.display = "none";
                    document.getElementById("archivo_contenido_2").disabled = true;
                }
            return false;
        }
        
        function cambiar_rep(index){
            if(index == 1){
                document.getElementById("lb_cambiar_rep").style.display = "none";
                document.getElementById("sel_cambiar_rep").style.display = "inline";
            }
            if(index == 2){
                document.getElementById("lb_cambiar_rep").style.display = "inline";
                document.getElementById("sel_cambiar_rep").style.display = "none";
            }
            return false;
        }
        
        function cambiar_reporte(obj){
            window.location = "enviar_mail_ind.jsp?id=" + obj.value;
        }
    </script>    
  </body>
</html>