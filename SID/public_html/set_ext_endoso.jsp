<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Endoso de Indicadores Diarios</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    <c:set var="auxMenu" value="${menu.htmlMenu}" />
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    <c:set target="${fechaKpi}" property="horaConsulta" value="${param.hora}:${param.minutos}"/>
    <c:set var="horaMayorSysdate" value="${fechaKpi.horaMayorSysdate}"/>
    
    <c:if test="${horaMayorSysdate}">
        <c:set target="${endosos}" property="conexion" value="${conexion}"/>
        <c:set target="${endosos}" property="codActividadBusqueda" value="${param.codActividadExt}"/>
        <c:set var="endosoActual" value="${endosos.endosoActividad}"/>
    
        <jsp:useBean id="limiteEndoso" class="com.cerrejoncoal.sid.controladores.ConsultarLimitesEndoso" scope="page"/>
        <c:set target="${limiteEndoso}" property="codActividadBusqueda" value="${param.codActividadExt}"/>
        <c:set target="${limiteEndoso}" property="conexion" value="${conexion}"/>
        <c:set var="auxLimite" value="${limiteEndoso.limiteEndoso}" scope="page"/>
    </c:if>

    <div class="cab_marco">
        <table>
            <tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr>
        </table>
    </div>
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
                        <c:when test="${not horaMayorSysdate}">
                            <div class="msj_alert">
                                <table border="0" cellspacing="0" cellpadding="4">
                                    <tr>
                                        <td valign="middle" height="30px">
                                            <b>NO ES POSIBLE REGISTRAR LA EXTENSION. LA HORA DEBE SER MAYOR A LA HORA ACTUAL DE SERVIDOR</b>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="#" onclick="javascript:history.back();">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a la extensi&oacute;n
                                            </a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </c:when>
                        
                        <c:when test="${empty auxLimite}">
                            <div class="msj_alert">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td valign="middle" height="30px">
                                            <b>NO ES POSIBLE REGISTRAR LA EXTENSION. NO SE HA ENCOTRADO UN LIMITE DE ENDOSO PARA LA ACTIVIDAD</b><br/>
                                        </td>                                                
                                    </tr>
                                </table>
                            </div>
                        </c:when>
                        <c:when  test="${not empty endosoActual}">
                            <div class="msj_alert">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td valign="middle">
                                            <b>NO ES POSIBLE REGISTRAR LA EXTENSION. LOS INDICADORES SE ENCUENTRAN ENDOSADOS.</b><br/>
                                        </td>                                                
                                    </tr>
                                    <tr>
                                        <td><c:out value="${endosoActual.usrEndoso}"/><br/></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <c:out value="${endosoActual.fecEndoso}"/>&nbsp;&nbsp;&nbsp;
                                            <a href="consultar_endosos.jsp?codActividadEndoso=<c:out value="${param.codActividadExt}"/>&fechaKpi=<c:out value="${fecha.fechaKpi}"/>">
                                            Ver detalles</a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </c:when>
                        <c:when test="${auxLimite.indActExtLimite=='S'}">
                            <table  width="100%" class="msj_alert">
                                <tr>
                                    <td valign="top" height="20px">
                                        <b>NO ES POSIBLE REGISTRAR LA EXTENSION. EXITE UNA EXTENSION VIGENTE</b>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <label><b>ACTIVIDAD:</b> <c:out value="${auxLimite.desActividad}"/></label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <label><b>FECHA KPI:</b> <c:out value="${fecha.fechaKpi}"/></label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <label><b>LIMITE ACTUAL:</b> <c:out value="${auxLimite.horaLimite}"/></label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <label><b>EXTENSION ACTUAL:</b> <c:out value="${auxLimite.horaExtLimite}"/></label>
                                    </td>
                                </tr>
                            </table>    
                        </c:when>
                        <c:when test="${auxLimite.indActExtLimite=='N'}">
                            <jsp:useBean id="nuevaExt" class="com.cerrejoncoal.sid.beans.ExtLimiteEndosoBean" />
                            <jsp:useBean id="insertar" class="com.cerrejoncoal.sid.controladores.InsertarExtLimiteEndoso" />
                            <c:set target="${nuevaExt}" property="codLimiteEndoso" value="${param.codLimiteEndoso}" />
                            <c:set target="${nuevaExt}" property="fechaKpi" value="${fecha.fechaKpi}" />
                            <c:set target="${nuevaExt}" property="horaExtLimite" value="${param.hora}:${param.minutos}" />
                            <c:set target="${nuevaExt}" property="justificacion" value="${param.justificacion}" />
                            <c:set target="${nuevaExt}" property="usrRegistro" value="${sessionScope.usuario}" />
                            <c:set target="${nuevaExt}" property="codCausa" value="${param.cod_causa}" />
                            <c:set target="${insertar}" property="conexion" value="${conexion}"/>
                            <c:set target="${insertar}" property="nuevaExtLimiteEndoso" value="${nuevaExt}" />
                            <c:choose>
                                <c:when test="${insertar.numExtInsertados>0}">
                                    <c:set target="${limiteEndoso}" property="codActividadBusqueda" value="${param.codActividadExt}"/>
                                    <c:set target="${limiteEndoso}" property="conexion" value="${conexion}"/>
                                    <c:set var="auxLimite" value="${limiteEndoso.limiteEndoso}" scope="page"/>
                                    
                                    <div class="msj_endosado">
                                        <table  width="100%" class="msj_endoso">
                                            <tr>
                                                <td valign="top" height="20px">
                                                    <b>SE HA REGISTRADO CORRECTAMENTE LA EXTENSION</b>
                                                </td>
                                            </tr>
                                            <c:if test="${not empty auxLimite}">
                                                <tr>
                                                    <td>
                                                        <label><b>ACTIVIDAD:</b> <c:out value="${auxLimite.desActividad}"/></label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label><b>FECHA KPI:</b> <c:out value="${fecha.fechaKpi}"/></label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label><b>LIMITE ACTUAL:</b> <c:out value="${auxLimite.horaLimite}"/></label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <label><b>EXTENSION ACTUAL:</b> <c:out value="${auxLimite.horaExtLimite}"/></label>
                                                    </td>
                                                </tr>
                                            </c:if>
                                        </table>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="msj_alert">
                                        <table border="0" cellspacing="0" cellpadding="2">
                                            <tr>
                                                <td>
                                                    <b>NO FUE POSIBLE REGISTRAR LA EXTESION.</b><br/>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>ERROR : <br/><c:out value="${insertar.msjError}"/></td>
                                            </tr>
                                        </table>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </c:when>
                    </c:choose>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">
    </div>
    
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
  </body>
</html>