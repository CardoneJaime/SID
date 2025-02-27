<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Planes Ajustados MDC</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/>
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="140" />
    
    <c:choose>
        <c:when test="${sesion.usuarioActividad == false}">
            <c:set  target="${conexion}" property="cerrarConexion" value="true" />
            <table id="infoKpi" class="msj_alert" width="100%" cellpadding="2">    
                <tr>
                    <td valign="middle" height="20px">
                        <b>NO SE ENCUENTRA AUTORIZADO PARA CONSULTAR PLANES MDC</b><br/>
                    </td>                                                
                </tr>
                <tr>
                    <td>CONTACTE AL ADMINISTRADOR.</td>
                </tr>
            </table>
        </c:when>
        <c:otherwise>
            <c:set target="${sesion}" property="codActividadBusqueda" value="141" />
            <c:set var="editar" value="${sesion.usuarioActividad}"/>
            <jsp:useBean id="consultarPlanes" class="com.cerrejoncoal.sid.controladores.planesMDC.ConsultarPlanesMDC"/>
            <c:set target="${consultarPlanes}" property="conexion" value="${conexion}"/>
            <c:set target="${consultarPlanes}" property="fechaBusqueda" value="${param.fechaPlan}"/>
            <c:set target="${consultarPlanes}" property="tipoPlanBusqueda" value="${param.tipoPlan}"/>
            <c:set var="planes" value="${consultarPlanes.planesAjustados}"/>
            <c:set  target="${conexion}" property="cerrarConexion" value="true" />
            <div class="sutil" style="text-align:right">
                <c:choose>
                    <c:when test="${param.tipoPlan == 'X'}">
                        Planes ajustados para el d&iacute;a <c:out value="${param.fechaPlan}"/>
                    </c:when>
                    <c:otherwise>
                        Planes ajustados para la semana que inicia el <c:out value="${param.fechaPlan}"/>
                    </c:otherwise>
                </c:choose>
            </div>
            <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi" width="99.5%">
                <tr>
                    <td width="33%">&nbsp;</td>
                    <td width="5%">&nbsp;</td>
                    <th align="center" width="20%">Valor Plan</th>
                    <th align="center">Ult. Edici&oacute;n</th>
                    <c:if test="${editar}">
                        <th align="center" width="30">...</th>
                        <th align="center" width="30">...</th>
                    </c:if>
                </tr>
                <c:forEach var="plan" items="${planes}">
                    <tr>
                        <th width="33%">
                            <c:out value="${plan['des_kpi']}"/> 
                        </th>
                        <th width="5%" align="center">
                            <c:out value="${plan['und']}"/> 
                        </th>
                        <td align="center">
                            <fmt:formatNumber type="number" value="${plan['vlr_plan']}" pattern="${plan['formato']}" />
                        </td>
                        <td align="center"><c:out value="${plan['fec_ult_edicion']}"/> </td>
                        <c:if test="${editar}">
                            <td align="center">
                                <a href="#" onclick="iniciarEdicion('<c:out value="${plan['id_kpi']}"/>','<c:out value="${param.fechaPlan}"/>','<c:out value="${param.tipoPlan}"/>')">
                                    <img src="img/editar.png" alt="Editar <c:out value="${plan['des_kpi']}"/>"/>
                                </a>
                            </td>
                            <td align="center">
                                <a href="#" onclick="confimarEliminar('<c:out value="${plan['id_kpi']}"/>','<c:out value="${plan['des_kpi']}"/>','<c:out value="${param.fechaPlan}"/>','<c:out value="${param.tipoPlan}"/>')">
                                    <img src="img/eliminar.png" alt="Eliminar <c:out value="${plan['des_kpi']}"/>"/>
                                </a>
                            </td>
                        </c:if>
                    </tr>
                </c:forEach>
            </table>
                
            <form id="frmEliminar" action="set_eliminar_planes_diarios_mdc.jsp" method="post">
                <input type="hidden" id="tipo" name="tipo" value="0"/>
                <input type="hidden" id="fechaPlan" name="fechaPlan" value="<c:out value="${param.fechaPlan}"/>"/>
                <input type="hidden" id="tipoPlan" name="tipoPlan" value="<c:out value="${param.tipoPlan}"/>"/>
            </form>
            <table border="0" cellpadding="0" cellspacing="0" align="center">
                <tr><td class="spacer1" colspan="3"></td></tr>
                <tr>
                    <c:if test="${editar}">
                        <td width="160px" align="center" valign="middle">
                            <input type="button" value="Editar Todos" class="boton" style="width:130px"
                                   onclick="iniciarEdicion(0,'<c:out value="${param.fechaPlan}"/>','<c:out value="${param.tipoPlan}"/>')" />
                        </td>
                        <td width="160px" align="center" valign="middle">
                            <input type="button" value="Eliminar Todos" class="boton" style="width:130px"
                                   onclick="confimarEliminar('','Todos los planes','<c:out value="${param.fechaPlan}"/>','<c:out value="${param.tipoPlan}"/>')" />
                        </td>
                    </c:if>
                    <td width="160px" align="center" valign="middle">
                        <input type="button" value="Ver Log" class="boton" style="width:130px"
                               onclick="consultarLogPlanes('<c:out value="${param.tipoPlan}"/>')" />
                    </td>
                </tr>
            </table>
        </c:otherwise>
    </c:choose>
  </body>
</html>