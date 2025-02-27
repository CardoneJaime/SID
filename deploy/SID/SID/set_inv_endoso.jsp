<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Invalidar Endosos</title>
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
    
    <c:set target="${endosos}" property="conexion" value="${conexion}"/>
    <c:set target="${endosos}" property="codActividadBusqueda" value="${param.codActividadEnd}"/>
    <c:set var="endosoActual" value="${endosos.endosoActividad}"/>
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    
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
                        <c:when  test="${empty endosoActual}">
                            <div class="msj_alert">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td valign="middle">
                                            <b>NO SE HA ENCONTRADO UN ENDOSO ACTIVO PARA ESTOS INDICADORES.</b><br/>
                                        </td>                                                
                                    </tr>
                                    <tr>
                                        <td><c:out value="${endosoActual.usrEndoso}"/><br/></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <c:out value="${endosoActual.fecEndoso}"/>&nbsp;&nbsp;&nbsp;
                                            <a href="consultar_endosos.jsp?codActividadEndoso=<c:out value="${param.codActividadEnd}"/>&fechaKpi=<c:out value="${fecha.fechaKpi}"/>">
                                            Ver detalles</a>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <jsp:useBean id="invalidar" class="com.cerrejoncoal.sid.controladores.InvalidarEndosos"/>
                            <c:set target="${invalidar}" property="conexion" value="${conexion}"/>
                            <c:set target="${invalidar}" property="codEndosoInvalidar" value="${endosoActual.codEndoso}"/>
                            
                            <c:choose>
                                <c:when test="${invalidar.numEndososInvalidados > 0}">
                                    <div class="msj_endosado">
                                        <table  width="100%" class="msj_endoso">
                                            <tr>
                                                <td valign="top" height="20px">
                                                    <b>SE HA INVALIDADO CORRECTAMENTE EL ENDOSO.</b>
                                                </td>
                                            </tr>
                                        </table>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="msj_alert">
                                        <table border="0" cellspacing="0" cellpadding="2">
                                            <tr>
                                                <td>
                                                    <b>NO FUE POSIBLE INVALIDAR EL ENDOSO.</b><br/>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>ERROR : <br/><c:out value="${invalidar.msjError}"/></td>
                                            </tr>
                                        </table>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </c:otherwise>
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