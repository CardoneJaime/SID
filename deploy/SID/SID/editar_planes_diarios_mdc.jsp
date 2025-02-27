<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Planes MDC</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="141" />
    
    <c:choose>
        <c:when test="${sesion.usuarioActividad == false}">
            <c:set  target="${conexion}" property="cerrarConexion" value="true" />
            <table id="infoKpi" class="msj_alert" width="100%" cellpadding="2">    
                <tr>
                    <td valign="middle" height="20px">
                        <b>NO SE ENCUENTRA AUTORIZADO PARA EDITAR PLANES MDC</b><br/>
                    </td>                                                
                </tr>
                <tr>
                    <td>CONTACTE AL ADMINISTRADOR.</td>
                </tr>
            </table>
        </c:when>
        <c:otherwise>
            <jsp:useBean id="consultarPlanes" class="com.cerrejoncoal.sid.controladores.planesMDC.ConsultarPlanesMDC"/>
            <c:set target="${consultarPlanes}" property="conexion" value="${conexion}"/>
            <c:set target="${consultarPlanes}" property="fechaBusqueda" value="${param.fechaPlan}"/>
            <c:set target="${consultarPlanes}" property="tipoPlanBusqueda" value="${param.tipoPlan}"/>
            <c:set var="planes" value="${consultarPlanes.planesAjustados}"/>
            <table border="0" class="msj_info">
                <tr>
                    <td valign="top" height="20px">
                        <b>PLANES AJUSTADOS PARA EL DIA: </b><c:out value="${param.fechaPlan}"/>
                    </td>
                </tr>
            </table>
            <c:choose>
                <c:when test="${param.tipo!=0}">
                    <c:set var="auxH" value="height = '200px'"/>
                </c:when>
                <c:otherwise>
                    <c:set var="auxH" value=""/>
                </c:otherwise>
            </c:choose>
            <form action="set_editar_planes_diarios_mdc.jsp" id="frm_editar" method="post">
                <table border="0" cellpadding="0" cellspacing="0" width="100%">
                    <tr><td class="spacer1_5" colspan="2"></td></tr>
                    <tr>
                        <td>
                            <table border="0" cellpadding="0" cellspacing="4">
                                <c:forEach var="plan" items="${planes}">
                                    <c:if test="${(plan['id_kpi'] == param.id_kpi)||(param.id_kpi == '0')}">
                                        <tr  id="val_<c:out value="${plan['id_kpi']}"/>">
                                            <th width="330px" align="right">
                                                <c:out value="${plan['des_kpi']}"/>
                                            </th>
                                            <td width="80px" align="left">
                                                <input type="text" id="vlr_plan_${plan['id_kpi']}" name="vlr_plan_${plan['id_kpi']}" 
                                                       value="${plan['vlr_plan']}" class="tabla_kpi_text_r"/>
                                                <input type="hidden" id="id_kpi_<c:out value="${plan['id_kpi']}"/>"
                                                           name="id_kpi_<c:out value="${plan['id_kpi']}"/>" 
                                                           value="<c:out value="${plan['id_kpi']}"/>"/>
                                                <c:if test="${not empty plan['material']}">
                                                    <input type="hidden" id="material_<c:out value="${plan['id_kpi']}"/>"
                                                           name="material_<c:out value="${plan['id_kpi']}"/>" 
                                                           value="<c:out value="${plan['id_kpi']}"/>"/>
                                                </c:if>
                                            </td>
                                            <td width="200px" align="left">
                                                <span class="textfieldRequiredMsg">Falta <c:out value="${plan['des_kpi']}"/></span>
                                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="spacer1" colspan="2">
                                                <script type="text/javascript">
                                                    new Spry.Widget.ValidationTextField("val_<c:out value="${plan['id_kpi']}"/>", "real");
                                                </script>
                                            </td>
                                        </tr>
                                    </c:if>
                                </c:forEach>
                            </table>
                        </td>
                    </tr>
                    <tr><td class="spacer1_5"></td></tr>
                    <tr>
                        <td>
                            <table border="0" align="center">
                                <tr>
                                    <td align="center" width="150px">
                                        <input type="hidden" id="fechaPlan" name="fechaPlan" value="<c:out value = "${param.fechaPlan}"/>" />
                                        <input type="hidden" id="tipoPlan" name="tipoPlan" value="<c:out value = "${param.tipoPlan}"/>" />
                                        <input type="submit" value="Guardar Planes" style="width:120px" class="boton"/>
                                    </td>
                                    <td align="center" width="150px">
                                        <input type="button" value="Cancelar Edici&oacute;n" style="width:120px" class="boton"
                                               onclick="consultarPlanes('<c:out value = "${param.tipoPlan}"/>')" />
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </form>
            <c:set  target="${conexion}" property="cerrarConexion" value="true" />
        </c:otherwise>
    </c:choose>
  </body>
</html>