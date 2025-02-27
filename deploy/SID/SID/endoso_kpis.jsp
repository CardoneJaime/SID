<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Endoso de Indicadores</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryValidationCheckbox.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    
    <script src="js/SpryValidationCheckbox.js" type="text/javascript"></script> 
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script> 
    <script src="js/endosos.js" type="text/javascript"></script>
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
  </head>

  <body onload="iniciarConteo()">
    <c:if test="${empty param.codActividad}">
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="NO_ACTIVIDAD"/>
        </c:redirect>
    </c:if>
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
    <c:set target="${sesion}" property="codActividadBusqueda" value="${param.codActividad}" />
    
    <c:if test="${empty sessionScope.usuario}"> 
        <c:set  target="${conexion}" property="cerrarConexion" value="true" /> 
        <c:redirect url="msj.jsp"> 
            <c:param name="caso" value="NO_IDENTIFICADO"/> 
        </c:redirect> </c:if> <c:if test="${sesion.usuarioActividad == false}">
        <jsp:setProperty name="conexion" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="NO_AUTORIZADO"/>
        </c:redirect>
    </c:if>
    
    <c:if test="${sesion.actividadActiva == false}">
        <jsp:setProperty name="conexion" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="ACT_INACTIVA"/>
        </c:redirect>
    </c:if>
    
    <c:set target="${endosos}" property="conexion" value="${conexion}"/>
    <c:set target="${endosos}" property="codActividadBusqueda" value="${param.codActividad}"/>
    <c:set var="endosoActual" value="${endosos.endosoActividad}"/>
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    
    <c:choose>
        <c:when test="${param.codActividad==20}">
            <jsp:useBean id="kpisProd" class="com.cerrejoncoal.sid.controladores.ConsultarKpiProduccion" scope="page" />
            <c:set target="${kpisProd}" property="conexion" value="${conexion}"/>
            <c:set target="${kpisProd}" property="periodoDiaDia" value="${fecha.periodoKpi}"/>
            <c:set var="auxKpis" value="${kpisProd.kpisProduccion}" />
            <c:set var="numKpisConsultados" value="${kpisProd.numKpisConsultados}" />
            <c:set var="desKpis" value="PRODUCCION" />
        </c:when>
        
        <c:when test="${param.codActividad==30}">
            <jsp:useBean id="kpisPlantas" class="com.cerrejoncoal.sid.controladores.ConsultarKpiPlantas" scope="page" />
            <c:set target="${kpisPlantas}" property="conexion" value="${conexion}"/>
            <c:set var="auxKpis" value="${kpisPlantas.kpisPlantas}" />
            <c:set var="numKpisConsultados" value="${kpisPlantas.numKpisConsultados}" />
            <c:set var="desKpis" value="PLANTAS" />
        </c:when>
        
        <c:when test="${param.codActividad==40}">
            <jsp:useBean id="kpisPbv" class="com.cerrejoncoal.sid.controladores.ConsultarKpiPbv" scope="page" />
            <c:set target="${kpisPbv}" property="conexion" value="${conexion}"/>
            <c:set var="auxKpis" value="${kpisPbv.kpisPbv}" />
            <c:set var="numKpisConsultados" value="${kpisPbv.numKpisConsultados}" />
            <c:set var="desKpis" value="PUERTO BOLIVAR" />
            <c:set var="auxUltTren" value="${kpisPbv.ultimoTrenDescargado}"/>
        </c:when>
        
        <c:when test="${param.codActividad==180}">
            <jsp:useBean id="kpisOee" class="com.cerrejoncoal.sid.controladores.ConsultarKpiOee" scope="page" />
            <c:set target="${kpisOee}" property="conexion" value="${conexion}"/>
            <c:set var="auxKpis" value="${kpisOee.kpisOee}" />
            <c:set var="numKpisConsultados" value="${kpisOee.numKpisConsultados}" />
            <c:set var="desKpis" value="OEE" />
        </c:when>
        
        <c:otherwise>
            <c:set target="${conexion}" property="cerrarConexion" value="true" />
            <c:redirect url="msj.jsp">
                <c:param name="caso" value="NO_ACTIVIDAD"/>
            </c:redirect>
        </c:otherwise>
    </c:choose>
            
    <div class="cab_marco">
        <table>
            <tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr>
        </table>
    </div>
    <div class="marco_principal">
        <form id="frmEndoso" action="set_nuevo_endoso.jsp" method="post" onsubmit="return confirmar()">
            <table border="0" cellpadding="0" cellspacing="0" width="100%"  id="tblKpis">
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
                <c:choose>
                     <c:when test="${(param.codActividad==40)||(param.codActividad==180)}">
                        <tr>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty endosoActual}">
                                        <table id="infoKpi" class="msj_endosado" width="100%" cellpadding="2">
                                            <tr>
                                                <td valign="top" height="20px">
                                                    <b>INDICADORES ENDOSADOS</b>
                                                </td>                                                
                                            </tr>
                                            <tr>
                                                <td><c:out value="${endosoActual.usrEndoso}"/><br/></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <c:out value="${endosoActual.fecEndoso}"/>&nbsp;&nbsp;&nbsp;
                                                    <a href="consultar_endosos.jsp?codActividadEndoso=<c:out value="${param.codActividad}"/>&fechaKpi=<c:out value="${fecha.fechaKpi}"/>">
                                                        Ver detalles</a>
                                                </td>
                                            </tr>
                                           
                                        </table>
                                    </c:when>
                                    <c:otherwise>
                                        <jsp:useBean id="limiteEndoso" class="com.cerrejoncoal.sid.controladores.ConsultarLimitesEndoso" scope="page"/>
                                        <c:set target="${limiteEndoso}" property="codActividadBusqueda" value="${param.codActividad}"/>
                                        <c:set target="${limiteEndoso}" property="conexion" value="${conexion}"/>
                                        <c:set var="auxLimite" value="${limiteEndoso.limiteEndoso}" scope="page"/>
                                        <c:choose>
                                            <c:when test="${auxLimite.minRestantesHoy <= 10}">
                                                <c:set var = "claseInfo" value="msj_alert"/>
                                            </c:when>
                                            <c:otherwise>
                                                <c:set var = "claseInfo" value="msj_info"/>
                                            </c:otherwise>
                                        </c:choose>
                                        <div id="infoKpi" class="<c:out value="${claseInfo}"/>">
                                            <table border="0">
                                                <tr>
                                                    <td valign="top" height="20px">
                                                        <b>INDICADORES SIN ENDOSAR</b>
                                                    </td>                                                
                                                </tr>
                                                <tr>
                                                    <td width="165px" valign="top">
                                                        Hora limite de endoso : <b><c:out value="${auxLimite.horaLimite}"/></b>&nbsp;
                                                    </td>
                                                    <td valign="top" id="msjTiempoFaltante">
                                                        <c:choose>
                                                            <c:when test="${auxLimite.minRestantesHoy>0}">
                                                                (faltan <span id="minFaltantes"><c:out value="${auxLimite.minRestantesHoy}"/></span> min.)
                                                            </c:when>
                                                            <c:otherwise>
                                                                (tiempo excedido)
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                </tr>
                                                <c:if test="${not empty auxLimite.horaExtLimite}">
                                                    <tr>
                                                        <td width="165px" valign="top">
                                                            Hora limite extendida : <b><c:out value="${auxLimite.horaExtLimite}"/></b>&nbsp;
                                                        </td>
                                                        <td valign="top" id="msjTiempoExtFaltante">
                                                            <c:choose>
                                                                <c:when test="${auxLimite.minExtRestantesHoy>0}">
                                                                    (faltan <span id="minExtFaltantes"><c:out value="${auxLimite.minExtRestantesHoy}"/></span> min.)
                                                                </c:when>
                                                                <c:otherwise>
                                                                    (tiempo ext. excedido)
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </td>
                                                    </tr>
                                                </c:if>
                                            </table>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                                <br/>&nbsp;
                                <table border="0" width="100%" cellpadding="0" cellspacing="0">
                                    <tr>
                                        <td valign="top">
                                            <c:choose>
                                                <c:when test="${numKpisConsultados>0}">
                                                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                                                        <tr>
                                                            <c:choose>
                                                                <c:when test="${param.codActividad == 180}">
                                                                    <td colspan="3"><div class="titulo1">INDICADORES</div></td>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <td colspan="2"><div class="titulo1">INDICADORES</div></td>
                                                                </c:otherwise>
                                                            </c:choose>
                                                            
                                                            <th align="right" width="100px">D&iacute;a</th>
                                                            <th align="right" width="100px">Mes</th>
                                                            <th align="right" width="100px">A&ntilde;o</th>
                                                            <th>&nbsp;</th>
                                                        </tr>
                                                        <c:forEach var="aux" items="${auxKpis}">
                                                            <c:set var="claseVal" value=""/>
                                                            <c:set var="msgEndoso" value=""/>
                                                            <c:set var="claseValMes" value=""/>
                                                            <c:set var="msgEndosoMes" value=""/>
                                                            <c:set var="claseValYear" value=""/>
                                                            <c:set var="msgEndosoYear" value=""/>
                                                            <c:choose>
                                                                <c:when test="${(not empty endosoActual)&&(((aux.valorEndosadoDia - aux.valor) > 0.1)||((aux.valorEndosadoDia - aux.valor) < -0.1))}">
                                                                    <c:set var="claseVal" value="alerta_ind_cambio"/>
                                                                    <c:set var="msgEndoso" value="El valor endosado fue: ${aux.valorEndosadoDia} ${aux.und}"/>
                                                                </c:when>
                                                                <c:when test="${aux.indValidacion=='N'}">
                                                                    <c:set var="claseVal" value=""/>
                                                                </c:when>
                                                                <c:when test="${aux.valor<aux.valorMin}">
                                                                    <c:set var="claseVal" value="val_inferior"/>
                                                                </c:when>
                                                                <c:when test="${aux.valor>aux.valorMax}">
                                                                    <c:set var="claseVal" value="val_superior"/>
                                                                </c:when>
                                                            </c:choose>
                                                            <c:choose>
                                                                <c:when test="${(not empty endosoActual)&&(((aux.valorEndosadoMes - aux.valorMes)>0.1)||((aux.valorEndosadoMes - aux.valorMes)< -0.1))}">
                                                                    <c:set var="claseValMes" value="alerta_ind_cambio"/>
                                                                    <c:set var="msgEndosoMes" value="El endoso del mes es: ${aux.valorEndosadoMes} ${aux.und}"/>
                                                                </c:when>
                                                            </c:choose>
                                                            <c:choose>
                                                                <c:when test="${(not empty endosoActual)&&(((aux.valorEndosadoYear - aux.valorYear)>0.1)||((aux.valorEndosadoYear - aux.valorYear)<-0.1))}">
                                                                    <c:set var="claseValYear" value="alerta_ind_cambio"/>
                                                                    <c:set var="msgEndosoYear" value="El endoso del año es: ${aux.valorEndosadoYear} ${aux.und}"/>
                                                                </c:when>
                                                            </c:choose>
                                                            <tr>
                                                                <th width="180px" align="left"><c:out value="${aux.desKpi}"/></th>
                                                                <c:if test="${param.codActividad == 180}">
                                                                    <th width="100px" align="center"><c:out value="${aux.valorInfoAdicional}"/></th>
                                                                </c:if>
                                                                <th width="50px" align="center"><c:out value="${aux.und}"/></th>
                                                                <td nowrap="nowrap" align="right" class="<c:out value="${claseVal}"/>" title="<c:out value="${msgEndoso}"/>">
                                                                    <fmt:formatNumber type="number" value="${aux.valor}" pattern="${aux.formato}" />
                                                                </td>
                                                                <td nowrap="nowrap" align="right" class="<c:out value="${claseValMes}"/>" title="<c:out value="${msgEndosoMes}"/>">
                                                                    <fmt:formatNumber type="number" value="${aux.valorMes}" pattern="${aux.formato}" />
                                                                </td>
                                                                <td nowrap="nowrap" align="right" class="<c:out value="${claseValYear}"/>" title="<c:out value="${msgEndosoYear}"/>">
                                                                    <fmt:formatNumber type="number" value="${aux.valorYear}" pattern="${aux.formato}" />
                                                                </td>
                                                                <td width="40px" align="center">
                                                                    <c:choose>
                                                                        <c:when test="${empty endosoActual}">
                                                                            <input type="hidden" id='des_kpi_${aux.idKpi}_${aux.idKpi2}'
                                                                                   name='des_kpi_${aux.idKpi}_${aux.idKpi2}' value='<c:out value="${aux.desKpi}"/>'/>
                                                                            <input type="hidden" id='kpi_${aux.idKpi}_${aux.idKpi2}'
                                                                                       name='kpi_${aux.idKpi}_${aux.idKpi2}' value='<c:out value="${aux.valor}"/>'/>
                                                                            <c:if test="${not empty aux.idKpiMes}">
                                                                                <input type="hidden" id='des_kpi_${aux.idKpiMes}_${aux.idKpi2}'
                                                                                       name='des_kpi_${aux.idKpiMes}_${aux.idKpi2}' value='<c:out value="${aux.desKpiMes}"/>'/>
                                                                                <input type="hidden" id='kpi_${aux.idKpiMes}_${aux.idKpi2}'
                                                                                       name='kpi_${aux.idKpiMes}_${aux.idKpi2}' value='<c:out value="${aux.valorMes}"/>'/>
                                                                            </c:if>
                                                                            <c:if test="${not empty aux.idKpiYear}">
                                                                                <input type="hidden" id='des_kpi_${aux.idKpiYear}_${aux.idKpi2}'
                                                                                       name='des_kpi_${aux.idKpiYear}_${aux.idKpi2}' value='<c:out value="${aux.desKpiYear}"/>'/>
                                                                                <input type="hidden" id='kpi_${aux.idKpiYear}_${aux.idKpi2}'
                                                                                       name='kpi_${aux.idKpiYear}_${aux.idKpi2}' value='<c:out value="${aux.valorYear}"/>'/>
                                                                            </c:if>
                                                                            <input type="checkbox" id='ck_${aux.idKpi}_${aux.idKpi2}'
                                                                                   name='ck_${aux.idKpi}_${aux.idKpi2}' title="Revisado"
                                                                                   onclick="ocultarMsj()" />
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <img src="img/check.png" alt="endosado"/>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                    
                                                                </td>                                                
                                                            </tr>
                                                        </c:forEach>
                                                    </table>
                                                </c:when>
                                                <c:otherwise>
                                                    <div style="height:70px">AUN NO HAY DATOS DISPONIBLES</div>
                                                </c:otherwise>
                                            </c:choose>                                
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                     </c:when>
                     <c:otherwise>
                        <tr>
                            <td>
                                <div class="titulo1">DATOS DEL DIA</div>
                                <table border="0" width="100%" cellpadding="0" cellspacing="0">
                                    <tr>
                                        <td width="380px" valign="top">
                                            <c:choose>
                                                <c:when test="${numKpisConsultados>0}">
                                                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                                                        <c:forEach var="aux" items="${auxKpis}">
                                                            <c:set var="claseVal" value=""/>
                                                            <c:choose>
                                                                <c:when test="${aux.indValidacion=='N'}">
                                                                    <c:set var="claseVal" value=""/>
                                                                </c:when>
                                                                <c:when test="${aux.valor<aux.valorMin}">
                                                                    <c:set var="claseVal" value="val_inferior"/>
                                                                </c:when>
                                                                <c:when test="${aux.valor>aux.valorMax}">
                                                                    <c:set var="claseVal" value="val_superior"/>
                                                                </c:when>
                                                            </c:choose>
                                                        <tr>
                                                            <th width="170px" align="left"><c:out value="${aux.desKpi}"/></th>
                                                            <th width="50px" align="center"><c:out value="${aux.und}"/></th>
                                                            <td width="80px" align="right" class="<c:out value="${claseVal}"/>">
                                                                <fmt:formatNumber type="number" value="${aux.valor}" pattern="${aux.formato}" />
                                                            </td>
                                                            
                                                            <td width="40px" align="center">
                                                                <c:choose>
                                                                    <c:when test="${empty endosoActual}">
                                                                        <input type="hidden" id="des_kpi_<c:out value="${aux.idKpi}"/>" 
                                                                               name="des_kpi_<c:out value="${aux.idKpi}"/>" value="<c:out value="${aux.desKpi}"/>"/>
                                                                        <input type="hidden" id="kpi_<c:out value="${aux.idKpi}"/>" 
                                                                               name="kpi_<c:out value="${aux.idKpi}"/>" value="<c:out value="${aux.valor}"/>"/>
                                                                               
                                                                        <input type="checkbox" id="ck_<c:out value="${aux.idKpi}"/>" 
                                                                               name="ck_<c:out value="${aux.idKpi}"/>" title="Revisado"
                                                                               onclick="ocultarMsj()" />
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <img src="img/check.png" alt="endosado"/>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                                
                                                            </td>                                                
                                                        </tr>
                                                        </c:forEach>
                                                    </table>
                                                </c:when>
                                                <c:otherwise>
                                                    <div style="height:70px">AUN NO HAY DATOS DISPONIBLES</div>
                                                </c:otherwise>
                                            </c:choose>                                
                                        </td>
                                        <td valign="top">
                                            <c:choose>
                                                <c:when test="${not empty endosoActual}">
                                                    <table id="infoKpi" class="msj_endosado" width="100%" cellpadding="2">
                                                        <tr>
                                                            <td valign="top" height="20px">
                                                                <b>INDICADORES ENDOSADOS</b>
                                                            </td>                                                
                                                        </tr>
                                                        <tr>
                                                            <td><c:out value="${endosoActual.usrEndoso}"/><br/></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <c:out value="${endosoActual.fecEndoso}"/>&nbsp;&nbsp;&nbsp;
                                                                <a href="consultar_endosos.jsp?codActividadEndoso=<c:out value="${param.codActividad}"/>&fechaKpi=<c:out value="${fecha.fechaKpi}"/>">
                                                                    Ver detalles</a>
                                                            </td>
                                                        </tr>
                                                       
                                                    </table>
                                                </c:when>
                                                <c:otherwise>
                                                    <jsp:useBean id="limiteEndoso" class="com.cerrejoncoal.sid.controladores.ConsultarLimitesEndoso" scope="page"/>
                                                    <c:set target="${limiteEndoso}" property="codActividadBusqueda" value="${param.codActividad}"/>
                                                    <c:set target="${limiteEndoso}" property="conexion" value="${conexion}"/>
                                                    <c:set var="auxLimite" value="${limiteEndoso.limiteEndoso}" scope="page"/>
                                                    <c:choose>
                                                        <c:when test="${auxLimite.minRestantesHoy <= 10}">
                                                            <c:set var = "claseInfo" value="msj_alert"/>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <c:set var = "claseInfo" value="msj_info"/>
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <div id="infoKpi" class="<c:out value="${claseInfo}"/>">
                                                        <table border="0">
                                                            <tr>
                                                                <td valign="top" height="20px">
                                                                    <b>INDICADORES SIN ENDOSAR</b>
                                                                </td>                                                
                                                            </tr>
                                                            <tr>
                                                                <td width="165px" valign="top">
                                                                    Hora limite de endoso : <b><c:out value="${auxLimite.horaLimite}"/></b>&nbsp;
                                                                </td>
                                                                <td valign="top" id="msjTiempoFaltante">
                                                                    <c:choose>
                                                                        <c:when test="${auxLimite.minRestantesHoy>0}">
                                                                            (faltan <span id="minFaltantes"><c:out value="${auxLimite.minRestantesHoy}"/></span> min.)
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            (tiempo excedido)
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </td>
                                                            </tr>
                                                            <c:if test="${not empty auxLimite.horaExtLimite}">
                                                                <tr>
                                                                    <td width="165px" valign="top">
                                                                        Hora limite extendida : <b><c:out value="${auxLimite.horaExtLimite}"/></b>&nbsp;
                                                                    </td>
                                                                    <td valign="top" id="msjTiempoExtFaltante">
                                                                        <c:choose>
                                                                            <c:when test="${auxLimite.minExtRestantesHoy>0}">
                                                                                (faltan <span id="minExtFaltantes"><c:out value="${auxLimite.minExtRestantesHoy}"/></span> min.)
                                                                            </c:when>
                                                                            <c:otherwise>
                                                                                (tiempo ext. excedido)
                                                                            </c:otherwise>
                                                                        </c:choose>
                                                                    </td>
                                                                </tr>
                                                            </c:if>
                                                        </table>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                            <br/><br/>
                                            <b>OBSERVACIONES</b><br/>
                                            <span id="val_observaciones">
                                                <c:set var="r" value=""/>
                                                <c:if test="${not empty endosoActual}">
                                                    <c:set var="r" value="readonly='readonly'"/>    
                                                </c:if>
                                                
                                                <textarea id="observaciones" name="observaciones" cols="63" rows="3"
                                                          <c:out value="${r}" escapeXml="false"/>
                                                          ><c:out value="${endosoActual.comentarios}"/></textarea><br/>
                                            </span>
                                            <span class="info_small2">
                                                Estas observaciones se mostrar&aacute;n en el reporte de indicadores diarios.
                                            </span>
                                            <script type="text/javascript">
                                                var val_observaciones = new Spry.Widget.ValidationTextarea("val_observaciones", {maxChars:200,isRequired:false});
                                            </script>
                                            <br/><br/><br/>
                                            <jsp:useBean id="infoAdmin" class="com.cerrejoncoal.sid.controladores.ConsultarInfoAdmin" scope="page"/>
                                            <c:set target="${infoAdmin}" property="conexion" value="${conexion}"/>
                                            <c:set target="${infoAdmin}" property="codInfoBusqueda" value="MSJ"/>
                                            <c:set var="msj" value="${infoAdmin.infoAdmin}"/>
                                            <span class="info_small2">
                                                <c:out value="${msj.desInfo1}"/>
                                            </span>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </c:otherwise>
                </c:choose>
                <c:if test="${param.codActividad==40}">
                    <tr><td class="spacer1" align="center"></td></tr>
                    <tr>
                        <td>
                            <div class="titulo1">ULTIMO TREN DESCARGADO</div>
                            <c:choose>
                                <c:when test="${not empty auxUltTren}">
                                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun">
                                        <tr>
                                            <th width="100px" align="center">COD TREN</th>
                                            <th width="70px" align="center">VAGONES</th>
                                            <th width="100px" align="center">TONS</th>
                                            <th width="70px" align="center"></th>
                                        </tr>
                                        <tr>
                                            <td align="center">
                                                <c:out value="${auxUltTren.codTren}"/>
                                            </td>
                                            <td align="center">
                                                <fmt:formatNumber type="number" value="${auxUltTren.vagones}" pattern="#,##0" />
                                            </td>
                                            <td align="center">
                                                <fmt:formatNumber type="number" value="${auxUltTren.toneladas}" pattern="#,##0" />
                                            </td>
                                            <td align="center">
                                                <input type="hidden" id="codTren" 
                                                       name="codTren" value="<c:out value="${auxUltTren.codTren}"/>"/>
                                                <input type="hidden" id="vagones" 
                                                       name="vagones" value="<c:out value="${auxUltTren.vagones}"/>"/>
                                                <input type="hidden" id="toneladas" 
                                                       name="toneladas" value="<c:out value="${auxUltTren.toneladas}"/>"/>
                                                <input type="checkbox" id="ck_ult_tren" 
                                                       name="ck_ult_tren" title="Revisado"/>                                                
                                            </td>
                                        </tr>
                                    </table>
                                </c:when>
                                <c:otherwise>
                                    NO SE ENCONTRARON DATOS
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                    <tr><td class="spacer1" align="left"></td></tr>
                    <tr>
                        <td>
                            <b>OBSERVACIONES</b><br/>
                            <span id="val_observaciones">
                                <c:set var="r" value=""/>
                                <c:if test="${not empty endosoActual}">
                                    <c:set var="r" value="readonly='readonly'"/>    
                                </c:if>
                                <textarea id="observaciones" name="observaciones" cols="71" rows="3"
                                          <c:out value="${r}" escapeXml="false"/>
                                          ><c:out value="${endosoActual.comentarios}"/></textarea><br/>
                            </span>
                            <span class="info_small2">
                                Estas observaciones se mostrar&aacute;n en el reporte de indicadores diarios.
                            </span>
                            <script type="text/javascript">
                                var val_observaciones = new Spry.Widget.ValidationTextarea("val_observaciones", {maxChars:200,isRequired:false});
                            </script>
                            <br/><br/><br/>
                            <jsp:useBean id="infoAdmin" class="com.cerrejoncoal.sid.controladores.ConsultarInfoAdmin" scope="page"/>
                            <c:set target="${infoAdmin}" property="conexion" value="${conexion}"/>
                            <c:set target="${infoAdmin}" property="codInfoBusqueda" value="MSJ"/>
                            <c:set var="msj" value="${infoAdmin.infoAdmin}"/>
                            <span class="info_small2" style="display:block;width:380px">
                                <c:out value="${msj.desInfo1}"/>
                            </span>
                        </td>
                    </tr>
                </c:if>
                
                 <tr>
                    <td class="spacer3" align="center">
                        <div id="msjMinSeleccion" class="checkboxMinSelectionsMsg" style="width:200px">
                            Faltan indicadores por revisar
                        </div>
                        <div id="msjRequerido" class="checkboxRequiredMsg" style="width:350px">
                            Debe marcar como revisado todos los indicadores
                        </div>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <c:if test="${(empty endosoActual) && (numKpisConsultados>0)}">
                            <c:if test="${(auxLimite.minRestantesHoy>0)||((auxLimite.minExtRestantesHoy>0))}">
                                    <input type="hidden" id="codActividad" name="codActividad" value="<c:out value="${param.codActividad}"/>"/>
                                    <input type="hidden" id="codActividad" name="desActividad" value="<c:out value="${desKpis}"/>"/>
                                    <input type="submit" id="endosar" value="Endosar Indicadores" class="boton"/>
                                    <script type="text/javascript"> 
                                        validador = new Spry.Widget.ValidationCheckbox("tblKpis", {minSelections:<c:out value="${numKpisConsultados}"/>, validateOn:["submit"]});
                                    </script> 
                            </c:if>
                        </c:if>
                    </td>
                </tr>
            </table>
        </form>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>