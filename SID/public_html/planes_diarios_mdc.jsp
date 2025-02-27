<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Planes Ajustados MDC</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/calendario/zebra_datepicker_metallic.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryTabbedPanels.css" rel="stylesheet" type="text/css" />
    
    
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script  src="js/SpryData.js" type="text/javascript"></script> 
    <script src="js/jquery.js" type="text/javascript"></script>
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    <script src="js/SpryTabbedPanels.js" type="text/javascript"></script> 
    <script src="js/zebra_datepicker.js" type="text/javascript"></script>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
    
  </head>

  <body onload="consultarPlanes('X');consultarPlanes('Y');">
    
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="140" />
    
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
    <c:set var="fecha" value="${fechaKpi.fechaActual}"/>
    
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
            <tr><td><c:out value="${menu.htmlMenu}" escapeXml="false"/></td></tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <table class="fecha_kpi" border="0" cellpadding="0" cellspacing="0" align="center">
                        <tr>
                            <td align="center" colspan="2">
                                <c:out value="${fecha.fechaActual}"/>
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
                     <div class="TabbedPanels" id="tabPlanes">
                        <ul class="TabbedPanelsTabGroup">
                            <li class="TabbedPanelsTab">PLANES DIARIOS AJUSTADOS</li> 
                            <li class="TabbedPanelsTab">PLANES SEMANALES AJUSTADOS</li> 
                        </ul>
                        <div class="TabbedPanelsContentGroup" style="min-height:490px">
                            <div class="TabbedPanelsContent">
                                <div>
                                    <form id="frm_consulta" name="frm_consulta" method="post" action="#"
                                          onsubmit="return consultarPlanes();" > 
                                        <table class="msj_busqueda" width="100%" cellpadding="0" cellspacing="0">
                                            <tr>
                                                <td width="89"><label><b>FECHA PLAN:</b></label></td>
                                                <td align="left" width="151">
                                                    <input type="text" id="fechaBusquedaX" name="fechaBusquedaX" class="tabla_kpi_text_c"
                                                           style="width:120px;cursor:pointer"  value="<c:out value="${fecha.fechaActual}"/>"
                                                           />
                                                    <input type="hidden" id="fechaPlanX" name="fechaPlanX" value="<c:out value="${fecha.fechaActual}"/>"/>
                                                </td>
                                                <td align="left" width="80">
                                                    <input type="button" id="consultar" value="Consultar" class="boton2"
                                                           onclick="consultarPlanes('X');" />
                                                </td>
                                                <td align="left" width="310">
                                                    <span class="aviso_error" id="msjX" style="display:none">
                                                        Debe ingresar una fecha de consulta
                                                    </span> 
                                                </td>
                                            </tr>
                                        </table>
                                    </form>
                                </div>
                                <div id="planesAjustadosX">
                                    PLANES DIARIOS AJUSTADOS
                                </div>
                            </div>
                            <div class="TabbedPanelsContent"  id="planesSemanales">
                                <div>
                                    <form id="frm_consulta" name="frm_consulta" method="post" action="#"
                                          onsubmit="return consultarPlanes();" > 
                                        <table class="msj_busqueda" width="100%" cellpadding="0" cellspacing="0">
                                            <tr>
                                                <td width="90"><label><b>INICIO SEMANA:</b></label></td>
                                                <td align="left" width="110px">
                                                    <input type="text" id="fechaBusquedaY" name="fechaBusquedaY" class="tabla_kpi_text_c"
                                                           style="width:120px;cursor:pointer"  value="<c:out value="${fecha.juevesSemana}"/>"
                                                           />
                                                    <input type="hidden" id="fechaPlanY" name="fechaPlanY" value="<c:out value="${fecha.fechaActual}"/>"/>
                                                </td>
                                                <td align="left" width="80px">
                                                    <input type="button" id="consultarY" value="Consultar" class="boton2"
                                                           onclick="consultarPlanes('Y');" />
                                                </td>
                                                <td align="left">
                                                    <span class="aviso_error" id="msjY" style="display:none">
                                                        Debe ingresar una fecha de consulta
                                                    </span> 
                                                </td>
                                            </tr>
                                        </table>
                                    </form>
                                </div>
                                <div id="planesAjustadosY">
                                    PLANES SEMANALES AJUSTADOS
                                </div>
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
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    <script src="js/planesMDC.js" type="text/javascript"></script>
  </body>
</html>