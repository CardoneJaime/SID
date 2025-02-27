<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Planes Plantas</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="page"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarPlanes" class="com.cerrejoncoal.sid.controladores.planesPlantas.ConsultarPlanesPlantas"/>
    <c:set target="${consultarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarPlanes}" property="fechaBusqueda" value="${param.fechaPlan}"/>
    <c:set var="planes" value="${consultarPlanes.planPlantas}"/>
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>PLANES DE PLANTAS PARA EL DIA: </b><c:out value="${param.fechaPlan}"/>
            </td>                                                
        </tr>
    </table>
    
    <table border="0" cellpadding="0" cellspacing="0" align="center">
    <tr><td class="spacer1_5" colspan="2"></td></tr>
    <tr>
        <td width="370px" valign="top" height="200px">
            <div class="titulo1">PLANTAS DE TRITURACION</div>
            <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                <tr>
                    <th width="170px" align="left">
                        Triturado Planta Principal 
                    </th>
                    <td width="80px" align="right">
                        <fmt:formatNumber type="number" value="${planes.plantaPrincipal}" pattern="#,##0" />
                    </td>
                </tr>
                <tr>
                    <th width="170px" align="left">
                        Triturado Planta Secundaria
                    </th>
                    <td width="80px" align="right">
                        <fmt:formatNumber type="number" value="${planes.plantaSecundaria}" pattern="#,##0" />
                    </td>
                </tr>
                <tr>
                    <th width="170px" align="left" colspan="2">
                        Notas
                    </th>
                </tr>
                <tr>
                    <td align="justify" colspan="2">
                        <span class="info_small2"><c:out value="${planes.notasPlantasTrituracion}"/>&nbsp;</span>
                    </td>
                </tr>
            </table>
            <table border="0" align="left">
                <td width="25px" align="left">
                    <a href="#" onclick="iniciarEdicion(1,'<c:out value="${param.fechaPlan}"/>')">
                        <img src="img/editar.png" alt="Editar planes de trituraci&oacute;n"/>
                    </a>
                </td>
                <td width="25px" align="left">
                    <a href="#" onclick="confimarEliminar(1,'Plantas de Trituración','<c:out value="${param.fechaPlan}"/>')">
                        <img src="img/eliminar.png" alt="Eliminar planes de trituraci&oacute;n"/>
                    </a>
                </td>
            </table>
        </td>
        <td valign="top" width="270px">
            <div class="titulo1">PLANTA DE LAVADO</div>
            <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                <tr>
                    <th width="170px" align="left">
                        Material Alimentado
                    </th>
                    <td width="80px" align="right">
                        <fmt:formatNumber type="number" value="${planes.carbonAlimentado}" pattern="#,##0" />
                    </td>
                </tr>
                <tr>
                    <th width="170px" align="left">
                        Carb&oacute;n Recuperado
                    </th>
                    <td width="80px" align="right">
                        <fmt:formatNumber type="number" value="${planes.carbonRecuperado}" pattern="#,##0" />
                    </td>
                </tr>
                <tr>
                    <th width="170px" align="left">
                        Porcentaje de Recuperaci&oacute;n
                    </th>
                    <td width="80px" align="right">
                        <fmt:formatNumber type="number" value="${planes.porcRecuperacion}" pattern="0.00" />
                    </td>
                </tr>
                <tr>
                    <th width="170px" align="left" colspan="2">
                        Notas
                    </th>
                </tr>
                <tr>
                    <td align="justify" colspan="2">
                        <span class="info_small2"><c:out value="${planes.notasPlantaLavado}"/>&nbsp;</span>
                    </td>
                </tr>
            </table>
            <table border="0" align="left">
                <td width="25px" align="left">
                    <a href="#" onclick="iniciarEdicion(2,'<c:out value="${param.fechaPlan}"/>')">
                        <img src="img/editar.png" alt="Editar planes de lavado"/>
                    </a>
                </td>
                <td width="25px" align="left">
                    <a href="#" onclick="confimarEliminar(2,'Planta de Lavado','<c:out value="${param.fechaPlan}"/>')">
                        <img src="img/eliminar.png" alt="Eliminar planes de lavado"/>
                    </a>
                </td>
            </table>
            
        </td>
    </tr>
    <tr>
        <td valign="top">
            <div class="titulo1">INVENTARIO EN SILOS</div>
            <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                <tr>
                    <th width="170px" align="left">
                        Inventario en Silos
                    </th>
                    <td width="80px" align="right">
                        <fmt:formatNumber type="number" value="${planes.invSilos}" pattern="#,##0" />
                    </td>
                </tr>
            </table>
            <table border="0" align="left">
                <td width="25px" align="left">
                    <a href="#" onclick="iniciarEdicion(3,'<c:out value="${param.fechaPlan}"/>')">
                        <img src="img/editar.png" alt="Editar inventario"/>
                    </a>
                </td>
                <td width="25px" align="left">
                    <a href="#" onclick="confimarEliminar(3,'Inventario en Silos','<c:out value="${param.fechaPlan}"/>')">
                        <img src="img/eliminar.png" alt="Eliminar inventario"/>
                    </a>
                </td>
            </table>
        </td>
        <td valign="top">
            <div class="titulo1">TRENES</div>
            <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                <tr>
                    <th width="170px" align="left">
                        Trenes
                    </th>
                    <td width="80px" align="right">
                        <c:out value="${planes.trenes}"/>
                    </td>
                </tr>
                <tr>
                    <th width="170px" align="left">
                        Capacidad de Plantas
                    </th>
                    <td width="80px" align="right">
                        <c:out value="${planes.capacidadPlantas}" />
                    </td>
                </tr>
                <tr>
                    <th width="170px" align="left">
                        Capacidad de Producci&oacute;n
                    </th>
                    <td width="80px" align="right">
                        <c:out value="${planes.capacidadProduccion}"/>
                    </td>
                </tr>
                <tr>
                    <th width="170px" align="left">
                        Carb&oacute;n Transportado
                    </th>
                    <td width="80px" align="right">
                        <fmt:formatNumber type="number" value="${planes.carbonTransportado}" pattern="#,##0" />
                    </td>
                </tr>
                <tr>
                    <th width="170px" align="left">
                        Rata de Cargue Tren
                    </th>
                    <td width="80px" align="right">
                        <fmt:formatNumber type="number" value="${planes.rataCargueTren}" pattern="#,##0.00" />
                    </td>
                </tr>
            </table>
            <table border="0" align="left">
                <td width="25px" align="left">
                    <a href="#" onclick="iniciarEdicion(4,'<c:out value="${param.fechaPlan}"/>')">
                        <img src="img/editar.png" alt="Editar inventario"/>
                    </a>
                </td>
                <td width="25px" align="left">
                    <a href="#" onclick="confimarEliminar(4,'Transporte','<c:out value="${param.fechaPlan}"/>')">
                        <img src="img/eliminar.png" alt="Eliminar planes de transporte"/>
                    </a>
                </td>
            </table>
        </td>
    </tr>
    </table>
    <form id="frmEliminar" action="set_eliminar_planes_plantas.jsp" method="post">
        <input type="hidden" id="tipo" name="tipo" value="0"/>
        <input type="hidden" id="fechaPlan" name="fechaPlan" value="<c:out value="${param.fechaPlan}"/>"/>
    </form>
    <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1" colspan="3"></td></tr>
        <tr>
            <td width="160px" align="center" valign="middle">
                <input type="button" value="Editar Todos" class="boton" style="width:130px"
                       onclick="iniciarEdicion(0,'<c:out value="${param.fechaPlan}"/>')" />
            </td>
            <td width="160px" align="center" valign="middle">
                <input type="button" value="Generar Reporte" class="boton" style="width:130px"
                       onclick="verificarInfoReporte('<c:out value="${param.fechaPlan}"/>')" />
            </td>
            <td width="160px" align="center" valign="middle">
                <input type="button" value="Actualizar" class="boton" style="width:130px"
                       onclick="consultarPlanes()" />
            </td>
            <td width="160px" align="center" valign="middle">
                <input type="button" value="Ver Log" class="boton" style="width:130px"
                       onclick="consultarLogPlanes()" />
            </td>
        </tr>
    </table>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>