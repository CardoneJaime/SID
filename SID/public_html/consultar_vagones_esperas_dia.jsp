<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Vagones</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:if test="${not empty sessionScope.conexion}">
    <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
    </c:if>
     <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarDemoras" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarDemorasEsperas"/>
    <c:set target="${consultarDemoras}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarDemoras}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:set target="${consultarDemoras}" property="condiciones" value=" AND EVENTOS.TIPO_EVNT='E' AND EVENTOS.COD_EVNT IN ('00TV45','00TV46','VCCA')"/>
    <c:set var="demoras" value="${consultarDemoras.demorasEsperasDia}"/>
    <c:set var="numDemoras" value="${consultarDemoras.numConsultados}"/>
    <br/>
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <div>
                    <c:choose>
                        <c:when test="${numDemoras > 0}">
                            <c:forEach var="aux" items="${demoras}" varStatus="i">
                                <c:set target="${consultarDemoras}" property="condiciones" value=""/>
                                <c:set target="${consultarDemoras}" property="fechaBusqueda" value="${aux.fechaInicial}"/>
                                <c:set var="vagones" value="${consultarDemoras.vagonesEsperasDia}"/>
                                
                                <div class="marco_seccion">
                                    <table width="100%" class="encabezado_vagones">
                                        <tr>
                                            <td width="22%" height="30">
                                                <span class="tag_frm">EVENTO: </span><br/>
                                                <c:out value="${aux.descripcion}"/>
                                            </td>
                                            <td width="20%" height="30">
                                                <span class="tag_frm">FEC. INICIAL: </span><br/>
                                                <c:out value="${aux.fechaInicial}"/>
                                            </td>
                                            <td width="20%">
                                                <span class="tag_frm">FEC. FINAL: </span><br/>
                                                <c:out value="${aux.fechaFinal}"/>
                                            </td>
                                            <td width="14%">
                                                <span class="tag_frm">TREN: </span><br/>
                                                <c:out value="${aux.nroTren}"/>
                                            </td>
                                            <td>
                                                <span class="tag_frm">LOCOMOTORAS: </span><br/>
                                                <c:out value="${aux.locomotoras}"/>&nbsp;
                                            </td>
                                        </tr>
                                        <tr>
                                            <td height="30">
                                                <span class="tag_frm">COMENTARIO: </span><br/>
                                                <c:out value="${aux.comentario}"/>
                                            </td>
                                         </tr>       
                                    </table>
                                    <c:choose>
                                        <c:when test="${not empty vagones}">
                                            <table class="tabla_listado" cellspacing="1" cellpadding="0" width="100%">
                                                <thead></thead>
                                                <tfoot></tfoot>
                                                <tbody>
                                                    <tr>
                                                        <th width="8%" height="20px">Vagon</th>
                                                        <th width="39%">Comentarios</th>
                                                        <th width="38%">Posibles Causas</th>
                                                        <th width="10%">Digitador</th>
                                                        <th width="5%">&nbsp;</th>
                                                    </tr>
                                                    <c:forEach var="vagon" items="${vagones}">
                                                        <tr>
                                                            <td align="center"><c:out value="${vagon.nroVagon}"/></td>
                                                            <td><c:out value="${vagon.comentarios}"/></td>
                                                            <td>
                                                                <c:set target="${consultarDemoras}" property="nroVagonBusqueda" value="${vagon.codVagon}"/>
                                                                <ol>
                                                                    <c:forEach var="falla" items="${consultarDemoras.fallasVagon}">
                                                                        <li><c:out value="${falla['des_falla']}"/></li>
                                                                    </c:forEach>
                                                                </ol>
                                                            </td>
                                                            <td align="center">
                                                                <span title="<c:out value="${vagon.fecDigitacion}"/>">
                                                                    <c:out value="${vagon.usrDigitador}"/>
                                                                </span>
                                                            </td>
                                                            <td align="center">
                                                                <a href="#" onclick="eliminarVagon('<c:out value="${vagon.fechaEvento}"/>','<c:out value="${vagon.codEquipo}"/>','<c:out value="${vagon.nroVagon}"/>',<c:out value="${i.index}"/>)">
                                                                    <img src="img/eliminar.png" alt='Eliminar Vag&oacute;n <c:out value="${vagon.nroVagon}"/>'/>
                                                                </a>
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="no_vagones">NO SE HAN REGISTRADO VAGONES</div>
                                        </c:otherwise>
                                    </c:choose>
                                    <div class="nuevo_vagon">
                                        <a href="#"  onclick="return nuevo('<c:out value="${aux.fechaInicial}"/>','<c:out value="${aux.codigoEquipo}"/>','<c:out value="${aux.nroTren}"/>','<c:out value="${aux.codigo}"/>')">+ Agregar vagones</a>
                                    </div>
                                    <div style="display:none" id='msj_<c:out value="${i.index}"/>'>&nbsp;</div>
                                </div>
                                <br/>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="no_vagones">NO SE HAN REGISTRADO ESPERAS ASOCIADAS A VAGONES PARA EL DIA <c:out value="${param.fechaReporte}"/></div>
                        </c:otherwise>
                    </c:choose>
                <!--</tbody>
                </table>-->
                </div>
            </td>
        </tr>
    </table>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
  </body>
</html>