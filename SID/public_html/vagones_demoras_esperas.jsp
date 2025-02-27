<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Vagones sin abrir</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
     <link href="css/ui/jquery.ui.all.css" rel="stylesheet" type="text/css" />
     <link href="css/ui/jquery.ptTimeSelect.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryTabbedPanels.css" rel="stylesheet" type="text/css" />
    <link href="css/tablesorter/style.css"  rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationSelect.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryTabbedPanels.css" rel="stylesheet" type="text/css" />
    
    <script src="js/jquery.js" type="text/JavaScript" ></script>
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script> 
    <script src="js/ui/jquery.ptTimeSelect.js" type="text/javascript"></script>
    <script src="js/ui/jquery.ui.core.js" type="text/javascript"></script>
    <script src="js/ui/jquery.ui.widget.js" type="text/javascript"></script>
    <script src="js/ui/jquery.ui.datepicker.js" type="text/javascript"></script>
    
    <script src="js/SpryTabbedPanels.js" type="text/javascript"></script> 
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    <script src="js/SpryValidationSelect.js" type="text/javascript"></script>
    <script src="js/SpryTabbedPanels.js" type="text/javascript"></script> 
    <script src="js/SpryEffects.js" type="text/javascript"></script> 
    <script src="js/SpryData.js" type="text/javascript"></script> 
    <script src="js/SpryUtils.js" type="text/javascript"></script> 
    
    <script src="js/jquery.tablesorter.js" type="text/JavaScript" language="JavaScript" ></script>
    <script src="js/vagones_esperas.js" type="text/javascript" language="JavaScript" ></script>
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="120" />
    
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
      
    <div class="cab_marco">
        <table><tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr></table>
    </div>
    <div class="marco_principal">
        <table border="0" cellpadding="0" cellspacing="0" width="100%" >
            <tr><td><c:out value="${menu.htmlMenu}" escapeXml="false"/></td></tr>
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
                          onsubmit="return consultarDemorasDia();" > 
                        <table class="msj_busqueda" width="100%" cellpadding="0" cellspacing="0" border="0">
                            <tr>
                                <td width="100px"><label><b>FECHA REPORTE:</b></label></td>
                                <td align="left" width="110px">
                                    <input type="text" id="fechaBusqueda" name="fechaBusqueda" class="tabla_kpi_text_c"
                                           style="width:100px;cursor:pointer" readonly="readonly" value="${fecha.fechaKpi}"/>
                                    <input type="hidden" id="fechaPlan" name="fechaPlan" value="<c:out value="${fecha.fechaKpi}"/>"/>
                                </td>
                                <td align="left" width="80px">
                                    <input type="button" id="consultar" value="Consultar" class="boton2"
                                           onclick="consultarDemorasDia();consultarVagonesFallaApertura();" />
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
                    <div class="TabbedPanels" id="tabPlanes">
                        <ul class="TabbedPanelsTabGroup">
                            <li class="TabbedPanelsTab" onclick="mostrar_opc_consulta(true);">EVENTOS PBV</li> 
                            <li class="TabbedPanelsTab" onclick="mostrar_opc_consulta(true);">NO AFECTA DESCARGUE</li> 
                            <li class="TabbedPanelsTab" onclick="mostrar_opc_consulta(false);">PARETO</li> 
                        </ul>
                        <div class="TabbedPanelsContentGroup" style="min-height:490px">
                            <div class="TabbedPanelsContent">
                                <div id="demorasEsperasDia">
                                </div>
                                <script type="text/javascript">
                                    consultarDemorasDia();
                                </script>
                            </div>
                            <div class="TabbedPanelsContent">
                                <div id="vagonesFallaApertura"></div>
                                <script type="text/javascript">
                                    consultarVagonesFallaApertura();
                                </script>
                            </div>
                            <div class="TabbedPanelsContent">
                                <form id="frm_consulta_pareto" method="post" action="#"
                                      onsubmit="return consultarParetoVagones();" > 
                                    <table class="msj_busqueda" width="100%" cellpadding="0" cellspacing="0" border="0">
                                        <tr>
                                            <td width="70px"><label><b>DIAS ANTES:</b></label></td>
                                            <td align="left" width="100px">
                                                <input type="text" id="diasAntes" name="diasAntes" class="tabla_kpi_text_c"
                                                       style="width:70px;" value="3"/>
                                            </td>
                                            <td width="70px"><label><b>LOCOMOTORAS:</b></label></td>
                                            <td align="left" width="150px">
                                                <input type="text" id="locomotoras" name="locomotoras" class="tabla_kpi_text_c"
                                                       style="width:120px;" value="" readonly="readonly" onclick="sel_locomotora_pareto()"/>
                                            </td>
                                            <td align="left" width="80px">
                                                <input type="button" id="consultarP" value="Consultar" class="boton2"
                                                       onclick="consultarParetoVagones();" />
                                            </td>
                                            <td align="left">
                                                <span class="aviso_error_p" id="msj" style="display:none">
                                                    Debe ingresar una fecha de consulta
                                                </span> 
                                            </td>
                                        </tr>
                                    </table>
                                </form>
                                <div id="paretoVagones">
                                </div>
                                <script type="text/javascript">
                                    
                                </script>
                            </div>
                        </div>
                    </div>
                    <script type="text/javascript">
                        var paneles = new Spry.Widget.TabbedPanels("tabPlanes");
                    </script> 
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco"></div>
    <div id="div_contenedor_pop" class="contenedor_pop">
        <div id="div_pop" class="pop"></div>
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>