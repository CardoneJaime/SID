<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Edicion de indicadores PBV</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
        
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    
    <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}">
        <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
    </c:if>
    
    <c:set target="${conexion}" property="conectar" value="true"/>    
    <c:set target="${endosos}" property="conexion" value="${conexion}"/>
   
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
       
    <c:set target="${endosos}" property="codActividadBusqueda" value="1"/>
    <c:set var="endosoActual" value="${endosos.endosoActividad}"/>
    <c:set var ="auxMenu" value="${menu.htmlMenu}" scope="page"/>
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    
    <c:if test="${empty endosoActual}">
        <jsp:useBean id="editar" class="com.cerrejoncoal.sid.controladores.EditarKpisPbv" />
        <c:set target="${editar}" property="conexion" value="${conexion}"/>
        
        <c:set target="${editar}" property="nuevoVagonesRecibidos" value="${param.kpi_13}"/>
        <c:set target="${editar}" property="nuevoCarbonRecibido" value="${param.kpi_16}"/>
        <c:set target="${editar}" property="nuevoRataCargueDia" value="${param.kpi_190}"/>
        <c:set target="${editar}" property="nuevoRataCargueMes" value="${param.kpi_191}"/>
        <c:set target="${editar}" property="nuevoRataCargueAnio" value="${param.kpi_192}"/>
        <c:set target="${editar}" property="nuevoTonsCargadas" value="${param.kpi_15}"/>
        <c:set target="${editar}" property="nuevoExpDia" value="${param.kpi_140}"/>
        <c:set target="${editar}" property="nuevoExpMes" value="${param.kpi_141}"/>
        <c:set target="${editar}" property="nuevoExpAnio" value="${param.kpi_142}"/>
        <c:set target="${editar}" property="nuevoRataDesDia" value="${param.kpi_180}"/>
        <c:set target="${editar}" property="nuevoRataDesMes" value="${param.kpi_181}"/>
        <c:set target="${editar}" property="nuevoRataDesAnio" value="${param.kpi_182}"/>
                
        <c:set target="${editar}" property="editarKpis" value="true" />
        
        <c:if test="${editar.numKpisEditados>0}">
            <jsp:useBean id="nuevaEntrada" class="com.cerrejoncoal.sid.beans.EntradaManualBean" />
            <jsp:useBean id="insertarEntrada" class="com.cerrejoncoal.sid.controladores.InsertarEntradaManual" />
            <c:set target="${insertarEntrada}" property="conexion" value="${conexion}"/>
            
            <c:set target="${nuevaEntrada}" property="codEntradaManual" value="${insertarEntrada.ultimoCodEntrada + 1}"/>
            <c:set target="${nuevaEntrada}" property="tipo" value="KPIS PBV"/>
            <c:set target="${nuevaEntrada}" property="justificacion" value="${param.justificacion}" />
            <c:set target="${nuevaEntrada}" property="usrRegistro" value="${sessionScope.usuario}" />
            
            <c:set target="${insertarEntrada}" property="nuevaEntrada" value="${nuevaEntrada}"/>
            
            <c:if test="${insertarEntrada.numEntradasInsertadas > 0}">
                <jsp:useBean id="adminParam" class="com.cerrejoncoal.sid.controladores.AdminParametros" />
                <c:set target="${adminParam}" property="request" value="<%=request%>" />
                <c:set target="${adminParam}" property="codEntradaManual" value="${nuevaEntrada.codEntradaManual}" />
                
                <c:set target="${insertarEntrada}" property="nuevosDetallesEntrada" value="${adminParam.detallesEntradaManual}"/>
            </c:if>
        </c:if>
        
    </c:if>
            
    <div class="cab_marco">
        <table>
            <tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr>
        </table>
    </div>
    
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
    <div class="marco_principal">
        <table border="0" cellpadding="0" cellspacing="0" width="100%" >
            <tr>
                <td>
                    <c:out value="${auxMenu}" escapeXml="false"/>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <table class="fecha_kpi" border="0" cellpadding="0" 
                           cellspacing="0" align="center">
                        <tr>
                            <td align="center" colspan="2">
                                <c:out value="${fecha.fechaKpi}"/>
                            </td>
                        </tr>
                        <tr class="info_small">
                            <td width="50%" >Periodo: <c:out value="${fecha.periodoKpi}"/></td>
                            <td>D&iacute;as Periodo: <c:out value="${fecha.nroDiasPeriodo}"/></td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <c:choose>
                        <c:when test="${empty endosoActual}">
                            <c:choose>
                                <c:when test="${editar.numKpisEditados>0}">
                                    <div class="msj_endosado">
                                        <table border="0" cellspacing="0" cellpadding="2">
                                            <tr>
                                                <td height="30px" valign="middle">
                                                    <b>SE HA REALIZADO CORRECTAMENTE LA EDICION DE INDICADORES DE PUERTO BOLIVAR</b>
                                                </td>
                                            </tr>
                                           
                                        </table>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="msj_alert">
                                        <table border="0" cellspacing="0" cellpadding="2">
                                            <tr>
                                                <td height="30px" valign="middle">
                                                    <b>NO FUE POSIBLE REALIZAR LA EDICION</b><br/>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>ERROR : <br/><c:out value="${editar.msjError}"/></td>
                                            </tr>
                                        </table>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </c:when>
                        <c:otherwise>
                            <table id="infoKpi" class="msj_alert" width="100%" cellpadding="2">
                                <tr>
                                    <td valign="middle">
                                        <b>NO ES POSIBLE REALIZAR LA EDICION. EXISTE UN ENDOSO ACTIVO PARA ESTOS INDICADORES.</b><br/>
                                    </td>                                                
                                </tr>
                                <tr>
                                    <td><c:out value="${endosoActual.usrEndoso}"/><br/></td>
                                </tr>
                                <tr>
                                    <td>
                                        <c:out value="${endosoActual.fecEndoso}"/>&nbsp;&nbsp;&nbsp;
                                        <a href="#">Ver detalles</a>
                                    </td>
                                </tr>
                            </table>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">
    </div>
  </body>
</html>