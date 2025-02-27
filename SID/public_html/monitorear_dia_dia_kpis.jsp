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

  <body>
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
            <c:when test="${param.codActividad==10}">
                <jsp:useBean id="kpisTrenes" class="com.cerrejoncoal.sid.controladores.ConsultarKpiTrenes" scope="page" />
                <c:set target="${kpisTrenes}" property="conexion" value="${conexion}"/>
                <c:set target="${kpisTrenes}" property="periodoDiaDia" value="${param.periodo}"/>
                <c:set target="${kpisTrenes}" property="yearDiaDia" value="${param.anio}"/>
                <c:set var="auxKpis" value="${kpisTrenes.diaDia}"/>
                <c:set var="numKpisConsultados" value="${kpisTrenes.numKpisConsultados}" />
                <c:set var="desKpis" value="Transporte"/>
            </c:when>
            <c:when test="${param.codActividad==20}">
                <jsp:useBean id="kpisProd" class="com.cerrejoncoal.sid.controladores.ConsultarKpiProduccion" scope="page" />
                <c:set target="${kpisProd}" property="conexion" value="${conexion}"/>
                <c:set target="${kpisProd}" property="periodoDiaDia" value="${param.periodo}"/>
                <c:set target="${kpisProd}" property="yearDiaDia" value="${param.anio}"/>
                <c:choose>
                    <c:when test="${(param.id_kpi == 12)||(param.id_kpi == 219)}">
                        <c:set var="auxKpis" value="${kpisProd.diaDiaLluvia}"/>
                    </c:when>
                    <c:when test="${(param.id_kpi == 19)||(param.id_kpi == 20)}">
                        <c:set var="auxKpis" value="${kpisProd.diaDiaEnergia}"/>
                    </c:when>
                    <c:otherwise>
                        <c:set var="auxKpis" value="${kpisProd.diaDia}"/>
                    </c:otherwise>
                </c:choose>
                
                <c:set var="numKpisConsultados" value="${kpisProd.numKpisConsultados}" />
                <c:set var="desKpis" value="Producción"/>
            </c:when>
            
            <c:when test="${param.codActividad==30}">
                <jsp:useBean id="kpisPlantas" class="com.cerrejoncoal.sid.controladores.ConsultarKpiPlantas" scope="page" />
                <c:set target="${kpisPlantas}" property="conexion" value="${conexion}"/>
                <c:set target="${kpisPlantas}" property="periodoDiaDia" value="${param.periodo}"/>
                <c:set target="${kpisPlantas}" property="yearDiaDia" value="${param.anio}"/>
                <c:set var="auxKpis" value="${kpisPlantas.diaDia}"/>
                <c:set var="numKpisConsultados" value="${kpisPlantas.numKpisConsultados}" />
                <c:set var="desKpis" value="Plantas" />
            </c:when>
            
             <c:when test="${param.codActividad==40}">
                <jsp:useBean id="kpisPbv" class="com.cerrejoncoal.sid.controladores.ConsultarKpiPbv" scope="page" />
                <c:set target="${kpisPbv}" property="conexion" value="${conexion}"/>
                <c:set target="${kpisPbv}" property="periodoDiaDia" value="${param.periodo}"/>
                <c:set target="${kpisPbv}" property="yearDiaDia" value="${param.anio}"/>
                <c:set var="auxKpis" value="${kpisPbv.diaDia}"/>
                <c:set var="numKpisConsultados" value="${kpisPbv.numKpisConsultados}" />
                <c:set var="desKpis" value="Puerto Bolivar" />
            </c:when>
            
            <c:otherwise>
                <c:set target="${conexion}" property="cerrarConexion" value="true" />
                <c:redirect url="msj.jsp">
                    <c:param name="caso" value="NO_ACTIVIDAD"/>
                </c:redirect>
            </c:otherwise>
        </c:choose>
        
        <div class="tab_endosos">
            <table border="0" cellpadding="0" cellspacing="0" width="100%" >
                <tr>
                    <td>
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td valign="top">
                                    <div class="titulo1">ANALISIS DIA A DIA - <c:out value="${param.des_kpi}"/></div>
                                    <c:choose>
                                        <c:when test="${not empty auxKpis}">
                                            <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi"
                                                   width="100%">
                                                <tr>
                                                    <c:choose>
                                                        <c:when test="${(param.id_kpi == 15)||(param.id_kpi == 180)||(param.id_kpi == 140)||(param.id_kpi == 190)}">
                                                            <th align="center">D&iacute;a</th>
                                                            <th width="16%" align="right">Actual d&iacute;a</th>
                                                            <th width="16%" align="right">Endosado d&iacute;a</th>
                                                            <th width="16%" align="right">Actual mes</th>
                                                            <th width="16%" align="right">Endosado mes</th>
                                                            <th width="16%" align="right">Diferencia d&iacute;a</th>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <th align="center">D&iacute;a</th>
                                                            <th width="16%" align="right">Actual</th>
                                                            <th width="16%" align="right">Endosado</th>
                                                            <th width="16%" align="right">Ajuste</th>
                                                            <th width="16%" align="right">Corregido</th>
                                                            <th width="16%" align="right">Diferencia Endoso</th>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </tr>
                                                <c:forEach var="aux" items="${auxKpis}" varStatus="i">
                                                    <c:set var="vlr_kpi" value="kpi_${param.id_kpi}"/>
                                                    <c:set var="vlr_endosado_kpi" value="kpi_endosado_${param.id_kpi}"/>
                                                    <c:set var="vlr_corregido_kpi" value="kpi_corregido_${param.id_kpi}"/>
                                                    <c:set var="ajuste_kpi" value="ajuste_${param.id_kpi}"/>
                                                    <c:set var="aux_dif" value="${aux[vlr_kpi] - aux[vlr_endosado_kpi]}"/>
                                                    
                                                    <c:choose>
                                                        <c:when test="${(aux_dif>=0.0001)||(aux_dif<=-0.0001)}">
                                                            <c:set var="aux_class_alerta" value="rojo"/>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <c:set var="aux_class_alerta" value=""/>
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <c:choose>
                                                        <c:when test="${(param.id_kpi == 15)||(param.id_kpi == 180)||(param.id_kpi == 140)||(param.id_kpi == 190)}">
                                                            <c:set var="vlr_kpi_mes" value="kpi_${param.id_kpi}_mes"/>
                                                            <c:set var="vlr_endosado_kpi_mes" value="kpi_endosado_${param.id_kpi}_mes"/>
                                                            <tr class="<c:out value="${aux_class_alerta}"/>">
                                                                <td align="center"><c:out value="${aux['fecha_kpi']}"/></td>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux[vlr_kpi]}" pattern="#,##0.0000" />
                                                                </td>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux[vlr_endosado_kpi]}" pattern="#,##0.0000" />
                                                                </td>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux[vlr_kpi_mes]}" pattern="#,##0.0000" />
                                                                </td>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux[vlr_endosado_kpi_mes]}" pattern="#,##0.0000" />
                                                                </td>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux[vlr_kpi] - aux[vlr_endosado_kpi]}" pattern="#,##0.0000" />
                                                                </td>
                                                            </tr>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <tr class="<c:out value="${aux_class_alerta}"/>">
                                                                <td align="center"><c:out value="${aux['fecha_kpi']}"/></td>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux[vlr_kpi]}" pattern="#,##0.0000" />
                                                                </td>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux[vlr_endosado_kpi]}" pattern="#,##0.0000" />
                                                                </td>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux[ajuste_kpi]}" pattern="#,##0.0000" />
                                                                </td>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux[vlr_corregido_kpi]}" pattern="#,##0.0000" />
                                                                </td>
                                                                <td align="right">
                                                                    <c:choose>
                                                                        <c:when test="${empty aux[vlr_corregido_kpi]}">
                                                                            <fmt:formatNumber type="number" value="${aux[vlr_kpi] - aux[vlr_endosado_kpi]}" pattern="#,##0.0000" />
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <fmt:formatNumber type="number" value="${aux[vlr_kpi] - aux[vlr_corregido_kpi]}" pattern="#,##0.0000" />
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </td>
                                                            </tr>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </c:forEach>
                                            </table>
                                        </c:when>
                                        <c:otherwise>
                                            <div style="height:70px" class="no_data">NO SE ENCONTRARON DATOS</div>
                                        </c:otherwise>
                                    </c:choose>                                
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr><td class="spacer1" align="center"></td></tr>
                <tr>
                    <td align="center">
                        <table border="0" align="center">
                            <tr>
                                 <td width="150px" align="center">
                                    <input type="button" id="actualizar<c:out value="${param.codActividad}"/>" 
                                           value="Monitorear" class="boton" style="width:120px"
                                           onclick="monitorear(<c:out value="${param.codActividad}"/>);"/>
                                 </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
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