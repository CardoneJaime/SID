<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Demoras y Esperas</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="page"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <%--<c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>--%>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:set target="${conexion}" property="conectar" value="true"/>
    <jsp:useBean id="consultarDemoras" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarDemorasEsperas"/>
    <c:set target="${consultarDemoras}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarDemoras}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:if test="${not empty param.tipo}">
        <c:set target="${consultarDemoras}" property="condiciones" value=" AND EVENTOS.TIPO_EVNT='${param.tipo}'"/>
    </c:if>
    <c:set var="demoras" value="${consultarDemoras.demorasEsperasDia}"/>
    
    <jsp:useBean id="consultarEquipos" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarEquipos"/>
    <c:set target="${consultarEquipos}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarEquipos}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <div>
                <table border="0" cellpadding="0" cellspacing="1" class="tablesorter">
                    <thead>
                    <tr>
                        <th align="center" width="30px">CODIGO</th>
                        <th align="center" width="160px">DESCRIPCION</th>
                        <th align="center" width="90px">FEC. INICIAL</th>
                        <th align="center" width="90px">FEC. FINAL</th>
                        <th align="center" >COMENTARIO</th>
                        <th align="center" width="40px">EQUIPO</th>
                        <th align="center" width="30px">TIPO</th>
                        <th align="center" width="20px">...</th>
                        <th align="center" width="20px">...</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="aux" items="${demoras}" varStatus="i">
                        <tr>
                            <td align="left" onclick="mostrar_detalles('<c:out value="${i.index}"/>')" style="cursor:pointer">
                                <c:out value="${aux.codigo}"/>
                            </td>
                            <td align="left" onclick="mostrar_detalles('<c:out value="${i.index}"/>')" style="cursor:pointer">
                                <c:out value="${aux.descripcion}"/>
                            </td>
                            <td align="center" onclick="mostrar_detalles('<c:out value="${i.index}"/>')" style="cursor:pointer">
                                <c:out value="${aux.fechaInicial}"/>
                            </td>
                            <td align="center" onclick="mostrar_detalles('<c:out value="${i.index}"/>')" style="cursor:pointer">
                                <c:out value="${aux.fechaFinal}"/></td>
                            <td align="left" onclick="mostrar_detalles('<c:out value="${i.index}"/>')" style="cursor:pointer">
                                <c:out value="${aux.comentario}"/>
                            </td>
                            <td align="center" onclick="mostrar_detalles('<c:out value="${i.index}"/>')" style="cursor:pointer">
                                <c:out value="${aux.desEquipo}"/>
                            </td>
                            <td align="center" onclick="mostrar_detalles('<c:out value="${i.index}"/>')" style="cursor:pointer">
                                <c:out value="${aux.tipo}"/>
                            </td>
                            <td>
                                <a href="#" onclick="iniciarEdicionDia('${aux.codigo}','${aux.descripcion}','${aux.fechaInicial}','${aux.tipo}','${aux.codigoEquipo}','${aux.desEquipo}','${aux.fechaFinal}','${aux.comentario}','${aux.embarque} - ${aux.nomEmbarque}','${aux.nroTren}','${aux.minAfectaCargue}','${aux.minAfectaDescargue}','${aux.minAfectaPredescargue}','${aux.nroMuelle}','${aux.minAfectaMto}','${aux.grupo}')">
                                    <img src="img/editar.png" alt="Editar Demora <c:out value="${aux.codigo}"/>"/>
                                </a>
                            </td>
                            <td>
                                <a href="#" onclick="confirmarEliminarDia('<c:out value="${aux.codigo}"/>','<c:out value="${aux.fechaInicial}"/>','<c:out value="${aux.tipo}"/>','<c:out value="${aux.codigoEquipo}"/>')">
                                    <img src="img/eliminar.png" alt="Eliminar Demora <c:out value="${aux.codigo}"/>"/>
                                </a>
                            </td>
                        </tr>
                        <tr style="display:none" id="detalle_${i.index}" class="fila_detalle">
                            <td colspan="9">
                                <div>
                                    <table border="0" cellspacing="0" cellpadding="0" width="100%">
                                        <tr>
                                            <td align="left" height="20px" width="13%" ><label><b>AFEC. CARGUE: </b></label></td>
                                            <td align="left" width="12%"><c:out value="${aux.minAfectaCargue}"/> MIN.</td>
                                            <td align="left" width="16%"><label><b>AFEC. DESCARGUE: </b></label></td>
                                            <td align="left" width="27%"><c:out value="${aux.minAfectaDescargue}"/> MIN.</td>
                                            <td align="left" width="17%"><label><b>AFEC. PREDESCARG: </b></label></td>
                                            <td align="left" width="15%"><c:out value="${aux.minAfectaPredescargue}"/> MIN.</td>
                                        </tr>
                                        <tr>
                                            <td align="left" height="20px"><label><b>TREN: </b></label></td>
                                            <td align="left"><c:out value="${aux.nroTren}"/><br/></td>
                                            <td align="left"><label><b>EMBARQUE: </b></label></td>
                                            <td align="left">
                                                <c:out value="${aux.embarque}"/> <span class="info_small"><c:out value="${aux.nomEmbarque}"/></span>
                                            </td>
                                            <td align="left" height="25px"><label><b>LOCOMOTORAS: </b></label></td>
                                            <td align="left"><c:out value="${aux.locomotoras}"/></td>
                                        </tr>
                                        <tr>
                                            <td align="left" height="20px"><label><b>MUELLE #: </b></label></td>
                                            <td align="left"><c:out value="${aux.nroMuelle}"/><br/></td>
                                            <td align="left"><label><b>AFEC. MTO: </b></label></td>
                                            <td align="left"><c:out value="${aux.minAfectaMto}"/> MIN.<br/></td>
                                            <td align="left"><label><b>GRUPO: </b></label></td>
                                            <td align="left"><c:out value="${aux.grupo}"/><br/></td>
                                        </tr>
                                    </table>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
                </table>
                </div>
            </td>
        </tr>
    </table>
    
    <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1"></td></tr>
        <tr>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Actualizar" class="boton" style="width:130px"
                       onclick="consultarDemorasDia()" />
            </td>
        </tr>
    </table>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
  </body>
</html>