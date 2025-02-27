<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Homogenización de Buques</title>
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
    <script src="js/jquery.js" type="text/javascript"></script> 
    <script src="js/homogenizacion_buques.js" type="text/javascript"></script>    
    <script src="js/SpryData.js" type="text/javascript"></script>
    <script src="js/SpryUtils.js" type="text/javascript"></script>
  </head>

  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="100" />
    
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
                          onsubmit="return consultarHomogenizacionBuques();" > 
                        <table class="msj_busqueda" width="100%" border="0" cellpadding="0" cellspacing="0">
                            <tr>
                                <td align="right">
                                    <label title="Slate o Nombre del buque"><b>BUQUE:&nbsp;</b></label>
                                </td>
                                <td width="110">
                                    <span id="valSlateConsulta">
                                        <input type="text" id="slateConsulta" name="slateConsulta"  title="Slate o Nombre del buque"
                                               style="width:90px" class="tabla_kpi_text_c" onfocus="ocultarMsj()"/>
                                    </span>
                                </td>
                                <td width="110px">
                                    <label title="Fecha planeada de llegada (Consultar buques registrados)"><b>FECHA CONSULTA:</b></label>
                                </td>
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
                                <td align="left" width="130px">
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
                            <li class="TabbedPanelsTab">HOMOGENIZACION DE BUQUES</li> 
                            <li class="TabbedPanelsTab">BUQUES NO ENCONTRADOS EN MINETRAK</li> 
                        </ul>
                        <div class="TabbedPanelsContentGroup" style="min-height:490px">
                            <div class="TabbedPanelsContent"   >
                                <div class="area_sombreada" id="datosSlate" style="height:0px;visibility:hidden">
                                    <table border="0" width="695px" cellpadding="0" cellspacing="1" style="padding:4px">
                                        <tr>
                                            <td>
                                                <table cellpadding="0" cellspacing="0" border="0">
                                                    <tr>
                                                        <td align="right">
                                                            <label title="Slate o Nombre del buque"><b>BUQUE:&nbsp;</b></label>
                                                        </td>
                                                        <td width="100">
                                                            <span id="valSlate">
                                                                <input type="text" id="slate" name="slate"  title="Slate o Nombre del buque"
                                                                       style="width:90px" class="tabla_kpi_text_c" onfocus="ocultarMsjSlate()"/>
                                                            </span>
                                                        </td>
                                                        <td width="90px" align="right">
                                                            <label title="Fecha planeada de llegada (Consultar buques registrados)"><b>PLAN LLEGADA:&nbsp;</b></label>
                                                        </td>
                                                        <td align="left" width="110px">
                                                            <input type="text" id="fechaConsultaSlate" name="fechaConsultaSlate" class="tabla_kpi_text_c"
                                                                   style="width:100px;cursor:pointer" readonly="readonly"
                                                                   onclick="ocultarMsjSlate();return showCalendar('fechaConsultaSlate', 'mm/dd/y');"
                                                                   title="Fecha de llegada desde"/>
                                                         </td>
                                                         <td width="60px" align="center">
                                                            <label><b>HASTA</b></label>
                                                        </td>
                                                        <td align="left">
                                                            <input type="text" id="fechaConsultaSlateH" name="fechaConsultaSlateH" class="tabla_kpi_text_c"
                                                                   style="width:100px;cursor:pointer" readonly="readonly"
                                                                   onclick="ocultarMsjSlate();return showCalendar('fechaConsultaSlateH', 'mm/dd/y');"
                                                                   title="Fecha de llegada hasta"/>
                                                            &nbsp;&nbsp;
                                                            <input type="button" id="buscarSlate" value="Buscar Slate" class="boton2" onclick="consultarSlate()"/>
                                                         </td>
                                                         <td width="40" align="right" valign="top">
                                                            <img src="img/limpiar.png" alt="Limpiar datos consultados" align="middle"
                                                                 onclick = "limpiarConsultaSlate()" style="cursor:pointer"/>
                                                            
                                                        </td>
                                                    </tr>
                                                </table>
                                                <span class="aviso_error" id="msjSlate" style="display:none">
                                                    <br/>
                                                    Debe ingresar un par&aacute;metro de consulta
                                                </span> 
                                                <script type="text/javascript">
                                                    valSlate = new Spry.Widget.ValidationTextField("valSlate","none", {useCharacterMasking:false, validateOn:["submit"]});
                                                    valSlateConsulta = new Spry.Widget.ValidationTextField("valSlateConsulta","none", {useCharacterMasking:false, validateOn:["submit"]});
                                                </script>
                                            </td>
                                            <td align="right" width="5%" valign="top">
                                                <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" align="top"
                                                     title="Cerrar nuevo / Edici&oacute;n"/ onclick="datosSlateUp.start()"
                                                     style="cursor:pointer" />
                                            </td>
                                        </tr>
                                        <tr>
                                            <td valign="top" colspan="2">
                                                <div id="consultaSlate" style="width:100%">
                                                &nbsp;
                                                </div>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <script type="text/javascript">
                                     if(datosSlateDown == null){
                                        datosSlateDown = new Spry.Effect.Slide('datosSlate',{duration:500,from:'0', to:'300',toggle:false});
                                        datosSlateUp = new Spry.Effect.Slide('datosSlate',{duration:500,from:'300', to:'0',toggle:false,finish: al_terminar});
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
                                
                                <div id="homogenizacionBuques"></div>
                            </div>
                            <div class="TabbedPanelsContent"   >
                                
                                
                                <div id="buquesNoEncontradosMtk">
                                    
                                </div>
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
        consultarHomogenizacionBuques();
        consultarBuquesNoEncontradosMtk();
        
        var paneles = new Spry.Widget.TabbedPanels("tabBuques");
        <c:if test="${not empty param.tabDefault}">
            //paneles.showPanel(<c:out value="${param.tabDefault}"/>);
        </c:if>
    </script>
    
  </body>
</html>