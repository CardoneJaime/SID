<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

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
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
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
    <c:choose>
        <c:when test="${param.tipo!=0}">
            <c:set var="auxH" value="height = '200px'"/>
        </c:when>
        <c:otherwise>
            <c:set var="auxH" value=""/>
        </c:otherwise>
    </c:choose>
    <form action="set_editar_planes_plantas.jsp" id="frm_editar" method="post">
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr><td class="spacer1_5" colspan="2"></td></tr>
            <c:if test="${(param.tipo==1)||(param.tipo==0)}">
                <tr>
                <td align="center" valign="top" <c:out value="${auxH}"/> >
                    <div class="titulo1">PLANTAS DE TRITURACION</div>
                    <table border="0" cellpadding="0" cellspacing="4">
                        <tr  id="valPlantaPrincipal">
                            <th width="170px" align="right">
                                Triturado Planta Principal:
                            </th>
                            <td width="80px" align="left">
                                <input type="text" id="plantaPrincipal" name="plantaPrincipal" 
                                       value="<c:out value="${planes.plantaPrincipal}"/>" class="tabla_kpi_text_r"/>
                            </td>
                            <td width="200px" align="left">
                                <span class="textfieldRequiredMsg">Falta triturado en planta principal</span>
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                        <tr id="valPlantaSecundaria">
                            <th width="170px" align="right">
                                Triturado Planta Secundaria:
                            </th>
                            <td width="80px" align="left">
                                <input type="text" id="plantaSecundaria" name="plantaSecundaria" 
                                       value="<c:out value="${planes.plantaSecundaria}"/>" class="tabla_kpi_text_r"/>
                            </td>
                            <td width="200px" align="left">
                                <span class="textfieldRequiredMsg">Falta triturado en planta secundaria</span>
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                        <tr>
                            <th width="170px" align="right">
                                Notas: 
                            </th>
                            <td align="left" colspan="2">
                                <span id="valNotasTrituracion">
                                <textarea id="notasPlantasTrituracion" name="notasPlantasTrituracion" 
                                          cols="44" rows="3" style="width:250px"
                                        ><c:out value="${planes.notasPlantasTrituracion}"/></textarea>
                                </span>
                            </td>
                        </tr>
                        <tr><td class="spacer1_5" colspan="2"></td></tr>
                    </table>
                    <script type="text/javascript">
                        valPlantaPrincipal = new Spry.Widget.ValidationTextField("valPlantaPrincipal", "real", {isRequired:true});
                        valPlantaSecundaria = new Spry.Widget.ValidationTextField("valPlantaSecundaria", "real", {isRequired:true});
                        valNotasTrituracion = new Spry.Widget.ValidationTextarea("valNotasTrituracion", {isRequired:false});
                    </script>
                </td>
                </tr>
            </c:if>
                
            <c:if test="${(param.tipo==2)||(param.tipo==0)}">
                <tr>
                <td align="center" valign="middle" <c:out value="${auxH}"/>>
                    <div class="titulo1">PLANTA DE LAVADO</div>
                    <table border="0" cellpadding="0" cellspacing="4">
                        <tr  id="valCarbonAlimentado">
                            <th width="170px" align="right">
                                Material Alimentado:
                            </th>
                            <td width="80px" align="left">
                                <input type="text" id="carbonAlimentado" name="carbonAlimentado" 
                                       value="<c:out value="${planes.carbonAlimentado}"/>" class="tabla_kpi_text_r"
                                       onkeyup="recuperacion()"/>
                            </td>
                            <td width="200px" align="left">
                                <span class="textfieldRequiredMsg">Falta carb&oacute;n alimentado</span>
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                        <tr id="valCarbonRecuperado">
                            <th width="170px" align="right">
                                Carb&oacute;n Recuperado:
                            </th>
                            <td width="80px" align="left">
                                <input type="text" id="carbonRecuperado" name="carbonRecuperado" readonly="readonly"
                                       value="<c:out value="${planes.carbonRecuperado}"/>" class="tabla_kpi_text_r"/>
                            </td>
                            <td width="200px" align="left">
                                <span class="textfieldRequiredMsg">Falta carb&oacute;n recuperado</span>
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                        <tr id="valPorcRecuperacion">
                            <th width="170px" align="right">
                                Porcentaje de Recuperaci&oacute;n:
                            </th>
                            <td width="80px" align="left">
                                <input type="text" id="porcRecuperacion" name="porcRecuperacion" readonly="readonly"
                                       value="<c:out value="${planes.porcRecuperacion}"/>" class="tabla_kpi_text_r"/>
                            </td>
                            <td width="200px">
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                        <tr>
                            <th width="170px" align="right">
                                Notas:
                            </th>
                            <td align="left" colspan="2">
                                <span id="valNotasLavado">
                                <textarea id="notasPlantaLavado" name="notasPlantaLavado" 
                                          cols="44" rows="3" style="width:250px"
                                        ><c:out value="${planes.notasPlantaLavado}"/></textarea>
                                </span>
                            </td>
                        </tr>
                        <tr><td class="spacer1_5" colspan="2"></td></tr>
                    </table>
                    <script type="text/javascript">
                        valCarbonAlimentado = new Spry.Widget.ValidationTextField("valCarbonAlimentado", "real", {isRequired:true});
                        valCarbonRecuperado = new Spry.Widget.ValidationTextField("valCarbonRecuperado", "real", {isRequired:true});
                        valPorcRecuperacion = new Spry.Widget.ValidationTextField("valPorcRecuperacion", "real", {isRequired:false});
                        valNotasLavado = new Spry.Widget.ValidationTextarea("valNotasLavado", {isRequired:false});
                    </script>
                </td>    
                </tr>
            </c:if>
                
            <c:if test="${(param.tipo==3)||(param.tipo==0)}">
                <tr>
                <td align="center" valign="middle" <c:out value="${auxH}"/>>
                    <div class="titulo1">INVENTARIO EN SILOS</div>
                    <table border="0" cellpadding="0" cellspacing="4">
                        <tr  id="valInvSilos">
                            <th width="200px" align="right">
                                Inventario en Silos:
                            </th>
                            <td width="80px" align="left">
                                <input type="text" id="invSilos" name="invSilos" 
                                       value="<c:out value="${planes.invSilos}"/>" class="tabla_kpi_text_r"/>
                            </td>
                            <td width="200px" align="left">
                                <span class="textfieldRequiredMsg">Falta inventario en silos</span>
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                    </table>
                    <script type="text/javascript">
                        valInvSilos = new Spry.Widget.ValidationTextField("valInvSilos", "real", {isRequired:true});
                    </script>
                </td>    
                </tr>
                <tr><td class="spacer1_5" colspan="2"></td></tr>
            </c:if>
                
            <c:if test="${(param.tipo==4)||(param.tipo==0)}">
                <tr>
                <td align="center" valign="middle" <c:out value="${auxH}"/>>
                    <div class="titulo1">PLANES DE TRASPORTE</div>
                    
                    <table border="0" cellpadding="0" cellspacing="4">
                        <tr  id="valTrenes">
                            <th width="200px" align="right">
                                Trenes:
                            </th>
                            <td width="80px" align="left">
                                <input type="text" id="trenes" name="trenes" readonly="readonly"
                                       value="<c:out value="${planes.trenes}"/>" class="tabla_kpi_text_r"/>
                            </td>
                            <td width="200px" align="left">
                                <span class="textfieldRequiredMsg">Faltan trenes planeados</span>
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                        <tr id="valCapacidadPlantas">
                            <th width="200px" align="right">
                                Capacidad de Plantas:
                            </th>
                            <td width="80px" align="left">
                                <input type="text" id="capacidadPlantas" name="capacidadPlantas"
                                       value="<c:out value="${planes.capacidadPlantas}"/>" class="tabla_kpi_text_r"/>
                            </td>
                            <td width="200px" align="left">
                                <span class="textfieldRequiredMsg">Falta capacidad de plantas</span>
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                        <tr id="valCapacidadProduccion">
                            <th width="200px" align="right">
                                Capacidad de Producci&oacute;n:
                            </th>
                            <td width="80px" align="left">
                                <input type="text" id="capacidadProduccion" name="capacidadProduccion" 
                                       value="<c:out value="${planes.capacidadProduccion}"/>" class="tabla_kpi_text_r"/>
                            </td>
                            <td width="200px" align="left">
                                <span class="textfieldRequiredMsg">Falta capacidad de producci&oacute;n</span>
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                        <tr id="valCarbonTransportado">
                            <th width="200px" align="right">
                                Carb&oacute;n Transportado:
                            </th>
                            <td width="80px" align="left">
                                <input type="text" id="carbonTransportado" name="carbonTransportado" readonly="readonly"
                                       value="<c:out value="${planes.carbonTransportado}"/>" class="tabla_kpi_text_r"/>
                            </td>
                            <td width="200px" align="left">
                                <span class="textfieldRequiredMsg">Falta carb&oacute;n transportado</span>
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                        <tr id="valRataCargueTren">
                            <th width="200px" align="right">
                                Rata de Cargue Tren:
                            </th>
                            <td width="80px" align="left">
                                <input type="text" id="rataCargueTren" name="rataCargueTren"
                                       value="<c:out value="${planes.rataCargueTren}"/>" class="tabla_kpi_text_r"/>
                            </td>
                            <td width="200px" align="left">
                                <span class="textfieldRequiredMsg">Falta rata de cargue tren</span>
                                <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                            </td>
                        </tr>
                        <tr><td class="spacer1_5" colspan="2"></td></tr>
                    </table>
                     <script type="text/javascript">
                        valTrenes = new Spry.Widget.ValidationTextField("valTrenes", "real", {isRequired:false});
                        valCapacidadPlantas = new Spry.Widget.ValidationTextField("valCapacidadPlantas", "real", {isRequired:true});
                        valCapacidadProduccion = new Spry.Widget.ValidationTextField("valCapacidadProduccion", "real", {isRequired:true});
                        valCarbonTransportado = new Spry.Widget.ValidationTextField("valCarbonTransportado", "real", {isRequired:false});
                        valRataCargueTren = new Spry.Widget.ValidationTextField("valRataCargueTren", "real", {isRequired:true});
                    </script>
                </td>
                </tr>
            </c:if>
        <tr><td class="spacer1_5"></td></tr>
        <tr>
            <td>
                <table border="0" align="center">
                    <tr>
                        <td align="center" width="150px">
                            <input type="hidden" id="fechaPlan" name="fechaPlan" value="<c:out value = "${param.fechaPlan}"/>" />
                            <input type="hidden" id="tipo" name="tipo" value="<c:out value = "${param.tipo}"/>" />
                            <input type="submit" value="Editar Planes" style="width:120px" class="boton"/>
                        </td>
                        <td align="center" width="150px">
                            <input type="button" value="Cancelar Edici&oacute;n" style="width:120px" class="boton"
                                   onclick="consultarPlanes()" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        
        </table>
    </form>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>