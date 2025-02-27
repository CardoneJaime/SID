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
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>

  <body onload="iniciarConteo()">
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
            
            <c:set target="${endosos}" property="conexion" value="${conexion}"/>
            <c:set target="${endosos}" property="codActividadBusqueda" value="${param.codActividad}"/>
            <c:set var="endosoActual" value="${endosos.endosoActividad}"/>
            
            <c:if test="${not empty endosoActual}">
                <c:set target="${endosos}" property="codEndosoBusqueda" value="${endosoActual.codEndoso}"/>
                <c:set var="detallesEndosoActual" value="${endosos.detallesEndoso}"/>
            </c:if>
            
            <div class="tab_endosos" id="tab_endosos_10">
                <table border="0" cellpadding="0" cellspacing="0" width="100%" >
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
                            
                            <jsp:useBean id="kpisTrenes" class="com.cerrejoncoal.sid.controladores.ConsultarKpiTrenes" scope="page" />
                            <c:set target="${kpisTrenes}" property="conexion" value="${conexion}"/>
                            <c:set target="${kpisTrenes}" property="consultarAcumulados" value="true"/>
                            <c:set var="auxKpis" value="${kpisTrenes.kpisTrenes}" />
                            
                            <table width="100%" border="0" cellpadding="0" cellspacing="0">
                                <tr>
                                    <td valign="top" colspan="2">
                                        <c:choose>
                                            <c:when test="${kpisTrenes.numKpisConsultados > 0}">
                                                <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                                                    <tr>
                                                        <td colspan="2"><div class="titulo1">INDICADORES DE TRANSPORTE</div></td>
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
                                                            <c:when test="${(not empty endosoActual)&&((aux.valorEndosadoDia - aux.valor)!=0)}">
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
                                                            <c:when test="${(not empty endosoActual)&&((aux.valorEndosadoMes - aux.valorMes)!=0)}">
                                                                <c:set var="claseValMes" value="alerta_ind_cambio"/>
                                                                <c:set var="msgEndosoMes" value="El acumulado de endosos es: ${aux.valorEndosadoMes} ${aux.und}"/>
                                                            </c:when>
                                                        </c:choose>
                                                        <c:choose>
                                                            <c:when test="${(not empty endosoActual)&&((aux.valorEndosadoYear - aux.valorYear)!=0)}">
                                                                <c:set var="claseValYear" value="alerta_ind_cambio"/>
                                                                <c:set var="msgEndosoYear" value="El acumulado de endosos es: ${aux.valorEndosadoYear} ${aux.und}"/>
                                                            </c:when>
                                                        </c:choose>
                                                        <tr>
                                                            <th width="170px" align="left"><c:out value="${aux.desKpi}"/></th>
                                                            <th width="50px" align="center"><c:out value="${aux.und}"/></th>
                                                            <td align="right" class="<c:out value="${claseVal}"/>" title="<c:out value="${msgEndoso}"/>">
                                                                <fmt:formatNumber type="number" value="${aux.valor}" pattern="${aux.formato}" />
                                                            </td>
                                                            <td align="right" class="<c:out value="${claseValMes}"/>" title="<c:out value="${msgEndosoMes}"/>"
                                                                onclick="diaDiaPeriodo(10,<c:out value="${aux.idKpi}"/>,'<c:out value="${aux.desKpi}"/>')">
                                                                <fmt:formatNumber type="number" value="${aux.valorMes}" pattern="${aux.formato}" />
                                                            </td>
                                                            <td align="right" class="<c:out value="${claseValYear}"/>" title="<c:out value="${msgEndosoYear}"/>"
                                                                onclick="diaDiaAnio(10,<c:out value="${aux.idKpi}"/>,'<c:out value="${aux.desKpi}"/>')">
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
                                        <br/><br/>
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top">
                                        <c:set var="auxTrenes" value="${kpisTrenes.trenes}" />
                                        <div class="titulo1">TRENES DESPACHADOS</div>
                                        <c:choose>
                                            <c:when test="${kpisTrenes.numTrenesConsultados>0}">
                                                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun">
                                                    <tr>
                                                        <th width="30px" align="center">#</th>
                                                        <th width="110px" align="center">COD TREN</th>
                                                        <th width="110px" align="center">Nro. VAGONES</th>
                                                        <th width="90px" align="center">TONS</th>
                                                    </tr>
                                                    <c:set var="indSecuencia" value="S"/>
                                                    <c:forEach var="aux" items="${auxTrenes}" varStatus="i">
                                                        <c:set var="claseSec" value=""/>
                                                        <c:if test="${aux.indSecuencia=='N'}">
                                                            <c:set var="claseSec" value="val_inferior"/>
                                                            <c:set var="indSecuencia" value="N"/>
                                                        </c:if>
                                                        <tr>
                                                            <td align="center">
                                                                <c:out value="${i.index+1}"/>
                                                            </td>
                                                            <td align="center" class="<c:out value="${claseSec}"/>">
                                                                <c:out value="${aux.codTren}"/>
                                                            </td>
                                                            <td align="center">
                                                                <fmt:formatNumber type="number" value="${aux.vagones}" pattern="#,##0" />
                                                            </td>
                                                            <td align="center">
                                                                <fmt:formatNumber type="number" value="${aux.toneladas}" pattern="#,##0" />
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                </table>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="no_data">AUN NO HAY DATOS DISPONIBLES</div>
                                            </c:otherwise>
                                        </c:choose>
                                        <c:if test="${indSecuencia=='N'}">
                                             <br/>
                                             <img src="img/alert2.png" alt="Alert" align="top">
                                             Se han detectado trenes que no cumplen con la secuencia.
                                        </c:if>
                                    </td>
                                    <td valign="top" style="padding-left:20px">
                                        <div class="titulo1">OBSERVACIONES</div>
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
                                <tr><td class="spacer1" align="left" colspan="2"></td></tr>
                            </table>
                        </td>
                    </tr>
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
                                                    <a href="exec_job.jsp?codActividad=4&nombreJob=<c:out value="${aux.idJob}"/>">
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
                    <tr><td class="spacer2" align="center"></td></tr>
                    <tr>
                        <td align="center">
                            <table border="0" align="center">
                                <tr>
                                    <c:choose>
                                        <c:when test="${(empty endosoActual) && (kpisTrenes.numKpisConsultados>0)}">
                                          <td width="150px" align="center">  
                                            <input type="button" id="editar" value="Editar Indicadores" class="boton" 
                                                   style="width:120px"  onclick="iniciarEdicion(<c:out value="${param.codActividad}"/>);"/>
                                          </td>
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
            <div id="diadia_tab_endosos_10" style="display:none"></div>
            <c:set  target="${conexion}" property="cerrarConexion" value="true" />
            
        </c:when>
        <c:otherwise>
            <table id="infoKpi" class="msj_alert" width="100%" cellpadding="2">    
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