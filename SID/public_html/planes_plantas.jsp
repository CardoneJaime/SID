<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Planes Plantas</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/calendar.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryTabbedPanels.css" rel="stylesheet" type="text/css" />
    
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/endosos.js" type="text/javascript"></script>
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script> 
    <script src="js/calendar.js" type="text/javascript"></script>
    <script src="js/calendar_var.js" type="text/javascript"></script>
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script>
    <script src="js/SpryTabbedPanels.js" type="text/javascript"></script> 
    
    <script src="js/planesPlantas.js" type="text/javascript"></script>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
    
  </head>

  <body onload="consultarPlanes();consultarEventos();consultarPlantasMims();">
    
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="60" />
    
    <c:if test="${empty sessionScope.usuario}"> 
    <c:set  target="${conexion}" property="cerrarConexion" value="true" /> <c:redirect url="msj.jsp"> <c:param name="caso" value="NO_IDENTIFICADO"/> </c:redirect> </c:if> <c:if test="${sesion.usuarioActividad == false}">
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
                          onsubmit="return consultarPlanes();" > 
                        <table class="msj_busqueda" width="100%">
                            <tr>
                                <td width="75px" height="30px"><label><b>FECHA PLAN:</b></label></td>
                                <td align="left" width="110px">
                                    <input type="text" id="fechaBusqueda" name="fechaBusqueda" class="tabla_kpi_text_c"
                                           style="width:100px;cursor:pointer" readonly="readonly" value="<c:out value="${fecha.fechaKpi}"/>"
                                           onclick="ocultarMsj();return showCalendar('fechaBusqueda', 'mm/dd/y');"/>
                                           
                                    <input type="hidden" id="fechaPlan" name="fechaPlan" value="<c:out value="${fecha.fechaKpi}"/>"/>
                                </td>
                                <td align="left" width="80px">
                                    <input type="button" id="consultar" value="Consultar" class="boton2"
                                           onclick="consultarPlanes();consultarEventos();" />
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
                     <div class="TabbedPanels" id="tabPlantas">
                        <ul class="TabbedPanelsTabGroup">
                            <li class="TabbedPanelsTab" onclick="mostrarFechaPlan(true);" >GENERALES</li> 
                            <li class="TabbedPanelsTab" onclick="mostrarFechaPlan(true);" >EVENTOS</li> 
                            <li class="TabbedPanelsTab" onclick="mostrarFechaPlan(false);">DATOS EN MIMS</li> 
                        </ul>
                        <div class="TabbedPanelsContentGroup" style="min-height:490px">
                            <div class="TabbedPanelsContent"   id="planesPlantas">
                                GENERALES
                            </div>
                            <div class="TabbedPanelsContent"  id="planesEventos">
                                EVENTOS
                            </div>
                            <div class="TabbedPanelsContent">
                                <form id="frm_consulta" name="frm_consulta" method="post" action="#"
                                      onsubmit="return consultarPlantasMims();" > 
                                    <table class="msj_busqueda" width="100%">
                                        <tr>
                                            <td align="left" width="170px">
                                                <label><b>DESDE:</b></label>
                                                <input type="text" id="fechaInicio" name="fechaInicio" class="tabla_kpi_text_c"
                                                       style="width:100px;cursor:pointer" readonly="readonly" value="<c:out value="${fecha.fechaKpi}"/>"
                                                       onclick="ocultarMsjMims();return showCalendar('fechaInicio', 'mm/dd/y');"/>
                                                       
                                            </td>
                                            <td align="left" width="170px">
                                                <label><b>HASTA:</b></label>
                                                <input type="text" id="fechaFin" name="fechaFin" class="tabla_kpi_text_c"
                                                       style="width:100px;cursor:pointer" readonly="readonly" value="<c:out value="${fecha.fechaKpi}"/>"
                                                       onclick="ocultarMsjMims();return showCalendar('fechaFin', 'mm/dd/y');"/>
                                                       
                                            </td>
                                            <td align="left" width="80px">
                                                <input type="button" id="consultarMims" value="Consultar Mims" class="boton2"
                                                       onclick="consultarPlantasMims();" />
                                            </td>
                                            <td align="left">
                                                <span class="aviso_error" id="msjMims" style="display:none">
                                                    Debe ingresar el rango de fechas
                                                </span> 
                                            </td>
                                        </tr>
                                    </table>
                                </form>
                                <div id="datosMims"></div>
                            </div> 
                        </div>
                    </div>
                    <script type="text/javascript">
                        var paneles = new Spry.Widget.TabbedPanels("tabPlantas");
                    </script> 
                </td>
            </tr>
            
        </table>
        
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>