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
    
    <c:set target="${endosos}" property="codActividadBusqueda" value="${param.codActividad}"/>
    <c:set var="endosoActual" value="${endosos.endosoActividad}"/>
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
        
    <c:if test="${empty endosoActual}">
        <jsp:useBean id="nuevoEndoso" class="com.cerrejoncoal.sid.beans.EndosoBean" />
        <jsp:useBean id="insertar" class="com.cerrejoncoal.sid.controladores.InsertarEndoso" />
        <c:set target="${insertar}" property="conexion" value="${conexion}"/>
        
        <c:set target="${nuevoEndoso}" property="codEndoso" value="${insertar.ultimoCodEndoso + 1}" />
        <c:set target="${nuevoEndoso}" property="codActividad" value="${param.codActividad}" />
        <c:set target="${nuevoEndoso}" property="comentarios" value="${param.observaciones}" />
        <c:set target="${nuevoEndoso}" property="indValido" value="S" />
        <c:set target="${nuevoEndoso}" property="usrEndoso" value="${sessionScope.usuario}"/>
        
        <c:set target="${insertar}" property="nuevoEndoso" value="${nuevoEndoso}" />
        
        <c:if test="${insertar.numEndososInsertados > 0}">
            <jsp:useBean id="adminParam" class="com.cerrejoncoal.sid.controladores.AdminParametros" />
            <c:set target="${adminParam}" property="request" value="<%=request%>" />
            <c:set target="${adminParam}" property="codEndoso" value="${nuevoEndoso.codEndoso}" />
            
            <c:set target="${insertar}" property="nuevosDetallesEndoso" value="${adminParam.detallesEndoso}" />
        </c:if>
    </c:if>
            
   <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    
    <div class="cab_marco">
        <table>
            <tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr>
        </table>
    </div>
    <div class="marco_principal">
        <table border="0" cellpadding="0" cellspacing="0" width="100%" >
            <tr>
                <td>
                    <c:out value="${menu.htmlMenu}" escapeXml="false"/>
                    <c:set target="${conexion}" property="cerrarConexion" value="true" />
                </td>
            </tr>
            <tr><td class="spacer1"></td></tr>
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
            <tr><td class="spacer1"></td></tr>
            <tr>
                <td>
                    <c:choose>
                        <c:when test="${empty endosoActual}">
                            <c:choose>
                                <c:when test="${insertar.numEndososInsertados > 0}">
                                    <div class="msj_endosado">
                                        <table border="0" cellspacing="0" cellpadding="2">
                                            <tr>
                                                <td height="30px" valign="middle">
                                                    <b>SE HA REGISTRADO CORRECTAMENTE EL ENDOSO DE INDICADORES DE  
                                                    <c:out value="${param.desActividad}"/></b><br/>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="left">
                                                    Realizado por: <c:out value="${nuevoEndoso.usrEndoso}"/>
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
                                                    NO FUE PROSIBLE REGISTRAR EL ENDOSO <br/>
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
                        <c:otherwise>
                            <div class="msj_alert">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td valign="middle">
                                            <b>NO ES POSIBLE REGISTRAR EL ENDOSO. YA EXISTE UN ENDOSO PARA ESTOS INDICADORES.</b><br/>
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
                            </div>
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