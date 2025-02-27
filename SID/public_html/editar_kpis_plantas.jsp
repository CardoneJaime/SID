<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - KPIs de Trenes</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryTabbedPanels.css" rel="stylesheet" type="text/css" />
    
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    <script src="js/SpryValidationCheckbox.js" type="text/javascript"></script>
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script>
    <script src="js/SpryData.js" type="text/javascript"></script>
    <script src="js/SpryUtils.js" type="text/javascript"></script>
    <script src="js/SpryTabbedPanels.js" type="text/javascript"></script> 
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
    
  </head>

  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    
    <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}">
        <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
    </c:if>
    <c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="1" />
    
    <c:if test="${empty sessionScope.usuario}"> 
        <c:set  target="${conexion}" property="cerrarConexion" value="true" /> 
        <c:redirect url="msj.jsp"> 
            <c:param name="caso" value="NO_IDENTIFICADO"/> 
        </c:redirect> 
        </c:if> 
        <c:if test="${sesion.usuarioActividad == false}">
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
    
    <c:set target="${endosos}" property="conexion" value="${conexion}"/>
    <c:set target="${endosos}" property="codActividadBusqueda" value="30"/>
    <c:set var="endosoActual" value="${endosos.endosoActividad}"/>
    
    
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
            <tr><td class="spacer1"></td></tr>
            <tr>
                <td>
                    <table class="fecha_kpi" border="0" cellpadding="0" 
                           cellspacing="0" align="center">
                        <tr>
                            <td align="center" colspan="2">
                                <c:out value="${fecha.fechaKpi}"/>
                            </td>
                        </tr>
                        <tr class="info_small">
                            <td width="50%" >Periodo: <c:out value="${fecha.periodoKpi}"/></td>
                            <td>D&iacute;as Periodo: <c:out value="${fecha.nroDiasPeriodo}"/></td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr><td class="spacer1"></td></tr>
            <tr>
                <td>
                    <c:choose>
                        <c:when test="${not empty endosoActual}">
                            <div class="msj_alert">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td valign="middle">
                                            <b>No esposible iniciar la edici&oacute;n. Existe un endoso activo para estos indicadores.</b><br/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td><c:out value="${endosoActual.usrEndoso}"/><br/></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <c:out value="${endosoActual.fecEndoso}"/>&nbsp;&nbsp;&nbsp;
                                            <a href="#">Ver detalles</a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <jsp:useBean id="kpisPlantas" class="com.cerrejoncoal.sid.controladores.ConsultarKpiPlantas" scope="page" />
                            <c:set target="${kpisPlantas}" property="conexion" value="${conexion}"/>
                            <c:set var="auxKpis" value="${kpisPlantas.kpisPlantasTurno}" />
                            
                            <div class="TabbedPanels" id="tabEdicionPlantas">
                                <ul class="TabbedPanelsTabGroup">
                                    <li class="TabbedPanelsTab">PLANTA DE LAVADO</li> 
                                    <li class="TabbedPanelsTab">PLANTA DE TRITURACION PRINCIPAL</li> 
                                    <li class="TabbedPanelsTab">PLANTA DE TRITURACION SECUNDARIA</li> 
                                </ul>
                                <div class="TabbedPanelsContentGroup" style="min-height:250px">
                                    <div class="TabbedPanelsContent">
                                        <br/><br/>
                                        <div class="titulo1">EDICION DE DATOS DEL DIA (EQUIPO : 2040000)</div>
                                        <span class="info_small">Ingrese el nuevo valor para cada indicador en el respectivo turno</span><br/><br/>
                                        
                                        <c:forEach var="aux" items="${auxKpis}">
                                            <c:if test="${aux.tipo=='PL'}">
                                                <form id="frmEditPl<c:out value="${aux.turno}"/>" action="set_editar_kpis_plantas.jsp" 
                                                      method="post" onsubmit="return actualizar('PL','<c:out value="${aux.turno}"/>')">
                                                    
                                                    <div class="titulo1">TURNO <c:out value="${aux.desTurno}"/></div>
                                                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi" width="100%">
                                                        <tr>
                                                            <th width="18%" align="center">Carb&oacute;n Alimentado</th>
                                                            <th width="18%" align="center">Carb&oacute;n Recuperado</th>
                                                            <th width="18%" align="center">Hrs Efectivas</th>
                                                            <th width="18%" align="center">Hrs DT</th>
                                                            <th width="18%" align="center">Hrs LP</th>
                                                            <th align="center">...</th>
                                                       </tr>
                                                       <tr>
                                                            <td align="center">
                                                                <input type="text" id="kpipl_<c:out value="${aux.turno}"/>_1" name="kpi_1" class="tabla_kpi_text_r" 
                                                                       value="<c:out value="${aux.valor1}"/>"/>
                                                                <input type="hidden" id="actual_kpipl_<c:out value="${aux.turno}"/>_1" name="actual_kpi_1" value="<c:out value="${aux.valor1}"/>"/>
                                                                <input type="hidden" id="des_kpipl_<c:out value="${aux.turno}"/>_1" name="des_kpi_1" value="Carbón Alimentado"/>
                                                                <script type="text/javascript">
                                                                    var validador1 = new Spry.Widget.ValidationTextField("kpipl_<c:out value="${aux.turno}"/>_1", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="kpipl_<c:out value="${aux.turno}"/>_2" name="kpi_2" class="tabla_kpi_text_r" 
                                                                       value="<c:out value="${aux.valor2}"/>"/>
                                                                <input type="hidden" id="actual_kpipl_<c:out value="${aux.turno}"/>_2" name="actual_kpi_2" value="<c:out value="${aux.valor2}"/>"/>
                                                                <input type="hidden" id="des_kpipl_<c:out value="${aux.turno}"/>_2" name="des_kpi_2" 
                                                                       value="Carbón Recuperado. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador2 = new Spry.Widget.ValidationTextField("kpipl_<c:out value="${aux.turno}"/>_2", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="kpipl_<c:out value="${aux.turno}"/>_3" name="kpi_3" class="tabla_kpi_text_r" 
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsEfectivas}" pattern="0.00" />"/>
                                                                <input type="hidden" id="actual_kpipl_<c:out value="${aux.turno}"/>_3" name="actual_kpi_3"
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsEfectivas}" pattern="0.00" />"/>
                                                                <input type="hidden" id="des_kpipl_<c:out value="${aux.turno}"/>_3" name="des_kpi_3" 
                                                                       value="Hrs Efectivas Planta Lavado. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador3 = new Spry.Widget.ValidationTextField("kpipl_<c:out value="${aux.turno}"/>_3", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="kpipl_<c:out value="${aux.turno}"/>_4" name="kpi_4" class="tabla_kpi_text_r" 
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsDt}" pattern="0.00" />"/>
                                                                <input type="hidden" id="actual_kpipl_<c:out value="${aux.turno}"/>_4" name="actual_kpi_4"
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsDt}" pattern="0.00" />"/>
                                                                <input type="hidden" id="des_kpipl_<c:out value="${aux.turno}"/>_4" name="des_kpi_4" 
                                                                       value="Hrs DT  Planta Lavado. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador4 = new Spry.Widget.ValidationTextField("kpipl_<c:out value="${aux.turno}"/>_4", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="kpipl_<c:out value="${aux.turno}"/>_5" name="kpi_5" class="tabla_kpi_text_r" 
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsLp}" pattern="0.00" />"/>
                                                                <input type="hidden" id="actual_kpipl_<c:out value="${aux.turno}"/>_5" name="actual_kpi_5"
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsLp}" pattern="0.00" />"/>
                                                                <input type="hidden" id="des_kpipl_<c:out value="${aux.turno}"/>_5" name="des_kpi_5" 
                                                                       value="Hrs LP  Planta Lavado. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador5 = new Spry.Widget.ValidationTextField("kpipl_<c:out value="${aux.turno}"/>_5", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center" id="okpl_<c:out value="${aux.turno}"/>">
                                                                <img src="img/guardar.png" alt="Guardar" align="middle"
                                                                     onclick="actualizar('PL','<c:out value="${aux.turno}"/>')" 
                                                                     style="cursor:pointer"/>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                    <input type="hidden" id="equipopl_<c:out value="${aux.turno}"/>" name="equipo"
                                                           value="<c:out value="${aux.equipo}"/>"/>
                                                    <input type="hidden" id="tipopl_<c:out value="${aux.turno}"/>" name="tipo"
                                                           value="PL"/>
                                                    <input type="hidden" id="turnopl_<c:out value="${aux.turno}"/>" name="turno"
                                                           value="<c:out value="${aux.turno}"/>"/>
                                                    <input type="hidden" id="justificacionpl_<c:out value="${aux.turno}"/>" name="justificacion"
                                                           value=""/>
                                                </form>
                                                <br/>
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                    <div class="TabbedPanelsContent">
                                        <br/><br/>
                                        <div class="titulo1">EDICION DE DATOS DEL DIA (EQUIPO : 2000000)</div>
                                        <span class="info_small">Ingrese el nuevo valor para cada indicador en el respectivo turno</span><br/><br/>
                                        
                                        <c:forEach var="aux" items="${auxKpis}">
                                            <c:if test="${(aux.tipo=='PT')&&(aux.equipo=='2000000')}">
                                                <form id="frmEditPT1<c:out value="${aux.turno}"/>" action="set_editar_kpis_plantas.jsp" 
                                                      method="post" onsubmit="return actualizar('PT1','<c:out value="${aux.turno}"/>')">
                                                    
                                                    <div class="titulo1">TURNO <c:out value="${aux.desTurno}"/></div>
                                                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi" width="100%">
                                                        <tr>
                                                            <th width="22%" align="center">Carb&oacute;n Triturado</th>
                                                            <th width="22%" align="center">Hrs Efectivas</th>
                                                            <th width="22%" align="center">Hrs DT</th>
                                                            <th width="22%" align="center">Hrs LP</th>
                                                            <th align="center">...</th>
                                                       </tr>
                                                       <tr>
                                                            <td align="center">
                                                                <input type="text" id="kpipt1_<c:out value="${aux.turno}"/>_1" name="kpi_1" class="tabla_kpi_text_r" 
                                                                       value="<c:out value="${aux.valor1}"/>"/>
                                                                <input type="hidden" id="actual_kpipt1_<c:out value="${aux.turno}"/>_1" name="actual_kpi_1" value="<c:out value="${aux.valor1}"/>"/>
                                                                <input type="hidden" id="des_kpipt1_<c:out value="${aux.turno}"/>_1" name="des_kpi_1" 
                                                                       value="Carbón Triturado Planta Principal. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador1 = new Spry.Widget.ValidationTextField("kpipt1_<c:out value="${aux.turno}"/>_1", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="kpipt1_<c:out value="${aux.turno}"/>_3" name="kpi_3" class="tabla_kpi_text_r" 
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsEfectivas}" pattern="0.00" />"/>
                                                                <input type="hidden" id="actual_kpipt1_<c:out value="${aux.turno}"/>_3" name="actual_kpi_3"
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsEfectivas}" pattern="0.00" />"/>
                                                                <input type="hidden" id="des_kpipt1_<c:out value="${aux.turno}"/>_3" name="des_kpi_3" 
                                                                       value="Hrs Efectivas Planta Principal. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador3 = new Spry.Widget.ValidationTextField("kpipt1_<c:out value="${aux.turno}"/>_3", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="kpipt1_<c:out value="${aux.turno}"/>_4" name="kpi_4" class="tabla_kpi_text_r" 
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsDt}" pattern="0.00" />"/>
                                                                <input type="hidden" id="actual_kpipt1_<c:out value="${aux.turno}"/>_4" name="actual_kpi_4"
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsDt}" pattern="0.00" />"/>
                                                                <input type="hidden" id="des_kpipt1_<c:out value="${aux.turno}"/>_4" name="des_kpi_4" 
                                                                       value="Hrs DT Planta Principal. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador4 = new Spry.Widget.ValidationTextField("kpipt1_<c:out value="${aux.turno}"/>_4", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="kpipt1_<c:out value="${aux.turno}"/>_5" name="kpi_5" class="tabla_kpi_text_r" 
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsLp}" pattern="0.00" />"/>
                                                                <input type="hidden" id="actual_kpipt1_<c:out value="${aux.turno}"/>_5" name="actual_kpi_5"
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsLp}" pattern="0.00" />"/>
                                                                <input type="hidden" id="des_kpipt1_<c:out value="${aux.turno}"/>_5" name="des_kpi_5" 
                                                                       value="Hrs LP Planta Principal. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador5 = new Spry.Widget.ValidationTextField("kpipt1_<c:out value="${aux.turno}"/>_5", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center" id="okpt1_<c:out value="${aux.turno}"/>">
                                                                <img src="img/guardar.png" alt="Guardar" align="middle"
                                                                     onclick="actualizar('PT1','<c:out value="${aux.turno}"/>')" 
                                                                     style="cursor:pointer"/>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                    <input type="hidden" id="equipopt1_<c:out value="${aux.turno}"/>" name="equipo"
                                                           value="<c:out value="${aux.equipo}"/>"/>
                                                    <input type="hidden" id="tipopt1_<c:out value="${aux.turno}"/>" name="tipo"
                                                           value="PL"/>
                                                    <input type="hidden" id="turnopt1_<c:out value="${aux.turno}"/>" name="turno"
                                                           value="<c:out value="${aux.turno}"/>"/>
                                                    <input type="hidden" id="justificacionpt1_<c:out value="${aux.turno}"/>" name="justificacion"
                                                           value=""/>
                                                </form>
                                                <br/>
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                    <div class="TabbedPanelsContent">
                                        <br/><br/>
                                        <div class="titulo1">EDICION DE DATOS DEL DIA (EQUIPO : 3000000)</div>
                                        <span class="info_small">Ingrese el nuevo valor para cada indicador en el respectivo turno</span><br/><br/>
                                        
                                        <c:forEach var="aux" items="${auxKpis}">
                                            <c:if test="${(aux.tipo=='PT')&&(aux.equipo=='3000000')}">
                                                <form id="frmEditPT2<c:out value="${aux.turno}"/>" action="set_editar_kpis_plantas.jsp" 
                                                      method="post" onsubmit="return actualizar('PT2','<c:out value="${aux.turno}"/>')">
                                                    
                                                    <div class="titulo1">TURNO <c:out value="${aux.desTurno}"/></div>
                                                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi" width="100%">
                                                        <tr>
                                                            <th width="22%" align="center">Carb&oacute;n Triturado</th>
                                                            <th width="22%" align="center">Hrs Efectivas</th>
                                                            <th width="22%" align="center">Hrs DT</th>
                                                            <th width="22%" align="center">Hrs LP</th>
                                                            <th align="center">...</th>
                                                       </tr>
                                                       <tr>
                                                            <td align="center">
                                                                <input type="text" id="kpipt2_<c:out value="${aux.turno}"/>_1" name="kpi_1" class="tabla_kpi_text_r" 
                                                                       value="<c:out value="${aux.valor1}"/>"/>
                                                                <input type="hidden" id="actual_kpipt2_<c:out value="${aux.turno}"/>_1" name="actual_kpi_1" value="<c:out value="${aux.valor1}"/>"/>
                                                                <input type="hidden" id="des_kpipt2_<c:out value="${aux.turno}"/>_1" name="des_kpi_1" 
                                                                       value="Carbón Triturado Planta Secundaria. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador1 = new Spry.Widget.ValidationTextField("kpipt2_<c:out value="${aux.turno}"/>_1", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="kpipt2_<c:out value="${aux.turno}"/>_3" name="kpi_3" class="tabla_kpi_text_r" 
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsEfectivas}" pattern="0.00" />"/>
                                                                <input type="hidden" id="actual_kpipt2_<c:out value="${aux.turno}"/>_3" name="actual_kpi_3"
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsEfectivas}" pattern="0.00" />"/>
                                                                <input type="hidden" id="des_kpipt2_<c:out value="${aux.turno}"/>_3" name="des_kpi_3" 
                                                                       value="Hrs Efectivas Planta Secundaria. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador3 = new Spry.Widget.ValidationTextField("kpipt2_<c:out value="${aux.turno}"/>_3", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="kpipt2_<c:out value="${aux.turno}"/>_4" name="kpi_4" class="tabla_kpi_text_r" 
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsDt}" pattern="0.00" />"/>
                                                                <input type="hidden" id="actual_kpipt2_<c:out value="${aux.turno}"/>_4" name="actual_kpi_4"
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsDt}" pattern="0.00" />"/>
                                                                <input type="hidden" id="des_kpipt2_<c:out value="${aux.turno}"/>_4" name="des_kpi_4" 
                                                                       value="Hrs DT Planta Secundaria. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador4 = new Spry.Widget.ValidationTextField("kpipt2_<c:out value="${aux.turno}"/>_4", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="kpipt2_<c:out value="${aux.turno}"/>_5" name="kpi_5" class="tabla_kpi_text_r" 
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsLp}" pattern="0.00" />"/>
                                                                <input type="hidden" id="actual_kpipt2_<c:out value="${aux.turno}"/>_5" name="actual_kpi_5"
                                                                       value="<fmt:formatNumber type="number" value="${aux.hrsLp}" pattern="0.00" />"/>
                                                                <input type="hidden" id="des_kpipt2_<c:out value="${aux.turno}"/>_5" name="des_kpi_5" 
                                                                       value="Hrs LP Planta Secundaria. Turno:<c:out value="${aux.turno}"/>"/>
                                                                <script type="text/javascript">
                                                                    var validador5 = new Spry.Widget.ValidationTextField("kpipt2_<c:out value="${aux.turno}"/>_5", "real");
                                                                </script>
                                                            </td>
                                                            <td align="center" id="okpt2_<c:out value="${aux.turno}"/>">
                                                                <img src="img/guardar.png" alt="Guardar" align="middle"
                                                                     onclick="actualizar('PT2','<c:out value="${aux.turno}"/>')" 
                                                                     style="cursor:pointer"/>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                    <input type="hidden" id="equipopt2_<c:out value="${aux.turno}"/>" name="equipo"
                                                           value="<c:out value="${aux.equipo}"/>"/>
                                                    <input type="hidden" id="tipopt2_<c:out value="${aux.turno}"/>" name="tipo"
                                                           value="PL"/>
                                                    <input type="hidden" id="turnopt2_<c:out value="${aux.turno}"/>" name="turno"
                                                           value="<c:out value="${aux.turno}"/>"/>
                                                    <input type="hidden" id="justificacionpt2_<c:out value="${aux.turno}"/>" name="justificacion"
                                                           value=""/>
                                                </form>
                                                <br/>
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                </div>
                            </div>
                            <br/><br/>
                            <table border="0" id="valJustificacion">
                                <tr><td><label><b>JUSTIFICACION:</b></label></td></tr>
                                <tr>
                                    <td>
                                        <textarea id="justificaciongrl" name="justificacion" onclick="valJustificacion.reset();"
                                                  cols="40" rows="3" style="width:320px"></textarea>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="spacer1" align="center">
                                        <div class="textareaRequiredMsg" style="width:250px;">Debe ingresar una justificaci&oacute;n</div>
                                    </td>
                                </tr>
                            </table>
                            <script type="text/javascript">
                                var valJustificacion = new Spry.Widget.ValidationTextarea("valJustificacion", {isRequired:true});
                            </script>
                                           
                        </c:otherwise>
                    </c:choose>                
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    
    <script type="text/javascript">
        
        var paneles = new Spry.Widget.TabbedPanels("tabEdicionPlantas");
        
        function actualizar(tipo,turno){
            
            var desTurno = (turno=="D")? "DIURNO" : "NOCTURNO";
            if (valJustificacion.validate()){
                if (tipo == "PL"){
                    if (confirm("Está seguro de actualizar los datos de lavado para el turno " + desTurno + " ?.")){
                       var frmEdit = document.getElementById("frmEditPl" + turno);
                       document.getElementById("justificacionpl_" + turno).value = document.getElementById("justificaciongrl").value;
                       if(Spry.Widget.Form.validate(frmEdit)){
                            Spry.Utils.setInnerHTML("okpl_" + turno,"<img src='img/cargando2.gif' alt='Actualizando'/>");
                            Spry.Utils.submitForm(frmEdit,function(req){
                                Spry.Utils.setInnerHTML("okpl_" + turno,req.xhRequest.responseText);
                            });
                       }
                    }
                }else
                if (tipo == "PT1"){
                    if (confirm("Está seguro de actualizar los datos de la planta de trituración principal para el turno " + desTurno + " ?.")){
                       var frmEdit = document.getElementById("frmEditPT1" + turno);
                       document.getElementById("justificacionpt1_" + turno).value = document.getElementById("justificaciongrl").value;
                       if(Spry.Widget.Form.validate(frmEdit)){
                            Spry.Utils.setInnerHTML("okpt1_" + turno,"<img src='img/cargando2.gif' alt='Actualizando'/>");
                            Spry.Utils.submitForm(frmEdit,function(req){
                                Spry.Utils.setInnerHTML("okpt1_" + turno,req.xhRequest.responseText);
                            });
                       }
                    }
                }else
                if (tipo == "PT2"){
                    if (confirm("Está seguro de actualizar los datos de la planta de trituración secundaria para el turno " + desTurno + " ?.")){
                       var frmEdit = document.getElementById("frmEditPT2" + turno);
                       document.getElementById("justificacionpt2_" + turno).value = document.getElementById("justificaciongrl").value;
                       if(Spry.Widget.Form.validate(frmEdit)){
                            Spry.Utils.setInnerHTML("okpt2_" + turno,"<img src='img/cargando2.gif' alt='Actualizando'/>");
                            Spry.Utils.submitForm(frmEdit,function(req){
                                Spry.Utils.setInnerHTML("okpt2_" + turno,req.xhRequest.responseText);
                            });
                       }
                    }
                }
            }
            return false;
        }
                
        function ocultarAvisoError(){
            document.getElementById("avisoError").style.display = "none";
        }
    </script>
    
    
  </body>
</html>