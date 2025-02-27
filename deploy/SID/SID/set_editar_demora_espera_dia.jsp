<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Programación de Buques</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" /> 
    
    <jsp:useBean id="consultarDemoras" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarDemorasEsperas"/>
    <c:set target="${consultarDemoras}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarDemoras}" property="fechaBusqueda" value="${param.fechaReporte}"/>

    <c:set target="${consultarDemoras}" property="condiciones" 
           value=" AND EVENTOS.COD_EVNT='${param.codEventoEdicion}' AND EVENTOS.TIPO_EVNT='${param.tipo}'  AND EVENTOS.FEC_INICIAL= CAST('${param.hdFechaInicial}' AS DATETIME) AND EVENTOS.COD_EQUIPO='${param.hdCodEquipo}'"/>

    <c:forEach var="aux" items="${consultarDemoras.demorasEsperasDia}">
        <c:set var="demora" value="${aux}"/>
    </c:forEach>
    
    <c:choose>
        <c:when test="${param.tipo == 'D'}">
            <c:set var="auxTipo" value="DEMORA"/>
            <c:set var="auxTipo2" value="Demora"/>
        </c:when>
        <c:otherwise>
            <c:set var="auxTipo" value="ESPERA"/>
            <c:set var="auxTipo2" value="Espera"/>
        </c:otherwise>
    </c:choose>
        
    <c:if test="${not empty demora}">
    
        <jsp:useBean id="nuevaDemora" class="com.cerrejoncoal.sid.beans.demorasEsperas.DemoraEsperaBean"/>
        
        <c:set target="${nuevaDemora}" property="tipo" value="${param.tipo}"/>
        <c:set target="${nuevaDemora}" property="codigo" value="${param.codEventoEdicion}"/>
        <c:set target="${nuevaDemora}" property="descripcion" value="${param.desEvento}"/>
        <c:set target="${nuevaDemora}" property="fechaInicial" value="${param.fechaInicial} ${param.horaInicial}"/>
        <c:set target="${nuevaDemora}" property="fechaFinal" value="${param.fechaFinal} ${param.horaFinal}"/>
        <c:set target="${nuevaDemora}" property="comentario" value="${param.comentario}"/>
        <c:set target="${nuevaDemora}" property="minAfectaCargue" value="${param.minAfectaCargue}"/>
        <c:set target="${nuevaDemora}" property="minAfectaDescargue" value="${param.minAfectaDescargue}"/>
        <c:set target="${nuevaDemora}" property="minAfectaPredescargue" value="${param.minAfectaPredescargue}"/>
        <c:set target="${nuevaDemora}" property="minAfectaMto" value="${param.minAfectaMto}"/>
        <c:set target="${nuevaDemora}" property="embarque" value="${param.embarque}"/>
        <c:set target="${nuevaDemora}" property="nroTren" value="${param.nroTren}"/>
        <c:set target="${nuevaDemora}" property="codigoEquipo" value="${param.codEquipo}"/>
        <c:set target="${nuevaDemora}" property="nroMuelle" value="${param.nroMuelle}"/>
        <c:set target="${nuevaDemora}" property="grupo" value="${param.grupo}"/>
        <c:set target="${nuevaDemora}" property="usrDigitador" value="${sessionScope.usuario}"/>
        
        <jsp:useBean id="editar" class="com.cerrejoncoal.sid.controladores.demorasEsperas.EditarDemoraEspera"/>
        
        <c:set target="${editar}" property="conexion" value="${conexion}" />
        <c:set target="${editar}" property="fechaInicialEdicion" value="${param.hdFechaInicial}"/>
        <c:set target="${editar}" property="codigoEquipoEdicion" value="${param.hdCodEquipo}"/>
        <c:set target="${editar}" property="demoraEsperaDiaEdicion" value="${nuevaDemora}" />
    </c:if>
    
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    <div class="spacer3">&nbsp;</div>
    <c:choose>
        <c:when test="${empty demora}">
            <div class="msj_alert">
                <table border="0" cellspacing="0" cellpadding="4" width="100%">
                    <tr>
                        <td valign="top">
                            <b>NO SE ENCONTRO LA <c:out value="${auxTipo}"/> CON LOS SIGUIENTES DATOS: </b> <br/><br/>
                               <label><b>EVENTO:</b></label> <c:out value="${param.codEventoEdicion} - ${param.desEvento}"/> <br/>
                               <label><b>TIPO:</b></label> <c:out value="${param.tipo}"/> <br/>
                               <label><b>FECHA INICIAL:</b></label> <c:out value="${param.fechaInicial}"/> <br/>
                               <label><b>EQUIPO:</b></label> <c:out value="${param.codEquipo}"/>
                        </td>
                    </tr>
                    <tr>
                        <td valign="bottom" height="20px">
                            <a href="demoras_esperas.jsp?">
                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a demoras y esperas
                            </a>
                        </td>
                    </tr>
                </table>
            </div>
        </c:when>
        <c:when test="${editar.numEditadas > 0}">
            <div style="text-align:center;width:100%">
                <span class="aviso_ok">
                    <b>SE HA ACTUALIZADO CORRECTAMENTE LA <c:out value="${auxTipo}"/>: </b><br/><br/>
                    <b>Evento:</b> <c:out value="${param.codEventoEdicion}"/><br/><br/>
                    <b>Fecha Inicio:</b> <c:out value="${param.fechaInicial} ${param.horaInicial}"/>
                </span>
            </div>
        </c:when>
        <c:otherwise>
            <div style="text-align:center;width:100%">
                <span class="aviso_error">
                   <b>NO FUE PROSIBLE ACTUALIZAR LA <c:out value="${auxTipo}"/>: </b>
                    <c:out value="${param.codEventoEdicion} - ${param.desEvento}"/><br/>
                </span>
            </div>
            <br/>
            <div>
                <c:if test="${(not empty editar.msjError)&&(editar.msjError!='')}">
                    ERROR : <br/><c:out value="${editar.msjError}"/>
                </c:if>
            </div>
        </c:otherwise>
    </c:choose>
    <div style="text-align:center;width:100%">
        <table border="0" cellpadding="0" cellspacing="0" align="center">
            <tr>
                <td width="150px" height="100px" valign="middle">
                    <input type="button" class="boton2" value="Nueva <c:out value="${auxTipo2}"/>" style="width:100px"
                           onclick="consultarCabDemorasDia()"/>
                </td>
                <td width="150px" valign="middle">
                    <input type="button" class="boton2" value="Cerrar" style="width:100px"
                           onclick="datosDemorasDiaUp.start()"/>
                </td>
            </tr>
        </table>
    </div>
    <script type="text/javascript">
       datosDemorasDiaUp = new Spry.Effect.Slide('datosDemorasDia',{duration:500,from:'240', to:'0',toggle:false,finish: al_terminar_dia});
       consultarDemorasDia();
    </script>
  </body>
</html>