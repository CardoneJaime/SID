<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Consulta de Slate</title>
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}">
        <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
    </c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <jsp:useBean id="consultar" class="com.cerrejoncoal.sid.controladores.homogenizacionBuques.ConsultarHomogenizacionBuques"/>
    <c:set target="${consultar}" property="conexion" value="${conexion}" />
    
    <c:if test="${not empty param.slate}">
        <c:set target="${consultar}" property="condiciones" value=" AND (DESPATCHORDER.NAME LIKE UPPER('${param.slate}%') OR VESSEL.NAME LIKE UPPER('%${param.slate}%'))" />
    </c:if>
    <c:if test="${not empty param.fecPlanLlegada}">
        <c:set target="${consultar}" property="condiciones" value="${consultar.condiciones} AND CAST(FEC_PLAN.FEC_PLAN_LLEGADA AS DATE) >= CAST('${param.fecPlanLlegada}' AS DATE) " />
    </c:if>
    <c:if test="${not empty param.fecPlanLlegadaH}">
        <c:set target="${consultar}" property="condiciones" value="${consultar.condiciones} AND CAST(FEC_PLAN.FEC_PLAN_LLEGADA AS DATE) <= CAST('${param.fecPlanLlegadaH}' AS DATE) " />
    </c:if>
    <c:set var="slates" value="${consultar.slatesHomegenizacionMtk}"/>
                
    <form id="frm_add_buques" action="set_nuevo_homogenizacion_buques.jsp" method="post">
        <b>Buques encontrados (<c:out value="${consultar.numConsultados}"/>)</b>
        <div class="contenido_scroll" style="max-height:200px;margin-top:5px">
            <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun_small" width="97.5%">
                <tr>
                    <th align="center">BUQUE</th>
                    <th align="center" width="60px">SLATE</th>
                    <th align="center">PLAN LLEGADA</th>
                    <th align="center">CLIENTE</th>
                    <th align="center" width="60px">PRODUCTO</th>
                    <th align="center" width="60px">SENSIBLE</th>
                    <th align="center" width="60px">L. RECHAZO</th>
                </tr>
                <c:forEach var="aux" items="${slates}" varStatus="i">
                    <tr id="fila_<c:out value="${i.index}"/>">
                        <td align="center">
                            <c:out value="${aux.buque}"/>
                            <input type="hidden" id="buque_<c:out value="${i.index}"/>"
                                   name="buque_<c:out value="${i.index}"/>"
                                   value="<c:out value="${aux.buque}"/>"/>
                        </td>
                        <td align="center">
                            <c:out value="${aux.slate}"/>
                            <input type="hidden" id="slate_<c:out value="${i.index}"/>"
                                   name="slate_<c:out value="${i.index}"/>"
                                   value="<c:out value="${aux.slate}"/>"/>
                        </td>
                        <td align="center">
                            <c:out value="${aux.fecPlanLlegada}"/>
                            <input type="hidden" id="fec_plan_llegada_<c:out value="${i.index}"/>"
                                   name="fec_plan_llegada_<c:out value="${i.index}"/>"
                                   value="<c:out value="${aux.fecPlanLlegada}"/>"/>
                        </td>
                        <td align="center">
                            <c:out value="${aux.cliente}"/>
                            <input type="hidden" id="cliente_<c:out value="${i.index}"/>"
                                   name="cliente_<c:out value="${i.index}"/>"
                                   value="<c:out value="${aux.cliente}"/>"/>
                        </td>
                        <td align="center">
                            <c:out value="${aux.producto}"/>
                            <input type="hidden" id="producto_<c:out value="${i.index}"/>"
                                   name="producto_<c:out value="${i.index}"/>"
                                   value="<c:out value="${aux.producto}"/>"/>
                        </td>
                        <td align="center">
                            <c:choose>
                                <c:when test="${empty aux.indSensible}">
                                    <input type="checkbox" id="ind_sensible_<c:out value="${i.index}"/>"
                                           name="ind_sensible_<c:out value="${i.index}"/>" value="S"/>
                                </c:when>
                                <c:otherwise>
                                    <span><c:out value="${aux.indSensible}"/></span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td align="center">
                            <c:choose>
                                <c:when test="${empty aux.indLimiteRechazo}">
                                    <input type="checkbox" id="ind_limite_rechazo_<c:out value="${i.index}"/>"
                                           name="ind_limite_rechazo_<c:out value="${i.index}"/>" value="S"/>
                                </c:when>
                                <c:otherwise>
                                    <span><c:out value="${aux.indLimiteRechazo}"/></span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </div>
        <div style="text-align:center;padding:10px;">
            <input type="button" id="buscarSlate" value="Registrar Buques" class="boton2" style="width:120px" onclick="validar()"/>
        </div>
    </form>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>