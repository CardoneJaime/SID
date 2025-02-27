<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Programación de Buques de Suministro</title>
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
    <script src="js/SpryUtils.js" type="text/javascript"></script> 
    <script src="js/SpryData.js" type="text/javascript"></script> 
    <script src="js/prog_buques_suministro.js" type="text/javascript"></script>    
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
    <c:set target="${sesion}" property="codActividadBusqueda" value="110" />
    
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
     
    <jsp:useBean id="consultarTipos" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarTiposBuques"/>
    <c:set target="${consultarTipos}" property="conexion" value="${conexion}" />
    <c:set var="tiposBuques" value="${consultarTipos.tiposBuques}"/> 
    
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
                          onsubmit="return consultarBuques();" > 
                        <table class="msj_busqueda" width="100%">
                            <tr>
                                <td width="150px" height="30px"><label><b>FECHA DE CONSULTA:</b></label></td>
                                <td align="left" width="110px">
                                    <input type="text" id="fechaConsulta" name="fechaConsulta" class="tabla_kpi_text_c"
                                           style="width:100px;cursor:pointer" readonly="readonly" value="<c:out value="${auxFecha}"/>"
                                           onclick="ocultarMsj();return showCalendar('fechaConsulta', 'mm/dd/y');"
                                           title="Consultar Desde"/>
                                </td>
                                <td width="50px" align="center">
                                    <label><b>HASTA</b></label>
                                </td>
                                <td align="left" width="110px">
                                    <input type="text" id="fechaConsultaH" name="fechaConsultaH" class="tabla_kpi_text_c"
                                           style="width:100px;cursor:pointer" readonly="readonly" value="<c:out value="${auxFecha}"/>"
                                           onclick="ocultarMsj();return showCalendar('fechaConsultaH', 'mm/dd/y');"
                                           title="Consultar Hasta"/>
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
                            <li class="TabbedPanelsTab">BUQUES DE SUMINISTRO</li> 
                            <li class="TabbedPanelsTab">OTROS BUQUES</li> 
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
                                
                                <script type="text/javascript">
                                 if(datosSlateDown == null){
                                    datosSlateDown = new Spry.Effect.Slide('datosSlate',{duration:500,from:'0', to:'260',toggle:false});
                                    datosSlateUp = new Spry.Effect.Slide('datosSlate',{duration:500,from:'260', to:'0',toggle:false,finish: al_terminar});
                                 }
                                </script>
                                
                                <table border="0" width="100%">
                                    <tr>
                                        <td valign="middle" height="25px">
                                            &nbsp;
                                        </td>
                                        <td valign="middle" width="80px" align="right" id="imgNuevo">
                                            <img src="img/add_evento.png" alt="Nuevo buque"/>
                                        </td>
                                        <td class="titulo1" width="75px" align="right" valign="middle" id="nuevoBuque">
                                            <a href="#" class="nuevo" onclick="limpiarConsultaSlate();mostrarNuevo(true);">Nuevo Buque</a>
                                        </td>
                                    </tr>
                                </table>
                                <div id="buquesProg"></div>
                            </div>
                            <div class="TabbedPanelsContent">
                                <div class="area_sombreada" id="datosOtros" style="height:0px;visibility:hidden">
                                    <table border="0" width="695px" cellpadding="0" cellspacing="0" style="padding:4px">
                                        <tr>
                                            <td height="170px">
                                                 <form id="frm_add_otros" action="set_nuevo_otros_buque_prog.jsp" method="post">
                                                    <table border="0" cellspacing="4" width="100%">
                                                        <thead></thead>
                                                        <tfoot></tfoot>
                                                        <tbody>
                                                        <tr>
                                                            <td align="left" width="33%" height="40px" valign="top">
                                                                <label><b>NOMBRE BUQUE: </b></label><br/>
                                                                <span id="valNomBuqueOtros">
                                                                    <input type="text" id="nomBuqueOtros" name="nomBuque"
                                                                           class="text_left" style="width:162px" />
                                                                </span>
                                                            </td>
                                                            <td align="left" width="33%" valign="top">
                                                                <label><b>TIPO: </b></label><br/>
                                                                <span id="valTipoOtros">
                                                                    <select id="tipoOtros" name="tipo"
                                                                        style="width:170px">
                                                                       <option value=""> </option>
                                                                        <c:forEach var="aux" items="${tiposBuques}">
                                                                            <option value="<c:out value = "${aux}"/>">
                                                                                <c:out value = "${aux}"/>
                                                                            </option>
                                                                        </c:forEach>
                                                                    </select>
                                                                </span>
                                                            </td>
                                                            <td align="left" valign="top">
                                                                <label><b>FEC. LLEGADA: </b></label><br/>
                                                                <span id="valFecLlegadaOtros">
                                                                    <input type="text" id="fecLlegadaOtros" name="fecLlegada" readonly="readonly"
                                                                       class="text_left" style="width:100px;cursor:pointer" 
                                                                       onclick="valFecLlegadaOtros.reset();return showCalendar('fecLlegadaOtros', 'mm/dd/y');"/>
                                                                </span>
                                                                <span id="valHorLlegadaOtros">
                                                                <input type="text" id="horLlegadaOtros" name="horLlegada"
                                                                       class="text_center" style="width:50px"/>
                                                                </span>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="left" valign="top"><label><b>FECHA DE SALIDA: </b></label><br/>
                                                                <span id="valFecSalidaOtros">
                                                                <input type="text" id="fecSalidaBuqueOtros" name="fecSalidaBuque" readonly="readonly"
                                                                       class="text_left" style="width:100px;cursor:pointer" 
                                                                       onclick="valFecSalidaOtros.reset();return showCalendar('fecSalidaBuqueOtros', 'mm/dd/y');"/>
                                                                </span>
                                                                <span id="valHorSalidaOtros">
                                                                <input type="text" id="horSalidaOtros" name="horSalidaBuque"
                                                                       class="text_center" style="width:50px"/>
                                                                </span>
                                                            </td>
                                                            <td align="left"><label><b>ESTADO: </b></label><br/>
                                                                <span id="valEstadoOtros">
                                                                <select id="estadoOtros" name="estado"
                                                                        style="width:170px">
                                                                   <option value=""> </option>
                                                                   <option value="1">1 - Berthed in coal pier</option>
                                                                   <option value="1*">1* - Berthed in commodity pier</option>
                                                                   <option value="2">2 - Anchored</option>
                                                                   <option value="3">3 - ETA supplied agent/vessel</option>
                                                                   <option value="4">4 - ETA supplied Marked/Whouse</option>
                                                                   <option value="5">5 - ETA assumed by LAYCAN</option>
                                                                </select>
                                                                </span>
                                                            </td>
                                                            <td align="left">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center" colspan="3">
                                                                <br/><br/>
                                                                <input type="button" value="Insertar Programaci&oacute;n Buque" class="boton2" onclick="insertarProgramacionOtros()"/>
                                                            </td>
                                                        </tr>
                                                        </tbody>
                                                    </table>
                                                </form>
                                                <script type="text/javascript">
                                                    valNomBuqueOtros = new Spry.Widget.ValidationTextField("valNomBuqueOtros","none", {validateOn:["submit"]});
                                                    valFecLlegadaOtros = new Spry.Widget.ValidationTextField("valFecLlegadaOtros","date", {format:"MM/dd/yyyy", validateOn:["submit"]});
                                                    valFecSalidaOtros = new Spry.Widget.ValidationTextField("valFecSalidaOtros","date", {format:"MM/dd/yyyy", validateOn:["submit"]});
                                                    valHorLlegadaOtros = new Spry.Widget.ValidationTextField("valHorLlegadaOtros","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                                                    valHorSalidaOtros = new Spry.Widget.ValidationTextField("valHorSalidaOtros","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                                                    
                                                    valTipoOtros = new Spry.Widget.ValidationSelect("valTipoOtros");
                                                    valEstadoOtros = new Spry.Widget.ValidationSelect("valEstadoOtros");
                                                </script>
                                            </td>
                                            <td align="right" width="20px" valign="top">
                                                <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" 
                                                     title="Cerrar nuevo / Edici&oacute;n"/ onclick="datosOtrosUp.start()"
                                                     style="cursor:pointer" />
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                
                                <script type="text/javascript">
                                 if(datosOtrosDown == null){
                                    datosOtrosDown = new Spry.Effect.Slide('datosOtros',{duration:500,from:'0', to:'170',toggle:false});
                                    datosOtrosUp = new Spry.Effect.Slide('datosOtros',{duration:500,from:'170', to:'0',toggle:false,finish: al_terminar_otros});
                                 }
                                </script>
                                
                                <table border="0" width="100%">
                                    <tr>
                                        <td valign="middle" height="25px">
                                            &nbsp;
                                        </td>
                                        <td valign="middle" width="80px" align="right" id="imgNuevoOtros">
                                            <img src="img/add_evento.png" alt="Nuevo buque"/>
                                        </td>
                                        <td class="titulo1" width="75px" align="right" valign="middle" id="nuevoBuqueOtros">
                                            <a href="#" class="nuevo" onclick="mostrarNuevoOtros(true);">Nuevo Buque</a>
                                        </td>
                                    </tr>
                                </table>
                                
                                <div id="buquesProgOtros"></div>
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
        consultarOtrosBuques();
                
        var paneles = new Spry.Widget.TabbedPanels("tabBuques");
        <c:if test="${not empty param.tabDefault}">
            paneles.showPanel(<c:out value="${param.tabDefault}"/>);
        </c:if>
    </script>    
  </body>
</html>