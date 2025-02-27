<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Plantas MIMS</title>
    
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
    
    <jsp:useBean id="auxFechas" class="com.cerrejoncoal.sid.controladores.AdminParametros"/>
    <c:set target="${auxFechas}" property="fechaMM_DD_YYYY" value="${param.fechaInicio}"/>
    <c:set var="fechaInicio"  value="${auxFechas.fechaYYYYMMDD}"/>
    <c:set target="${auxFechas}" property="fechaMM_DD_YYYY" value="${param.fechaFin}"/>
    <c:set var="fechaFin"  value="${auxFechas.fechaYYYYMMDD}"/>
    
    <jsp:useBean id="consultarMims"
                 class="com.cerrejoncoal.sid.controladores.planesPlantas.ConsultarPlantasMims"/>
    <c:set target="${consultarMims}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarMims}" property="fechaInicioBusqueda" value="${fechaInicio}"/>
    <c:set target="${consultarMims}" property="fechaFinBusqueda" value="${fechaFin}"/>
    <c:set var="plantasLavado" value="${consultarMims.plantaLavadoMims}"/>
    <c:set var="plantasTrituracion" value="${consultarMims.plantasTrituracionMims}"/>
        
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <table border="0" width="100%">
                    <tr>
                        <td class="titulo1" valign="middle" height="25px">
                            PLANTA DE LAVADO
                        </td>
                    </tr>
                </table>
                <div class="contenido_scroll" style="max-height:300px">
                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun" width="97%">
                    <tr>
                        <th align="center" width="170px">Equipo</th>
                        <th align="center" width="80px">Fecha</th>
                        <th align="center" width="80px">Turno</th>
                        <th align="center" width="110px">Tons Alimentadas</th>
                        <th align="center" width="100px">Tons Lavadas</th>
                        <th align="center" width="100px">% de Recup</th>
                        <th align="center">Rata</th>
                    </tr>
                    <c:set var="auxAlimentadas" value="0"/>
                    <c:set var="auxLavadas" value="0"/>
                    
                    <c:forEach var="aux" items="${plantasLavado}">
                        <tr>
                            <td align="left" width="170px"><c:out value="${aux.equipo} - ${aux.desEquipo}"/></td>
                            <td align="center" width="80px"><c:out value="${aux.fecha}"/></td>
                            <td align="center" width="80px"><c:out value="${aux.turno}"/></td>
                            <td align="center" width="110px">
                                <fmt:formatNumber type="number" value="${aux.tonsAlimentadas}" pattern="#,##0" />
                            </td>
                            <td align="center" width="100px">
                                <fmt:formatNumber type="number" value="${aux.tonsLavadas}" pattern="#,##0" />
                            </td>
                            <td align="center" width="100px"><c:out value="${aux.porcRecuperacion}"/></td>
                            <td align="center"><c:out value="${aux.rata}"/></td>
                        </tr>
                        <c:set var="auxAlimentadas" value="${auxAlimentadas + aux.tonsAlimentadas}"/>
                        <c:set var="auxLavadas" value="${auxLavadas + aux.tonsLavadas}"/>
                    </c:forEach>
                    <tr>
                        <td align="left" width="170px"><b><c:out value="Total"/></b></td>
                        <td align="center" width="80px">&nbsp;</td>
                        <td align="center" width="80px">&nbsp;</td>
                        <td align="center" width="110px">
                            <b><fmt:formatNumber type="number" value="${auxAlimentadas}" pattern="#,##0" /></b>
                        </td>
                        <td align="center" width="100px">
                            <b><fmt:formatNumber type="number" value="${auxLavadas}" pattern="#,##0" /></b>
                        </td>
                        <td align="center" width="100px">&nbsp;</td>
                        <td align="center">&nbsp;</td>
                    </tr>
                </table>
                </div>
            </td>
        </tr>
        <tr><td class="spacer1_5" colspan="2"></td></tr>
        <tr>
            <td valign="top">
                <table border="0" width="100%">
                    <tr>
                        <td class="titulo1" valign="middle" height="25px">
                            PLANTAS DE TRITURACION
                        </td>
                    </tr>
                </table>
                <div class="contenido_scroll" style="max-height:300px">
                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun" width="97%">
                   <tr>
                        <th align="center">Equipo</th>
                        <th align="center" width="80px">Fecha</th>
                        <th align="center" width="80px">Turno</th>
                        <th align="center" width="110px">Tons Trituradas</th>
                        <th align="center" width="80px">Rata</th>
                    </tr>
                    <c:set var="auxTrituradas" value="0"/>
                    <c:forEach var="aux" items="${plantasTrituracion}">
                        <tr>
                            <td align="left" ><c:out value="${aux.equipo} - ${aux.desEquipo}"/></td>
                            <td align="center" width="80px"><c:out value="${aux.fecha}"/></td>
                            <td align="center" width="80px"><c:out value="${aux.turno}"/></td>
                            <td align="center" width="110px"><c:out value="${aux.tonsTrituradas}"/></td>
                            <td align="center" width="80px"><c:out value="${aux.rata}"/></td>
                            <c:set var="auxTrituradas" value="${auxTrituradas + aux.tonsTrituradas}"/>
                        </tr>
                    </c:forEach>
                </table>
                </div>
                <br/>
                <b>Total Triturado: <fmt:formatNumber type="number" value="${auxTrituradas}" pattern="0.00" /></b>
            </td>
        </tr>
    
    </table>
    <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1" colspan="3"></td></tr>
        <tr>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Actualizar" class="boton" style="width:130px"
                       onclick="consultarPlantasMims()" />
            </td>
        </tr>
    </table>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>