<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Trenes</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/>
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarTrenes" class="com.cerrejoncoal.sid.controladores.infoDiarioTrenes.ConsultarInfoTrenes"/>
    <c:set target="${consultarTrenes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarTrenes}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:choose>
        <c:when test="${param.ind_tren_agua == 'S'}">
            <c:set var="trenesAgua" value="${consultarTrenes.infoTrenesAgua}"/>
        </c:when>
        <c:otherwise>
            <c:set var="trenesTrabajo" value="${consultarTrenes.infoTrenesTrabajo}"/>
        </c:otherwise>
    </c:choose>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>DATOS PARA REPORTE DEL DIA: </b><c:out value="${param.fechaReporte}"/>
            </td>
        </tr>
    </table>
    <form action="set_editar_rep_diario_trenes.jsp" id="frm_editar" method="post">
    <c:choose>
        <c:when test="${param.diesel}">
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr><td class="spacer1" colspan="2"></td></tr>
                <tr>
                    <td valign="top" align="center">
                        <div class="titulo1">DIESEL</div>                
                        <table border="0" cellpadding="0" cellspacing="0" class="tabla_comun" align="center">
                            <tr><td class="spacer1_5" colspan="3"></td></tr>
                             <tr id="valDiesel">
                                <td align="right" width="200px"><label><b>INVETARIO MINA (GI): </b></label></td>
                                <td align="center" width="80px">
                                    <input type="text" id="diesel" name="diesel" 
                                           value="<c:out value="${trenesTrabajo.diesel}"/>" class="tabla_kpi_text_r"/>
                                </td>
                                <td align="left" width="200px">
                                    <span class="textfieldRequiredMsg">Falta Diesel</span>
                                    <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                                </td>
                            </tr>
                        </table>
                        <script type="text/javascript">
                            valDiesel = new Spry.Widget.ValidationTextField("valDiesel", "real", {isRequired:true});
                        </script>
                    </td>
                </tr>
            </table>
        </c:when>
        <c:when test="${param.ind_tren_agua == 'S'}">
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr><td class="spacer1" colspan="2"></td></tr>
                <tr>
                    <td valign="top" align="center">
                        <div class="titulo1">TRENES DE AGUA</div>                
                        <table border="0" cellpadding="0" cellspacing="0" class="tabla_comun" align="center">
                            <tr><td class="spacer1_5" colspan="3"></td></tr>
                            <tr id="valTrenes">
                                <td width="200px" align="right"><label><b>TRENES DESP: </b></label></td>
                                <td width="80px" align="center">
                                    <input type="text" id="trenes" name="trenes" 
                                           value="<c:out value="${trenesAgua.trenes}"/>" class="tabla_kpi_text_r"/>
                                </td>
                                <td width="200px" align="left">
                                    <span class="textfieldRequiredMsg">Faltan trenes despachados</span>
                                    <span class="textfieldInvalidFormatMsg">Debe ingresar un valor entero</span>
                                </td>
                            </tr>
                            <tr id="valAguaComunidad">
                                <td align="right"><label><b>AGUA COMUNIDAD: </b></label></td>
                                <td align="center">
                                    <input type="text" id="agua_comunidad" name="agua_comunidad" 
                                           value="<c:out value="${trenesAgua.aguaComunidad}"/>" class="tabla_kpi_text_r"/>
                                </td>
                                <td align="left">
                                    <span class="textfieldRequiredMsg">Falta Agua de Comunidad</span>
                                    <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                                </td>
                            </tr>
                        </table>
                        <script type="text/javascript">
                            valTrenes = new Spry.Widget.ValidationTextField("valTrenes", "real", {isRequired:true});
                            valAguaComunidad = new Spry.Widget.ValidationTextField("valAguaComunidad", "real", {isRequired:true});
                        </script>
                    </td>
                </tr>
            </table>
        </c:when>
        <c:otherwise>
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr><td class="spacer1" colspan="2"></td></tr>
                <tr>
                    <td valign="top" align="center">
                        <div class="titulo1">TRENES DE TRABAJO</div>                
                        <table border="0" cellpadding="0" cellspacing="0" class="tabla_comun" align="center">
                            <tr><td class="spacer1_5" colspan="3"></td></tr>
                            <tr id="valTrenes">
                                <td width="200px" align="right"><label><b>TRENES DESP: </b></label></td>
                                <td width="80px" align="center">
                                    <input type="text" id="trenes" name="trenes" 
                                           value="<c:out value="${trenesTrabajo.trenes}"/>" class="tabla_kpi_text_r"/>
                                </td>
                                <td width="200px" align="left">
                                    <span class="textfieldRequiredMsg">Faltan trenes despachados</span>
                                    <span class="textfieldInvalidFormatMsg">Debe ingresar un valor entero</span>
                                </td>
                            </tr>
                            <tr id="valBalasto">
                                <td align="right"><label><b>BALASTO: </b></label></td>
                                <td align="center">
                                    <input type="text" id="balasto" name="balasto" 
                                           value="<c:out value="${trenesTrabajo.balasto}"/>" class="tabla_kpi_text_r"/>
                                </td>
                                <td align="left">
                                    <span class="textfieldRequiredMsg">Falta Balasto</span>
                                    <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                                </td>
                            </tr>
                            <tr id="valAguaComunidad">
                                <td align="right"><label><b>AGUA COMUNIDAD: </b></label></td>
                                <td align="center">
                                    <input type="text" id="agua_comunidad" name="agua_comunidad" 
                                           value="<c:out value="${trenesTrabajo.aguaComunidad}"/>" class="tabla_kpi_text_r"/>
                                </td>
                                <td align="left">
                                    <span class="textfieldRequiredMsg">Falta Agua de Comunidad</span>
                                    <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                                </td>
                            </tr>
                            <tr id="valOtros">
                                <td align="right"><label><b>OTROS: </b></label></td>
                                <td align="center">
                                    <input type="text" id="otros" name="otros" 
                                           value="<c:out value="${trenesTrabajo.otros}"/>" class="tabla_kpi_text_r"/>
                                </td>
                                <td align="left">
                                    <span class="textfieldRequiredMsg">Falta Otros</span>
                                    <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                                </td>
                            </tr>
                        </table>
                        <script type="text/javascript">
                            valTrenes = new Spry.Widget.ValidationTextField("valTrenes", "real", {isRequired:true});
                            valBalasto = new Spry.Widget.ValidationTextField("valBalasto", "real", {isRequired:true});
                            valAguaComunidad = new Spry.Widget.ValidationTextField("valAguaComunidad", "real", {isRequired:true});
                            valOtros = new Spry.Widget.ValidationTextField("valOtros", "real", {isRequired:true});
                        </script>
                    </td>
                </tr>
            </table>
        </c:otherwise>
    </c:choose>
    <table width="100%" align="center">
        <tr><td class="spacer1_5"></td></tr>
        <tr>
            <td>
                <table border="0" align="center">
                    <tr>
                        <td align="center" width="150px">
                            <input type="hidden" id="fechaReporte" name="fechaReporte" value="<c:out value = "${param.fechaReporte}"/>" />
                            <input type="hidden" id="ind_tren_agua" name="ind_tren_agua" value="<c:out value = "${param.ind_tren_agua}"/>" />
                            <input type="submit" value="Editar Datos" style="width:120px" class="boton"/>
                        </td>
                        <td align="center" width="150px">
                            <input type="button" value="Cancelar Edici&oacute;n" style="width:120px" class="boton"
                                   onclick="consultarTrenes()" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
    
    </form>
  </body>
</html>