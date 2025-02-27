<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Cargue de Buques</title>
    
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
    
    <jsp:useBean id="consultarBuques" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarCargueBuques"/>
    <c:set target="${consultarBuques}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarBuques}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:set var="buques" value="${consultarBuques.cargueBuques}"/>
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>DATOS PARA EL DIA: </b><c:out value="${param.fechaReporte}"/>
            </td>
        </tr>
    </table>
    <br/>
    <div class="area_sombreada" style="min-height:30px">
        <table width="100%" border="0">
            <tr>
                <td class="titulo1" align="left">EVENTOS</td>
                <td align="right" width="25px">
                    <img src="img/editar.png" alt="Editar Eventos" title="Editar Eventos"
                         onclick="datosEventoDown.start()" style="cursor:pointer"/>
                </td>
                <td align="right" width="25px">
                    <img src="img/eliminar.png" alt="Eliminar Eventos" title="Eliminar Eventos"
                         onclick="confimarEliminarEventos('<c:out value="${param.fechaReporte}"/>')" style="cursor:pointer"/>
                </td>
            </tr>
        </table>
        <table width="100%" border="0">
            <tr>
                <td>
                    <span id="eventos">
                        <c:set var="eventos" value="${consultarBuques.eventos}"/>
                        <c:set var="eventosBr" value="${consultarBuques.eventosBr}"/>
                        <c:choose>
                            <c:when test="${not empty eventos}">
                                <c:out value="${eventosBr}" escapeXml="false"/>
                                <input type="hidden" id="auxEventos" name="auxEventos" value="<c:out value="${eventos}"/>"/>
                            </c:when>
                            <c:otherwise>
                                <span class="no_data">NO SE ENCOTRARON EVENTOS</span>
                                <input type="hidden" id="auxEventos" name="auxEventos" value=""/>
                            </c:otherwise>
                        </c:choose>
                    </span>
                    <div id="datosEventos" style="width:690px">
                        <form id="frmEventos" action="" method="post">
                            <table width="100%" border="0" cellpadding="0" cellspacing="0">
                            <tr>
                                <td>
                                    <span  id="valEventos">
                                        <textarea id="desEventos" name="desEventos" 
                                                  cols="76" rows="3"><c:out value="${eventos}"/></textarea>
                                        <span id="contador" class="info_small"></span>
                                    </span>
                                </td>
                                <td valign="bottom" align="right" width="250px">
                                    <table width="250px" cellpadding="0" cellspacing="0" border="0" align="right">
                                        <tr>
                                            <td align="center">
                                                <input type="button" value="Editar Evento" class="boton2" style="width:100px"
                                                       onclick="editarEventos()" />
                                            </td>
                                            <td align="center">
                                                <input type="button" value="Cancelar" class="boton2" style="width:100px"
                                                       onclick="datosEventoUp.start()" />
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            </table>
                        </form>       
                    </div>
                </td>
            </tr>
        </table>
    </div>
    
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr><td class="spacer1"></td></tr>
        <tr>
            <td valign="top">
                <div class="contenido_scroll" style="width:680px;overflow-y:hidden;padding-bottom:30px;">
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
                                                <tr><td nowrap="nowrap" align="center"><b><c:out value="${stat.index+1}"/></b></td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.codSlate}"/></td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.nombreBuque}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.tonsSolicitadas}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.clientesEmbarque}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.tipoCarbon}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.cvObjetivo}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value=" ${aux.cvReal}"/>&nbsp;</td></tr>
                                                <tr>
                                                    <td nowrap="nowrap" align="center">
                                                        <span class="${alerta}"><c:out value="${aux.estado}"/></span>
                                                    </td>
                                                </tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.estadoInfodia}"/></td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.fechaLlegadaBuque}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.fechaInicioCargue}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.fechaFinalCargue}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.fechaSalidaBuque}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.tonsAbordo}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.tonsCargadasDia}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.tonsArqueoFinal}"/>&nbsp;</td></tr>
                                                <tr><td nowrap="nowrap" align="center"><c:out value="${aux.rataExportacion}"/>&nbsp;</td></tr>
                                            </tbody>
                                        </table>
                                    </td>
                                </c:if>
                            </c:forEach>
                        </tr>
                    </table>
                </div>
            </td>
        </tr>
        <tr><td class="spacer1"></td></tr>
    </table>
    
    <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1" colspan="3"></td></tr>
        <tr>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Obtener de Infodia" class="boton" style="width:130px"
                       onclick="obtenerInfodia('${param.fechaReporte}')" />
            </td>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Editar" class="boton" style="width:130px"
                       onclick="iniciarEdicionCargue('${param.fechaReporte}')" />
            </td>
            
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Eliminar Datos" class="boton" style="width:130px"
                       onclick="confirmarEliminarCargue('${param.fechaReporte}')" />
            </td>
        </tr>
    </table>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    <script type="text/javascript">
        valEventos = new Spry.Widget.ValidationTextarea("valEventos", {isRequired:false, maxChars:255, counterType:"chars_remaining",counterId:"contador"});
        if(datosEventoUp == null){
            datosEventoUp = new Spry.Effect.Slide('datosEventos',{duration:300,from:'60', to:'0',toggle:false, finish: al_terminar_edicion_eventos});
            datosEventoDown = new Spry.Effect.Slide('datosEventos',{duration:300,from:'0', to:'60',toggle:false,setup: al_iniciar_edicion_eventos});
        }
        document.getElementById("datosEventos").style.display = "none";
        datosEventoUp.start();
        
        $("#tbl_cargue_buques_cab tr th").css("height","18px");
        $('table[id^="tbl_cargue_buques_"] tr td').css("height","18px");
        
    </script>
    
  </body>
</html>