<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Editar Cargue de Buques</title>
    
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
    
    <jsp:useBean id="consultarBuques" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarCargueBuques"/>
    <c:set target="${consultarBuques}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarBuques}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:set var="buques" value="${consultarBuques.cargueBuques}"/>
    
    <jsp:useBean id="consultarEstados" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarEstadosSlate"/>
    <c:set target="${consultarEstados}" property="conexion" value="${conexion}" />
    <c:set var="estados" value="${consultarEstados.estados}"/> 
                
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>DATOS REGISTRADOS PARA EL DIA: </b><c:out value="${param.fechaReporte}"/>
            </td>
        </tr>
    </table>
    <form id="frmCargueBuques" action="set_editar_cargue_buques.jsp" method="post">
        <div class="contenido_scroll" style="width:680px;overflow-y:hidden;padding-bottom:30px;">
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr><td class="spacer1"></td></tr>
                <tr>
                    <td valign="top">
                        <table border="0" cellpadding="0"   align="left" cellspacing="0">
                            <tr>
                                <td valign="top" >
                                    <table border="0" width="100%" class="tabla_comun_small" 
                                           cellspacing="1" id="tbl_cargue_buques_cab">
                                        <thead></thead>
                                        <tbody>
                                            <tr><th width="150px" nowrap="nowrap">ORDEN DE CARGUE</th></tr>
                                            <tr><th nowrap="nowrap">SLATE</th></tr>
                                            <tr><th nowrap="nowrap">BUQUE</th></tr>
                                            <tr><th nowrap="nowrap">TONS SOLICITADAS</th></tr>
                                            <tr><th nowrap="nowrap">CLIENTE</th></tr>
                                            <tr><th nowrap="nowrap">TIPO CARBON</th></tr>
                                            <tr><th nowrap="nowrap">CV OBJETIVO (BTU/LB)</th></tr>
                                            <tr><th nowrap="nowrap">CV REAL (BTU/LB)</th></tr>
                                            <tr><th nowrap="nowrap">ESTADO</th></tr>
                                            <tr><th nowrap="nowrap">ESTADO INFODIA</th></tr>
                                            <tr><th nowrap="nowrap">LLEGADA BUQUE</th></tr>
                                            <tr><th nowrap="nowrap">INICIO CARGUE</th></tr>
                                            <tr><th nowrap="nowrap">FINAL CARGUE</th></tr>
                                            <tr><th nowrap="nowrap">SALIDA BUQUE</th></tr>
                                            <tr><th nowrap="nowrap">TONS ABORDO</th></tr>
                                            <tr><th nowrap="nowrap">TONS CARGADAS DIA</th></tr>
                                            <tr><th nowrap="nowrap">TONS ARQUEO FINAL</th></tr>
                                            <tr><th nowrap="nowrap">RATA EXPORTACION</th></tr>
                                        </tbody>
                                    </table>
                                </td>
                                <c:forEach var="aux" items="${buques}" varStatus="stat">
                                    <c:if test="${not empty aux.nroSlate}">
                                        <td width="175px" align="center" valign="top">
                                            <table border="0" width="100%" class="tabla_comun_small" cellspacing="1"
                                                   id="tbl_cargue_buques_${stat.index}">
                                                <thead></thead>
                                                <tbody>
                                                    <c:if test="${aux.estado!=aux.estadoInfodia}">
                                                        <c:set var="alerta" value="aviso_error"/>
                                                    </c:if>
                                                    <tr><td align="center"><b><c:out value="${stat.index+1}"/></b></td></tr>
                                                    <tr><td align="center"><c:out value="${aux.codSlate}"/></td></tr>
                                                    <tr><td align="center"><c:out value="${aux.nombreBuque}"/>&nbsp;</td></tr>
                                                    <tr><td align="center"><c:out value="${aux.tonsSolicitadas}"/>&nbsp;</td></tr>
                                                    <tr><td align="center"><c:out value="${aux.clientesEmbarque}"/>&nbsp;</td></tr>
                                                    <tr>
                                                        <td align="center">
                                                            <input type="text" id="tipoCarbon_${aux.codSlate}" name="tipoCarbon_${aux.codSlate}"
                                                                   value="${aux.tipoCarbon}" class="text_center"/>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="center">
                                                            <input type="text" id="cvObjetivo_${aux.codSlate}" name="cvObjetivo_${aux.codSlate}"
                                                                   value="${aux.cvObjetivo}" class="text_center"/>    
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="center">
                                                            <input type="text" id="cvReal_${aux.codSlate}" name="cvReal_${aux.codSlate}"
                                                                   value="${aux.cvReal}" class="text_center"/>    
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="center">
                                                            <select type="text" id="estado_${aux.codSlate}" name="estado_${aux.codSlate}" style="width:170px">
                                                               <option value="--">--</option>
                                                                <c:forEach var="auxEstado" items="${estados}">
                                                                    <option value="${auxEstado}"><c:out value = "${auxEstado}"/></option>
                                                                </c:forEach>
                                                            </select>
                                                        </td>
                                                    </tr>
                                                    <tr><td align="center"><c:out value="${aux.estadoInfodia}"/></td></tr>
                                                    <tr><td align="center"><c:out value="${aux.fechaLlegadaBuque}"/>&nbsp;</td></tr>
                                                    <tr><td align="center"><c:out value="${aux.fechaInicioCargue}"/>&nbsp;</td></tr>
                                                    <tr><td align="center"><c:out value="${aux.fechaFinalCargue}"/>&nbsp;</td></tr>
                                                    <tr><td align="center"><c:out value="${aux.fechaSalidaBuque}"/>&nbsp;</td></tr>
                                                    <tr><td align="center"><c:out value="${aux.tonsAbordo}"/>&nbsp;</td></tr>
                                                    <tr><td align="center"><c:out value="${aux.tonsCargadasDia}"/>&nbsp;</td></tr>
                                                    <tr><td align="center"><c:out value="${aux.tonsArqueoFinal}"/>&nbsp;</td></tr>
                                                    <tr><td align="center"><c:out value="${aux.rataExportacion}"/>&nbsp;</td></tr>
                                                </tbody>
                                            </table>
                                            <input type="hidden" id="codSlate_${aux.codSlate}" name="codSlate_${aux.codSlate}" value="${aux.codSlate}"/>
                                            <input type="hidden" id="fechaReporte" name="fechaReporte" value="${param.fechaReporte}"/>
                                            
                                            <script type="text/javascript">
                                                document.getElementById('estado_${aux.codSlate}').value = '${aux.estado}';
                                            </script>
                                        </td>
                                    </c:if>
                                </c:forEach>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
        <table border="0" cellpadding="0" cellspacing="0" align="center">
            <tr><td class="spacer1" colspan="3"></td></tr>
            <tr>
                <td width="180px" align="center" valign="middle">
                    <input type="submit" value="Guardar Edici&oacute;n" class="boton" style="width:130px"/>
                </td>
                <td width="180px" align="center" valign="middle">
                    <input type="button" value="Cancelar" class="boton" style="width:130px"
                           onclick="consultarCargueBuques()" />
                </td>
            </tr>
        </table>
    </form>
     <script type="text/javascript">
        $("#tbl_cargue_buques_cab tr th").css("height","24px");
        $('table[id^="tbl_cargue_buques_"] tr td').css("height","24px");
    </script>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>