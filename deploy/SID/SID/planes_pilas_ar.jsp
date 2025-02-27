<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%response.setHeader("Cache-Control","no-cache");%>
<%response.setHeader("Pragma","no-cache");%>
<%response.setDateHeader("Expires",-1);%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Pilas de alta residencia</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/calendar.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <link href="css/tablesorter/style.css" rel="stylesheet" type="text/css" />
    
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/calendar.js" type="text/javascript"></script>
    <script src="js/calendar_var.js" type="text/javascript"></script>
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script>
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    <script src="js/SpryEffects.js" type="text/javascript"></script> 
    <script src="js/jquery.js" type="text/javascript"></script> 
    <script src="js/planes_pilas_ar.js" type="text/javascript"></script>    
    <script src="js/SpryData.js" type="text/javascript"></script>
    <script src="js/SpryUtils.js" type="text/javascript"></script>
    <script language="JavaScript" type="text/JavaScript" src="js/jquery.tablesorter.js"></script>
  </head>

  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="160" />
    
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
                                <c:out value="${fecha.fechaKpi}"/>
                                <input type="hidden" id="fechaKpi" name="fechaKpi" value="<c:out value="${fecha.fechaKpi}"/>"/>
                            </td>
                        </tr>
                        <tr class="info_small">
                            <td width="50%">Periodo: <c:out value="${fecha.periodoKpi}"/></td>
                            <td>D&iacute;as Periodo: <c:out value="${fecha.nroDiasPeriodo}"/></td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <table class="msj_busqueda" width="100%" border="0" cellpadding="0" cellspacing="0">
                        <tr>
                            <td width="120px" align="right">
                                <label title="Fecha de salida"><b>RANGO DE CONSULTA:</b></label>
                            </td>
                            <td align="left" width="260">
                                <input type="text" id="fechaConsulta" name="fechaConsulta" class="tabla_kpi_text_c"
                                       style="width:100px;cursor:pointer" readonly="readonly" value="${fecha.fechaKpi}"
                                       onclick="return showCalendar('fechaConsulta', 'mm/dd/y');"
                                       title="Consultar Desde"/>
                                       &nbsp;-&nbsp;
                                <input type="text" id="fechaConsultaH" name="fechaConsultaH" class="tabla_kpi_text_c"
                                       style="width:100px;cursor:pointer" readonly="readonly" value="${fecha.fechaActual}"
                                       onclick="return showCalendar('fechaConsultaH', 'mm/dd/y');"
                                       title="Consultar Hasta"/>
                            </td>
                            <td align="left">
                                <input type="button" id="consultar" value="Consultar" class="boton2" onclick="consultarPlanesPilasAr();"/>
                            </td>
                            <td valign="middle" width="80px" align="right" id="imgNuevo">
                                <img src="img/add_evento.png" alt="Nuevo plan"/>
                            </td>
                            <td class="titulo1" width="65px" align="right" valign="middle" id="nuevoBuque">
                                <a href="#" class="nuevo" onclick="nuevoPlan();">Nuevo Plan</a>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        <div class="area_sombreada" id="nuevo_plan" style="min-height:130px;display:none;margin-bottom:10px">
            <div id="consultaSlate" style="width:98%;padding:4px">
            </div>
        </div>
        <div id="planesPilasAr" style="width:715px;"></div>
        <div id="div_contenedor_pop" class="contenedor_pop">
            <div id="div_pop" class="pop"></div>
        </div>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    <script type="text/javascript">
        consultarPlanesPilasAr();
    </script>
  </body>
</html>