<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Consulta de Endosos</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <link href="css/calendar.css" rel="stylesheet" type="text/css" />

    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/calendar.js" type="text/javascript"></script>
    <script src="js/calendar_var.js" type="text/javascript"></script>
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script>
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script> 
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script> 
    <script src="js/SpryData.js" type="text/javascript"></script>
    <script src="js/SpryUtils.js" type="text/javascript"></script>
    
    <script type="text/javascript">
        var valHoraEndoso;
        
        function consultarEndosos(mostrarMsj){
            var fechaKpi = document.getElementById("fechaKpi").value;
            var codActividadEndoso = document.getElementById("codActividadEndoso").value;
            if(fechaKpi==""){
                if(mostrarMsj){
                    document.getElementById("msj").style.display = "block";
                }
            }else{
                Spry.Utils.updateContent("endososConsultado", "editar_endosos_act.jsp?"
                                         +"codActividadEndoso=" + codActividadEndoso
                                         +"&fechaKpi=" + fechaKpi);
            }
            return false;
        }
        
        function consultarEndosoIni(codActividadEndoso){
            if(codActividadEndoso!=null){
                document.getElementById("codActividadEndoso").value = codActividadEndoso;
                consultarEndosos(false);
            }
        }
        
        function ocultarMsj(){
            document.getElementById("msj").style.display = "none";
        }
        
        
        function validar(){
            var frm = document.getElementById("frmEditar");
            if(Spry.Widget.Form.validate(frm)){
                if (confirm("Está seguro de actualizar la hora de este endoso ?")){
                    Spry.Utils.submitForm(frm,mostrarConfirmacion);
                }
            }
            return false;
        }
        
        function mostrarConfirmacion(req){
            Spry.Utils.setInnerHTML("endososConsultado",req.xhRequest.responseText);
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
                                    EDICION DE ENDOSOS
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/usuarios.png" alt="Usuarios" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Modificaci&oacute;n de horas de endoso.
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer2"></td></tr>
            <tr>
                <td>
                    <form id="frm_consulta" name="frm_consulta" method="post" action="#"
                          onsubmit="return consultarEndosos(true)" > 
                          
                        <table class="msj_busqueda" width="100%">
                            <tr>
                                <td width="65px" height="30px"><label><b>FECHA KPI:</b></label></td>
                                <td align="left" width="120px">
                                    <input type="text" id="fechaKpi" name="fechaKpi" class="tabla_kpi_text_c"
                                           style="width:100px;cursor:pointer" readonly="readonly" value="<c:out value="${param.fechaKpi}"/>"
                                           onclick="ocultarMsj();return showCalendar('fechaKpi', 'mm/dd/y');"/>
                                </td>
                                <td width="35px"><label><b>KPIS:</b></label></td>
                                <td align="left" width="180px">
                                    <select style="width:170px" id="codActividadEndoso" name="codActividadEndoso">
                                        <option value="10" selected="selected">KPIS TRENES</option>
                                        <option value="20">KPIS PRODUCCION</option>
                                        <option value="30">KPIS PLANTAS</option>
                                        <option value="40">KPIS PUERTO BOLIVAR</option>
                                        <option value="50">INCIDENTES SEGURIDAD</option>
                                    </select>
                                </td>
                                <td align="left" width="80px">
                                    <input type="submit" id="consultar" value="Consultar" class="boton2"/>
                                </td>
                                <td align="left">
                                    <span class="aviso_error" id="msj" style="display:none">
                                        Debe ingresar una fecha de consulta
                                    </span> 
                                </td>
                            </tr>
                        </table>
                    </form>
                </td>
            </tr>
            <tr><td class="spacer1"></td></tr>
            <tr>
                <td>
                    <div id="endososConsultado">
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