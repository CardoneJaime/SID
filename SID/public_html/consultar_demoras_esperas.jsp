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
    <c:if test="${not empty param.tipo}">
        <c:set target="${consultarDemoras}" property="condiciones" value=" AND  TIPO_EVNT='${param.tipo}'"/>
    </c:if>
    <c:set var="demoras" value="${consultarDemoras.demorasEsperas}"/>
    
    <jsp:useBean id="consultarEquipos" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarEquipos"/>
    <c:set target="${consultarEquipos}" property="conexion" value="${conexion}"/>
    
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <div style="width:100%;height:450px" class="contenido_scroll">
                <table border="0" cellpadding="0" cellspacing="1" class="tablesorter" width="97%"
                       style="width:97% !important" id="tablaDemoras">
                    <thead>
                    <tr>
                        <th align="center">CODIGO</th>
                        <th align="center">DESCRIPCION</th>
                        <th align="center">TIPO</th>
                        <th align="center">EQUIPO</th>
                        <th align="center">AFEC. CARGUE</th>
                        <th align="center">AFEC. DESCARGUE</th>
                        <th align="center">ACTIVO</th>
                        <th align="center" width="20px">...</th>
                        <th align="center" width="20px">...</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="aux" items="${demoras}">
                        <tr>
                            <td align="left">
                                <c:out value="${aux.codigo}"/>
                            </td>
                            <td align="left">
                                <c:out value="${aux.descripcion}"/>    
                            </td>
                            <td align="center">
                                <c:out value="${aux.tipo}"/>    
                            </td>
                            <td align="center">
                                <c:out value="${aux.desEquipo}"/>
                            </td>
                            <td align="center">
                                <c:out value="${aux.indAfectaCargue}"/>
                            </td>
                            <td align="center">
                                <c:out value="${aux.indAfectaDescargue}"/>
                            </td>
                            <td align="center">
                                <c:out value="${aux.indActivo}"/>
                            </td>
                            <td>
                                <a href="#" onclick="iniciarEdicion('<c:out value="${aux.codigo}"/>','<c:out value="${aux.descripcion}"/>','<c:out value="${aux.tipo}"/>','<c:out value="${aux.indAfectaCargue}"/>','<c:out value="${aux.indAfectaDescargue}"/>','<c:out value="${aux.codigoEquipo}"/>',' <c:out value="${aux.indActivo}"/>')">
                                    <img src="img/editar.png" alt="Editar Demora <c:out value="${aux.codigo}"/>"/>
                                </a>
                            </td>
                            <td>
                                <a href="#" onclick="confirmarEliminar('<c:out value="${aux.codigo}"/>','<c:out value="${aux.descripcion}"/>')">
                                    <img src="img/eliminar.png" alt="Eliminar Demora <c:out value="${aux.codigo}"/>"/>
                                </a>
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
                       onclick="consultarDemoras()" />
            </td>
        </tr>
    </table>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    <script type="text/javascript">
        $.tablesorter.defaults.widgets = ['zebra'];
        $("#tablaDemoras").tablesorter({
                headers:{6:{sorter:false},7:{sorter:false}}//No ordenar por icono
        });
        
    </script>    
  </body>
</html>