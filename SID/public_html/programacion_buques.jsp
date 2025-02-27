<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Programación de Buques</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/calendar.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationSelect.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryTabbedPanels.css" rel="stylesheet" type="text/css" />
    
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/calendar.js" type="text/javascript"></script>
    <script src="js/calendar_var.js" type="text/javascript"></script>
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script>
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script>
    <script src="js/SpryValidationSelect.js" type="text/javascript"></script>
    <script src="js/SpryTabbedPanels.js" type="text/javascript"></script> 
    <script src="js/SpryEffects.js" type="text/javascript"></script> 
    <script src="js/programacion_buques.js" type="text/javascript"></script>    
    <script src="js/jquery.js" type="text/javascript"></script>    
  </head>

  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="page"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    
    <%--<c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>--%>
    <c:set target="${conexion}" property="conectar" value="true"/>
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="80" />
    
    <c:if test="${empty sessionScope.usuario}"> 
    <c:set  target="${conexion}" property="cerrarConexion" value="true" /> 
    <c:redirect url="msj.jsp"> 
        <c:param name="caso" value="NO_IDENTIFICADO"/> 
    </c:redirect> 
    </c:if> <c:if test="${sesion.usuarioActividad == false}">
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
    
    <c:choose>
        <c:when test="${not empty param.fechaDefault}">
            <c:set var="auxFecha" value="${param.fechaDefault}"/>
        </c:when>
        <c:otherwise>
            <c:set var="auxFecha" value="${fecha.fechaKpi}"/>
        </c:otherwise>
    </c:choose>
    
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
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <form id="frm_consulta" name="frm_consulta" method="post" action="#"
                          onsubmit="consultarInventario();consultarCargueBuques();return consultarBuques();" > 
                        <table class="msj_busqueda" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td width="110px"><label><b>FECHA DE REPORTE:</b></label></td>
                                <td align="left" width="110px">
                                    <input type="text" id="fechaReporte" name="fechaReporte" class="tabla_kpi_text_c"
                                           style="width:100px;cursor:pointer" readonly="readonly" value="<c:out value="${auxFecha}"/>"
                                           onclick="ocultarMsj();return showCalendar('fechaReporte', 'mm/dd/y');"/>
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
            <tr>
                <td>
                    <div class="TabbedPanels" id="tabBuques">
                        <ul class="TabbedPanelsTabGroup">
                            <li class="TabbedPanelsTab">BUQUES PROGRAMADOS</li> 
                            <li class="TabbedPanelsTab" onclick="consultarCargueBuques()">CARGUE DE BUQUES</li> 
                            <li class="TabbedPanelsTab">INVENTARIO</li> 
                        </ul>
                        <div class="TabbedPanelsContentGroup" style="min-height:490px">
                            <div class="TabbedPanelsContent"   >
                                <div class="area_sombreada" id="datosSlate" style="height:0px;visibility:hidden">
                                    <table border="0" width="695px" cellpadding="0" cellspacing="0" style="padding:4px">
                                        <tr>
                                            <td>
                                                <span id="valSlate">
                                                    <input type="text" id="slate" name="slate" 
                                                           style="width:100px" class="tabla_kpi_text_c" onfocus="valSlate.reset()"/>
                                                    <input type="button" id="buscarSlate" value="Buscar Slate" class="boton2" onclick="consultarSlate()"/>
                                                    &nbsp;&nbsp;
                                                    <img src="img/limpiar.png" alt="Limpiar datos consultados" align="middle"
                                                         onclick = "limpiarConsultaSlate()" style="cursor:pointer"/>
                                                    &nbsp;&nbsp;
                                                    <span id="msjRequerido" class="textfieldRequiredMsg">
                                                        Debe ingresar un Slate
                                                    </span>
                                                </span>
                                                <script type="text/javascript">
                                                    valSlate = new Spry.Widget.ValidationTextField("valSlate","none", {useCharacterMasking:false, validateOn:["submit"]});
                                                </script>
                                            </td>
                                            <td align="right" width="20px">
                                                <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" 
                                                     title="Cerrar nuevo / Edici&oacute;n"/ onclick="datosSlateUp.start()"
                                                     style="cursor:pointer" />
                                            </td>
                                        </tr>
                                        <tr>
                                            <td height="170px">
                                                <div id="consultaSlate" style="width:100%">
                                                &nbsp;
                                                </div>
                                            </td>
                                            <td>&nbsp;</td>
                                        </tr>
                                    </table>
                                </div>
                            
                                <div class="area_sombreada" id="datosRepDescargue" style="height:0px;visibility:hidden">
                                    <table border="0" width="695px" cellpadding="0" cellspacing="0" style="padding:4px">
                                        <tr>
                                            <td colspan="2" align="center">
                                                Ingrese el rango de fechas para generar los datos del reporte
                                            </td>
                                            <td align="right" width="20px">
                                                <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" 
                                                     title="Cerrar nuevo / Edici&oacute;n"/ onclick="datosRepDescargueUp.start();"
                                                     style="cursor:pointer" />
                                            </td>
                                        </tr>
                                        <tr><td class="spacer1" colspan="2"></td></tr>
                                        <tr>
                                            <td align="center">
                                                <label><b>FECHA INICIAL: </b></label>
                                                <span id="valFechaInicio">
                                                <input type="text" id="fechaInicio" name="fechaInicio" readonly="readonly"
                                                       class="text_center" style="width:100px;cursor:pointer" 
                                                       onclick="valFechaInicio.reset(); return showCalendar('fechaInicio', 'mm/dd/y');"/>
                                                </span>
                                                <span id="valHoraInicio">
                                                <input type="text" id="horaInicio" name="horaInicio"
                                                       class="text_center" style="width:50px" />
                                                </span>
                                            </td>
                                            <td align="center">
                                                <label><b>FECHA FINAL: </b></label>
                                                <span id="valFechaFin">
                                                <input type="text" id="fechaFin" name="fechaFin" readonly="readonly"
                                                       class="text_center" style="width:100px;cursor:pointer" 
                                                       onclick="valFechaFin.reset(); return showCalendar('fechaFin', 'mm/dd/y');"/>
                                                </span>
                                                <span id="valHoraFin">
                                                <input type="text" id="horaFin" name="horaFin"
                                                       class="text_center" style="width:50px" />
                                                </span>
                                            </td>
                                            <td valign="middle">
                                                <img src="img/limpiar.png" alt="Generar Nuevamente" align="middle"
                                                     onclick = "habilitarDatosDescargue()" style="cursor:pointer"/>
                                            </td>
                                        </tr>
                                        <tr><td class="spacer1" colspan="2"></td></tr>
                                        <tr>
                                            <td height="60px" colspan="2" align="center" valign="bottom">
                                                <div id="resulDatosDescargue" style="width:100%">
                                                    <input type="button" value="Generar Datos del Reporte" class="boton2" onclick="generarDatosDescargue()"/>
                                                </div>
                                            </td>
                                            <td>&nbsp;</td>
                                        </tr>
                                    </table>
                                    <script type="text/javascript">
                                     if(valFechaInicio == null){
                                         valFechaInicio = new Spry.Widget.ValidationTextField("valFechaInicio","none", {useCharacterMasking:false, validateOn:["submit"]});
                                         valHoraInicio = new Spry.Widget.ValidationTextField("valHoraInicio","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                                         valFechaFin = new Spry.Widget.ValidationTextField("valFechaFin","none", {useCharacterMasking:false, validateOn:["submit"]});
                                         valHoraFin = new Spry.Widget.ValidationTextField("valHoraFin","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                                     }
                                     if(datosSlateDown == null){
                                        datosSlateDown = new Spry.Effect.Slide('datosSlate',{duration:500,from:'0', to:'260',toggle:false});
                                        datosSlateUp = new Spry.Effect.Slide('datosSlate',{duration:500,from:'260', to:'0',toggle:false,finish: al_terminar});
                                        datosRepDescargueDown = new Spry.Effect.Slide('datosRepDescargue',{duration:500,from:'0', to:'180',toggle:false});
                                        datosRepDescargueUp = new Spry.Effect.Slide('datosRepDescargue',{duration:500,from:'180', to:'0',toggle:false,finish: al_terminar});
                                     }
                                    </script>
                                </div>
                                <div id="buquesProg"></div>
                            </div>
                            <div class="TabbedPanelsContent"  id="cargueBuques">
                                CARGUE DE BUQUES
                            </div>
                            <div class="TabbedPanelsContent"  id="inventario">
                                
                            </div>
                            
                        </div>
                    </div>
                </td>
            </tr>
        </table>
        
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    <script type="text/javascript">
        consultarBuques();
        consultarInventario();
        consultarCargueBuques();
                
        var paneles = new Spry.Widget.TabbedPanels("tabBuques");
        <c:if test="${not empty param.tabDefault}">
            paneles.showPanel(<c:out value="${param.tabDefault}"/>);
        </c:if>
    </script>
    
  </body>
</html>