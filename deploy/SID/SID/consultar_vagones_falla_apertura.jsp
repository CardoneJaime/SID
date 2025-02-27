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
    </c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
        <jsp:useBean id="consultarDemoras" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarDemorasEsperas"/>
    <c:set target="${consultarDemoras}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarDemoras}" property="fechaBusqueda" value="${param.fechaBusqueda}"/>
    <c:set var="vagones" value="${consultarDemoras.vagonesFallaApertura}"/>
    <c:set var="numVagones" value="${consultarDemoras.numConsultados}"/>
    <table border="0" width="100%">
        <tr>
            <td valign="middle" height="25px">&nbsp;</td>
            <td valign="middle" width="80px" align="right" id="imgNuevo">
                <img src="img/add_evento.png" alt="Nuevo vagon"/>
            </td>
            <td class="titulo1" width="100px" align="right" valign="middle" id="nuevoVagon">
                <a href="javascript:nuevos_vagones_falla_apertura()" class="nuevo">Nuevos Vagones</a>
            </td>
        </tr>
    </table>
    <br/>
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <c:choose>
                    <c:when test="${numVagones > 0}">
                        <table class="tabla_listado" cellspacing="1" cellpadding="0" width="100%">
                            <thead></thead>
                            <tfoot></tfoot>
                            <tbody>
                                <tr>
                                    <th width="8%" height="20px">Vagon</th>
                                    <th>Fec. Evento</th>
                                    <th>Nro Tren</th>
                                    <th>Locomotora</th>
                                    <th>Comentarios</th>
                                    <th>Posibles Causas</th>
                                    <th>Digitador</th>
                                    <th width="5%">&nbsp;</th>
                                </tr>
                                <c:forEach var="vagon" items="${vagones}" varStatus="i">
                                    <tr>
                                        <td align="center"><c:out value="${vagon['nro_vagon']}"/></td>
                                        <td align="center"><c:out value="${vagon['fec_evento']}"/></td>
                                        <td align="center"><c:out value="${vagon['nro_tren']}"/></td>
                                        <td align="center"><c:out value="${vagon['locomotora']}"/></td>
                                        <td><c:out value="${vagon['comentarios']}"/></td>
                                        <td>
                                            <c:set target="${consultarDemoras}" property="nroVagonBusqueda" value="${vagon['cod_vagon']}"/>
                                            <ol>
                                                <c:forEach var="falla" items="${consultarDemoras.fallasVagonFallaApertura}">
                                                    <li><c:out value="${falla['des_falla']}"/></li>
                                                </c:forEach>
                                            </ol>
                                        </td>
                                        <td align="center">
                                            <span title="${vagon['fec_digitacion']}"><c:out value="${vagon['usr_digitador']}"/></span>
                                        </td>
                                        <td align="center">
                                            <a href="#" onclick="return eliminarVagonFallaApertura('${vagon['nro_vagon']}','${vagon['cod_vagon']}')">
                                                <img src="img/eliminar.png" alt="Eliminar Vag&oacute;n ${vagon['nro_vagon']}"/>
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                        <div style="display:none" id='msj_eliminar'>&nbsp;</div>
                    </c:when>
                    <c:otherwise>
                        <div class="no_vagones">NO SE HAN REGISTRADO VAGONES PARA EL DIA <c:out value="${param.fechaBusqueda}"/></div>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </table>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>