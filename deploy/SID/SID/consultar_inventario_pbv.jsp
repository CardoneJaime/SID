<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Invetario PBV</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="page"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/>
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <%--<c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>--%>
    <c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarInv" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarInventario"/>
    <c:set target="${consultarInv}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarInv}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:set var="calidades" value="${consultarInv.calidades}"/>
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>DATOS PARA EL DIA: </b><c:out value="${param.fechaReporte}"/>
            </td>
        </tr>
    </table>
    <br/>
    <div class="area_sombreada" id="confirmGenerarInventario" style="height:0px;visibility:hidden">
        <table border="0" width="700px" cellpadding="0" cellspacing="0" style="padding:4px">
            <tr>
                <td align="center" valign="middle">
                    ESTA SEGURO DE GENERAR EL INVENTARIO ? <br/>
                    No es posible desahacer esta operaci&oacute;n.
                </td>
                <td align="right" width="20px">
                    <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" 
                         title="Cerrar nuevo / Edici&oacute;n"/ onclick="generarInventarioUp.start();"
                         style="cursor:pointer" />
                </td>
            </tr>
            <tr><td class="spacer1" colspan="2"></td></tr>
            <tr>
                <td align="center" valign="bottom">
                    <input type="button" value="Generar Inventario" class="boton2" onclick="generarInventario()"/>
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </div>
    <div class="area_sombreada" id="nuevoInventario" style="height:0px;visibility:hidden">
        <table border="0" width="700px" cellpadding="0" cellspacing="0" style="padding:4px">
            <tr>
                <td class="titulo1" align="center" valign="top" height="20px">
                    NUEVO REGISTRO DE INVENTARIO
                </td>
                <td align="right" width="20px" valign="top">
                    <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" 
                         title="Cerrar nuevo / Edici&oacute;n"/ onclick="nuevoInventarioUp.start();"
                         style="cursor:pointer" />
                </td>
            </tr>
            <tr>
                <td align="center" valign="bottom">
                    <table align="center" border="0" cellspacing="4">
                        <tr>
                            <td align="right">
                                <label><b>RANGO BTU: </b></label>
                            </td>
                            <td align="left">
                                <select id="rangoBtu" name="rangoBtu" style="width:210px" onchange="getCalidad()">
                                    <c:forEach var="aux" items="${consultarInv.rangosBtu}">
                                        <option value="<c:out value="${aux.rangoBtu}|${aux.tipo}|${aux.toneladas}"/>">
                                            <c:out value="${aux.rangoBtu}"/>
                                        </option>
                                    </c:forEach>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td align="right">
                                <label><b>CALIDAD: </b></label>
                            </td>
                            <td align="left">
                                <select id="calidad" name="calidad"  style="width:210px" onchange="getRangoBtu()">
                                    <c:forEach var="aux" items="${consultarInv.rangosBtu}">
                                        <option value="<c:out value="${aux.rangoBtu}|${aux.tipo}|${aux.toneladas}"/>">
                                            <c:out value="${aux.tipo}"/>
                                        </option>
                                    </c:forEach>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td align="right">
                                <label><b>TONS REALES: </b></label>
                            </td>
                            <td id="valTonsReal" align="left" width="250px">
                                <input type="text" id="toneladas" name="toneladas" 
                                       class="text_left" style="width:100px" onclick="valTonsReal.reset()"/>
                                <span class="textfieldRequiredMsg">Faltan toneladas reales</span>
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                    </table>
                    <table border="0" align="center">
                        <tr><td class="spacer1" colspan="2">&nbsp;</td></tr>
                        <tr>
                            <td width="200px" align="center">
                                <input type="reset" value="Cancelar" class="boton2" style="width:100px"
                                       onclick="nuevoInventarioUp.start()"/>
                            </td>
                            <td width="200px" align="center">
                                <input type="hidden" id="actToneladas" name="actToneladas" value="0"/>
                                <input type="hidden" id="fecha" name="fecha" value="<c:out value="${param.fechaReporte}"/>"/>
                                <input type="button" value="Insertar" class="boton2"  style="width:100px"
                                       onclick="guardarInventario()"/>
                            </td>
                        </tr>   
                    </table>
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </div>
    <script type="text/javascript">
        valTonsReal = new Spry.Widget.ValidationTextField("valTonsReal","real", {useCharacterMasking:false, validateOn:["submit"]});
        generarInventarioDown = new Spry.Effect.Slide('confirmGenerarInventario',{duration:500,from:'0', to:'100',toggle:false});
        generarInventarioUp = new Spry.Effect.Slide('confirmGenerarInventario',{duration:500,from:'100', to:'0',toggle:false,finish: al_terminarInv});
        nuevoInventarioDown = new Spry.Effect.Slide('nuevoInventario',{duration:500,from:'0', to:'180',toggle:false});
        nuevoInventarioUp = new Spry.Effect.Slide('nuevoInventario',{duration:500,from:'180', to:'0',toggle:false,finish: al_terminarInv});
        getCalidad();
    </script>
    <table border="0" width="100%" style="border-collapse:collapse">
        <tr>
            <td height="28">&nbsp;</td>
            <td align="right" width="60" id="imgNuevoInv">
                <img src="img/add_evento.png" alt="Nuevo inventario"/>
            </td>
            <td width="96" align="right" id="nuevoInv">
                <a href="#" class="nuevo" onclick="mostrarNuevoInv(true);">Nuevo inventario</a>
            </td>
        </tr>
    </table>
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun_small" width="100%">
                    <tr>
                        <th align="center" width="220px">RANGO BTU</th>
                        <th align="center" width="220px">CALIDAD</th>
                        <th align="center" >TONELADAS</th>                        
                    </tr>
                    <c:set var="totalInv" value="0"/>
                    <c:forEach var="aux" items="${calidades}">
                        <tr>
                            <td align="center">
                                <c:out value="${aux.rangoBtu}"/>
                            </td>
                            <td align="center">
                                <c:out value="${aux.calidad}"/>    
                            </td>
                            <td align="center">
                                <fmt:formatNumber type="number" value="${aux.toneladas}" pattern="#,##0"/>    
                            </td>
                        </tr>
                        <c:set var="totalInv" value="${totalInv + aux.toneladas}"/>
                    </c:forEach>
                </table>
            </td>
        </tr>
        <tr>
            <td align="center" height="30px" valign="bottom">
                <b>Total inventario : <fmt:formatNumber type="number" value="${totalInv}" pattern="#,##0"/></b>
            </td>
        </tr>
        
    </table>
    
    <form id="frmEliminar" action="set_eliminar_rep_diario_trenes.jsp" method="post">
        <input type="hidden" id="fechaReporte" name="fechaReporte" value="<c:out value="${param.fechaReporte}"/>"/>
    </form>
    <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1" colspan="3"></td></tr>
        <tr>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Generar Inventario" class="boton" style="width:130px"
                       onclick="mostrarGenerarInventario()" />
            </td>
            <td width="180px" align="center" valign="middle">
                <jsp:useBean id="consultarUrl" class="com.cerrejoncoal.sid.controladores.ConsultarUrlReporte"/>
                <c:set target="${consultarUrl}" property="conexion" value="${conexion}"/>
                <c:set target="${consultarUrl}" property="nomArchivoBusqueda" value="INFORME DIARIO DE PUERTO"/>
                <c:set var="url" value="${consultarUrl.urlReporte}"/>
                
                <jsp:useBean id="fecha" class="com.cerrejoncoal.sid.controladores.AdminParametros"/>
                <c:set target="${fecha}" property="fechaMM_DD_YYYY" value="${param.fechaReporte}"/>
                
                <input type="button" value="Reporte Diario" class="boton" style="width:130px"
                       onclick="abrirReporte('<c:out value="${url}${fecha.fechaYYYYMMDD}"/>')" />
            </td>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Actualizar" class="boton" style="width:130px"
                       onclick="consultarInventario()" />
            </td>
        </tr>
    </table>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>