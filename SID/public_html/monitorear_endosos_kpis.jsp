<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Monitoreo de Endosos</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    
    <script src="js/endosos.js" type="text/javascript"></script>
    <script type="text/javascript">

    </script>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
           
  </head>

  <body onload="iniciarConteo(<c:out value="${param.codActividad}"/>)">
    <c:choose>
    <c:when test="${not empty param.codActividad}">
        <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
        <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
        <c:set target="${conexion}" property="nombreDb" value="DBSID" />
        <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
        
        <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
        <c:set target="${sesion}" property="conexion" value="${conexion}" />
        <c:set target="${sesion}" property="request" value="<%=request%>" />
        <c:set target="${sesion}" property="codActividadBusqueda" value="1" />
        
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
        
        <c:choose>
            <c:when test="${param.codActividad==20}">
                <jsp:useBean id="kpisProd" class="com.cerrejoncoal.sid.controladores.ConsultarKpiProduccion" scope="page" />
                <c:set target="${kpisProd}" property="conexion" value="${conexion}"/>
                <c:set target="${kpisProd}" property="consultarAcumulados" value="true"/>
                <c:set target="${kpisProd}" property="periodoDiaDia" value="${param.periodo}"/>
                <c:set var="auxKpis" value="${kpisProd.kpisProduccion}" />
                <c:set var="numKpisConsultados" value="${kpisProd.numKpisConsultados}" />
                <c:set var="desKpis" value="Producción" />
                
            </c:when>
            
            <c:when test="${param.codActividad==30}">
                <jsp:useBean id="kpisPlantas" class="com.cerrejoncoal.sid.controladores.ConsultarKpiPlantas" scope="page" />
                <c:set target="${kpisPlantas}" property="conexion" value="${conexion}"/>
                <c:set target="${kpisPlantas}" property="consultarAcumulados" value="true"/>
                <c:set var="auxKpis" value="${kpisPlantas.kpisPlantas}" />
                <c:set var="numKpisConsultados" value="${kpisPlantas.numKpisConsultados}" />
                <c:set var="desKpis" value="Plantas" />
            </c:when>
            
             <c:when test="${param.codActividad==40}">
                <jsp:useBean id="kpisPbv" class="com.cerrejoncoal.sid.controladores.ConsultarKpiPbv" scope="page" />
                <c:set target="${kpisPbv}" property="conexion" value="${conexion}"/>
                <c:set var="auxKpis" value="${kpisPbv.kpisPbv}" />
                <c:set var="numKpisConsultados" value="${kpisPbv.numKpisConsultados}" />
                <c:set var="desKpis" value="Puerto Bolivar" />
                <c:set var="auxUltTren" value="${kpisPbv.ultimoTrenDescargado}"/>
                <c:set var="auxTransito" value="${kpisPbv.trenTransito}"/>
            </c:when>
            
             <c:when test="${param.codActividad==180}">
                <jsp:useBean id="kpisOee" class="com.cerrejoncoal.sid.controladores.ConsultarKpiOee" scope="page" />
                <c:set target="${kpisOee}" property="conexion" value="${conexion}"/>
                <c:set var="auxKpis" value="${kpisOee.kpisOee}" />
                <c:set var="numKpisConsultados" value="${kpisOee.numKpisConsultados}" />
                <c:set var="desKpis" value="Indicadores OEE" />
            </c:when>
            
            <c:otherwise>
                <c:set target="${conexion}" property="cerrarConexion" value="true" />
                <c:redirect url="msj.jsp">
                    <c:param name="caso" value="NO_ACTIVIDAD"/>
                </c:redirect>
            </c:otherwise>
        </c:choose>
        
        <c:set target="${endosos}" property="conexion" value="${conexion}"/>
        <c:set target="${endosos}" property="codActividadBusqueda" value="${param.codActividad}"/>
        <c:set var="endosoActual" value="${endosos.endosoActividad}"/>
        
        <div class="tab_endosos" id="tab_endosos_<c:out value='${param.codActividad}'/>">
            <c:choose>
                <c:when test="${not empty endosoActual}">
                    <table id="infoKpi<c:out value="${param.codActividad}"/>" class="msj_endosado" 
                           width="100%" cellpadding="2">
                        <tr>
                            <td valign="middle">
                                <b>INDICADORES ENDOSADOS</b><br/>
                            </td>                                                
                        </tr>
                        <tr>
                            <td><c:out value="${endosoActual.usrEndoso}"/><br/></td>
                        </tr>
                        <tr>
                            <td>
                                <c:out value="${endosoActual.fecEndoso}"/>&nbsp;&nbsp;&nbsp;
                                <a href="consultar_endosos_admin.jsp?codActividadEndoso=<c:out value="${param.codActividad}"/>&fechaKpi=<c:out value="${param.fechaKpi}"/>">
                                    Ver detalles</a>
                            </td>
                        </tr>
                       
                    </table>
                </c:when>
                <c:otherwise>
                    <jsp:useBean id="limiteEndoso" class="com.cerrejoncoal.sid.controladores.ConsultarLimitesEndoso" scope="page"/>
                    <c:set target="${limiteEndoso}" property="codActividadBusqueda" value="${param.codActividad}"/>
                    <%----%>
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
                    <div id="infoKpi<c:out value="${param.codActividad}"/>" class="<c:out value="${claseInfo}"/>">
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
                                <td valign="top" id="msjTiempoFaltante<c:out value="${param.codActividad}"/>">
                                    <c:choose>
                                        <c:when test="${auxLimite.minRestantesHoy>0}">
                                            (faltan <span id="minFaltantes<c:out value="${param.codActividad}"/>">
                                                        <c:out value="${auxLimite.minRestantesHoy}"/>
                                                    </span> min.)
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
                                    <td valign="top" id="msjTiempoExtFaltante<c:out value="${param.codActividad}"/>">
                                        <c:choose>
                                            <c:when test="${auxLimite.minExtRestantesHoy>0}">
                                                (faltan <span id="minExtFaltantes<c:out value="${param.codActividad}"/>">
                                                            <c:out value="${auxLimite.minExtRestantesHoy}"/>
                                                        </span> min.)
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
            <table border="0" cellpadding="0" cellspacing="0" width="100%" >
                <tr>
                    <td>
                        <table width="100%" border="0" cellpadding="0" cellspacing="0">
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
                                                            <c:set var="msgEndosoMes" value="El acumulado de endosos es: ${aux.valorEndosadoMes} ${aux.und}"/>
                                                        </c:when>
                                                    </c:choose>
                                                    <c:choose>
                                                        <c:when test="${(not empty endosoActual)&&(((aux.valorEndosadoYear - aux.valorYear)>0.1)||((aux.valorEndosadoYear - aux.valorYear)<-0.1))}">
                                                            <c:set var="claseValYear" value="alerta_ind_cambio"/>
                                                            <c:set var="msgEndosoYear" value="El acumulado de endosos es: ${aux.valorEndosadoYear} ${aux.und}"/>
                                                        </c:when>
                                                    </c:choose>
                                                    <tr>
                                                        <th width="180px" align="left"><c:out value="${aux.desKpi}"/></th>
                                                        <c:if test="${param.codActividad == 180}">
                                                            <th width="100px" align="center"><c:out value="${aux.valorInfoAdicional}"/></th>
                                                        </c:if>
                                                        <th width="50px" align="center"><c:out value="${aux.und}"/></th>
                                                        <td align="right" class="<c:out value="${claseVal}"/>" title="<c:out value="${msgEndoso}"/>">
                                                            <fmt:formatNumber type="number" value="${aux.valor}" pattern="${aux.formato}" />
                                                        </td>
                                                        <td align="right" class="<c:out value="${claseValMes}"/>" title="<c:out value="${msgEndosoMes}"/>"
                                                            onclick="diaDiaPeriodo(<c:out value="${param.codActividad}"/>,<c:out value="${aux.idKpi}"/>,'<c:out value="${aux.desKpi}"/>')">
                                                            <fmt:formatNumber type="number" value="${aux.valorMes}" pattern="${aux.formato}" />
                                                        </td>
                                                        <td align="right" class="<c:out value="${claseValYear}"/>" title="<c:out value="${msgEndosoYear}"/>"
                                                            onclick="diaDiaAnio(<c:out value="${param.codActividad}"/>,<c:out value="${aux.idKpi}"/>,'<c:out value="${aux.desKpi}"/>')">
                                                            <fmt:formatNumber type="number" value="${aux.valorYear}" pattern="${aux.formato}" />
                                                        </td>
                                                        <td width="40px" align="center">
                                                            <c:choose>
                                                                <c:when test="${empty endosoActual}">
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
                                            <div style="height:70px" class="no_data">AUN NO HAY DATOS DISPONIBLES</div>
                                        </c:otherwise>
                                    </c:choose>                                
                                </td>
                            </tr>
                            <tr>
                                <td valign="top">
                                    <br/>
                                    <b>OBSERVACIONES</b><br/>
                                    <span id="val_observaciones">
                                        <textarea id="observaciones" name="observaciones" cols="60" rows="3"
                                                  readonly="readonly"
                                                  ><c:out value="${endosoActual.comentarios}"/></textarea><br/>
                                    </span>
                                    <span class="info_small2">
                                        Estas observaciones se mostrar&aacute;n en el reporte de indicadores diarios.
                                    </span>
                                    <script type="text/javascript">
                                        var val_observaciones = new Spry.Widget.ValidationTextarea("val_observaciones", {maxChars:200,isRequired:false});
                                    </script>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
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
                                            <th width="110px" align="center">NO. DE VAGONES</th>
                                            <th width="100px" align="center">TONS</th>
                                            <th align="center">TRANSITO</th>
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
                                                <fmt:formatNumber type="number" value="${auxTransito}" pattern="#,##0" />
                                            </td>
                                        </tr>
                                    </table>
                                </c:when>
                                <c:otherwise>
                                    <span class="no_data">NO SE ENCONTRARON DATOS</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:if>
                <tr><td class="spacer1" align="left"></td></tr>
                <tr>
                    <td>
                        <jsp:useBean id="jobs" class="com.cerrejoncoal.sid.controladores.ConsultarJobsActividad" scope="page" />
                        <c:set target="${jobs}" property="conexion" value="${conexion}"/>
                        <c:set target="${jobs}" property="codActividadBusqueda" value="${param.codActividad}"/>
                        <c:set var="auxJobs" value="${jobs.jobsActividad}" />
                        
                        <div class="titulo1">PROCEDIMIENTOS ASOCIADOS</div>
                        <c:choose>
                            <c:when test="${jobs.numJobsConsultados > 0}">
                                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun" width="100%">
                                    <tr>
                                        <th align="left">JOB</th>
                                        <th align="center">ULT. EJEC</th>
                                        <th align="center">SIG. EJEC</th>
                                        <th align="center">FALLOS</th>
                                        <th align="center">ESTADO</th>
                                        <th width="50px" align="center">RUN</th>
                                    </tr>
                                    
                                    <c:forEach var="aux" items="${auxJobs}">
                                        <tr>
                                            <td><c:out value="${aux.idJob}"/></td>
                                            <td align="center"><c:out value="${aux.ultEjecucion}"/></td>
                                            <td align="center"><c:out value="${aux.sigEjecucion}"/></td>
                                            <td align="center"><c:out value="${aux.fallos}"/></td>
                                            <td align="center"><c:out value="${aux.estado}"/></td>
                                            <td align="center">
                                                <a href="exec_job.jsp?nombreJob=${aux.idJob}">
                                                    <img src="img/run.png" alt="Ejecutar"/>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </table>
                            </c:when>
                            <c:otherwise>
                                <span class="no_data">NO SE ENCONTRARON PROCEDIMIENTOS</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
                <tr><td class="spacer1" align="left"></td></tr>
                <tr>
                    <td align="center">
                        <table border="0" align="center">
                            <tr>
                                <c:choose>
                                    <c:when test="${(empty endosoActual) && (numKpisConsultados>0)}">
                                      <c:if test="${param.codActividad==40}">
                                          <td width="150px" align="center">  
                                            <input type="button" id="editar" value="Editar Indicadores" class="boton" 
                                                   style="width:120px"  onclick="iniciarEdicion(40);"/>
                                          </td>
                                      </c:if>
                                      <c:if test="${param.codActividad==30}">
                                          <td width="150px" align="center">  
                                            <input type="button" id="editar" value="Editar Indicadores" class="boton" 
                                                   style="width:120px"  onclick="iniciarEdicion(30);"/>
                                          </td>
                                      </c:if>
                                      <td width="150px" align="center">
                                        <input type="button" id="extEndoso<c:out value="${param.codActividad}"/>" 
                                               value="Extender Endoso" class="boton" style="width:120px" 
                                               onclick="extEndoso(<c:out value="${param.codActividad}"/>);"/>
                                     </td>
                                    </c:when>
                                    <c:when test="${not empty endosoActual}">
                                        <td width="150px" align="center">
                                            <input type="button" id="invEndoso<c:out value="${param.codActividad}"/>" 
                                                   value="Invalidar Endoso" class="boton" style="width:120px" 
                                                   onclick="invEndoso(<c:out value="${param.codActividad}"/>);"/>
                                         </td>
                                     </c:when>
                                 </c:choose>
                                 <td width="150px" align="center">
                                    <input type="button" id="actualizar<c:out value="${param.codActividad}"/>" 
                                           value="Actualizar" class="boton" style="width:120px"
                                           onclick="cargarEndoso(<c:out value="${param.codActividad}"/>);"/>
                                 </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
        <div id="diadia_tab_endosos_<c:out value='${param.codActividad}'/>" style="display:none"></div>
        <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    </c:when>
    <c:otherwise>
        <table id="infoKpi<c:out value="${param.codActividad}"/>" class="msj_alert" width="100%" cellpadding="2">    
            <tr>
                <td valign="middle" height="20px">
                    <b>No se ha identificado el código de la actividad</b><br/>
                </td>                                                
            </tr>
            <tr>
                <td>Contacte al administrador.</td>
            </tr>
        </table>
    </c:otherwise>
    </c:choose>
  </body>
</html>