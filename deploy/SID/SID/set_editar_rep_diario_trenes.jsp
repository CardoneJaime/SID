<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Editar Datos Reporte Diario de Trenes</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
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
    
    <jsp:useBean id="consultarTrenes" class="com.cerrejoncoal.sid.controladores.infoDiarioTrenes.ConsultarInfoTrenes"/>
    <c:set target="${consultarTrenes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarTrenes}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <c:choose>
        <c:when test="${param.ind_tren_agua == 'S'}">
            <c:set var="trenesAgua" value="${consultarTrenes.infoTrenesAgua}"/>
        </c:when>
        <c:otherwise>
            <c:set var="trenesTrabajo" value="${consultarTrenes.infoTrenesTrabajo}"/>
        </c:otherwise>
    </c:choose>
    
    <jsp:useBean id="insertarDatosTrenes" class="com.cerrejoncoal.sid.controladores.infoDiarioTrenes.InsertarInfoTrenes"/>
    <c:set target="${insertarDatosTrenes}" property="conexion" value="${conexion}"/>
    <c:set target="${insertarDatosTrenes}" property="nuevoFecha" value="${param.fechaReporte}"/>
    <c:set target="${insertarDatosTrenes}" property="usrDigitador" value="${sessionScope.usuario}"/>
    
    <jsp:useBean id="editarTrenes" class="com.cerrejoncoal.sid.controladores.infoDiarioTrenes.EditarInfoTrenes"/>
    <c:set target="${editarTrenes}" property="conexion" value="${conexion}"/>
    <c:set target="${editarTrenes}" property="fechaEdicion" value="${param.fechaReporte}"/>
    <c:set target="${editarTrenes}" property="usrEdicion" value="${sessionScope.usuario}"/>
    
    <c:set var="count" value="0"/>
    <c:set var="auxMsj" value=""/>
    
    <c:choose>
        <c:when test="${param.ind_tren_agua == 'S'}">
            <c:if test="${(trenesAgua.aguaComunidad != param.agua_comunidad)&&(not empty param.agua_comunidad)}">
                <c:choose>
                    <c:when test="${empty trenesAgua.aguaComunidad}">
                        <c:set target="${insertarDatosTrenes}" property="nuevoValor" value="${param.agua_comunidad}"/>
                        <c:set target="${insertarDatosTrenes}" property="nuevoNumTrenes" value="${param.trenes}"/>
                        <c:set target="${insertarDatosTrenes}" property="nuevoCodCarga" value="6"/>
                        <c:set target="${insertarDatosTrenes}" property="insertarDatosTrenesAgua" value="true"/>
                        <c:set var="count" value="${count + insertarDatosTrenes.numInsertados}"/>
                        <c:if test="${insertarDatosTrenes.numInsertados > 0}">
                            <c:set var="auxMsj" value="${auxMsj}Agua Comunidad (${param.agua_comunidad})<br/>"/>
                        </c:if>
                    </c:when>
                    <c:otherwise>
                        <c:set target="${editarTrenes}" property="numTrenes" value="${param.trenes}"/>
                        <c:set target="${editarTrenes}" property="nuevoValor" value="${param.agua_comunidad}"/>
                        <c:set target="${editarTrenes}" property="codCargaEdicion" value="6"/>
                        <c:set target="${editarTrenes}" property="editarTrenesAgua" value="true"/>
                        <c:set var="count" value="${count + editarTrenes.numEditados}"/>
                        <c:if test="${editarTrenes.numEditados > 0}">
                            <c:set var="auxMsj" value="${auxMsj}Agua Comunidad (${param.agua_comunidad})<br/>"/>
                        </c:if>
                    </c:otherwise>
                </c:choose>
            </c:if>
        </c:when>
        <c:otherwise>
            <c:if test="${(trenesTrabajo.trenes != param.trenes)&&(not empty trenesTrabajo.trenes)}">
                <c:set target="${editarTrenes}" property="nuevoValor" value="${param.trenes}"/>
                <c:set target="${editarTrenes}" property="codCargaEdicion" value="0"/>
                
                <c:set target="${editarTrenes}" property="editarTrenesTrabajo" value="true"/>
                <c:set var="count" value="${editarTrenes.numEditados}"/>
                <c:if test="${editarTrenes.numEditados > 0}">
                    <c:set var="auxMsj" value="Trenes (${param.trenes})<br/>"/>
                </c:if>
            </c:if>
            
            <c:if test="${(trenesTrabajo.balasto != param.balasto)&&(not empty param.balasto)}">
                <c:choose>
                    <c:when test="${empty trenesTrabajo.balasto}">
                        <c:set target="${insertarDatosTrenes}" property="nuevoValor" value="${param.balasto}"/>
                        <c:set target="${insertarDatosTrenes}" property="nuevoNumTrenes" value="${param.trenes}"/>
                        <c:set target="${insertarDatosTrenes}" property="nuevoCodCarga" value="25"/>
                        <c:set target="${insertarDatosTrenes}" property="insertarDatosTrenes" value="true"/>
                        <c:set var="count" value="${count + insertarDatosTrenes.numInsertados}"/>
                        <c:if test="${insertarDatosTrenes.numInsertados > 0}">
                            <c:set var="auxMsj" value="${auxMsj}Balasto (${param.balasto})<br/>"/>
                        </c:if>
                    </c:when>
                    <c:otherwise>
                        <c:set target="${editarTrenes}" property="nuevoValor" value="${param.balasto}"/>
                        <c:set target="${editarTrenes}" property="codCargaEdicion" value="25"/>
                        <c:set target="${editarTrenes}" property="editarTrenesTrabajo" value="true"/>
                        <c:set var="count" value="${count + editarTrenes.numEditados}"/>
                        <c:if test="${editarTrenes.numEditados > 0}">
                            <c:set var="auxMsj" value="${auxMsj}Balasto (${param.balasto})<br/>"/>
                        </c:if>
                    </c:otherwise>
                </c:choose>
            </c:if>
            
            <c:if test="${(trenesTrabajo.aguaComunidad != param.agua_comunidad)&&(not empty param.agua_comunidad)}">
                <c:choose>
                    <c:when test="${empty trenesTrabajo.aguaComunidad}">
                        <c:set target="${insertarDatosTrenes}" property="nuevoValor" value="${param.agua_comunidad}"/>
                        <c:set target="${insertarDatosTrenes}" property="nuevoNumTrenes" value="${param.trenes}"/>
                        <c:set target="${insertarDatosTrenes}" property="nuevoCodCarga" value="6"/>
                        <c:set target="${insertarDatosTrenes}" property="insertarDatosTrenes" value="true"/>
                        <c:set var="count" value="${count + insertarDatosTrenes.numInsertados}"/>
                        <c:if test="${insertarDatosTrenes.numInsertados > 0}">
                            <c:set var="auxMsj" value="${auxMsj}Agua Comunidad (${param.agua_comunidad})<br/>"/>
                        </c:if>
                    </c:when>
                    <c:otherwise>
                        <c:set target="${editarTrenes}" property="nuevoValor" value="${param.agua_comunidad}"/>
                        <c:set target="${editarTrenes}" property="codCargaEdicion" value="6"/>
                        <c:set target="${editarTrenes}" property="editarTrenesTrabajo" value="true"/>
                        <c:set var="count" value="${count + editarTrenes.numEditados}"/>
                        <c:if test="${editarTrenes.numEditados > 0}">
                            <c:set var="auxMsj" value="${auxMsj}Agua Comunidad (${param.agua_comunidad})<br/>"/>
                        </c:if>
                    </c:otherwise>
                </c:choose>
            </c:if>
            
            <c:if test="${(trenesTrabajo.otros != param.otros)&&(not empty param.otros)}">
                <c:choose>
                    <c:when test="${empty trenesTrabajo.otros}">
                        <c:set target="${insertarDatosTrenes}" property="nuevoValor" value="${param.otros}"/>
                        <c:set target="${insertarDatosTrenes}" property="nuevoNumTrenes" value="${param.trenes}"/>
                        <c:set target="${insertarDatosTrenes}" property="nuevoCodCarga" value="30"/>
                        <c:set target="${insertarDatosTrenes}" property="insertarDatosTrenes" value="true"/>
                        <c:set var="count" value="${count + insertarDatosTrenes.numInsertados}"/>
                        <c:if test="${insertarDatosTrenes.numInsertados > 0}">
                            <c:set var="auxMsj" value="${auxMsj}Otros (${param.otros})<br/>"/>
                        </c:if>
                    </c:when>
                    <c:otherwise>
                        <c:set target="${editarTrenes}" property="nuevoValor" value="${param.otros}"/>
                        <c:set target="${editarTrenes}" property="codCargaEdicion" value="30"/>
                        <c:set target="${editarTrenes}" property="editarTrenesTrabajo" value="true"/>
                        <c:set var="count" value="${count + editarTrenes.numEditados}"/>
                        <c:if test="${editarTrenes.numEditados > 0}">
                            <c:set var="auxMsj" value="${auxMsj}Otros (${param.otros})<br/>"/>
                        </c:if>
                    </c:otherwise>
                </c:choose>
            </c:if>
            
            <c:if test="${(trenesTrabajo.diesel != param.diesel)&&(not empty param.diesel)}">
                <c:choose>
                    <c:when test="${empty trenesTrabajo.diesel}">
                        <c:set target="${insertarDatosTrenes}" property="nuevoValor" value="${param.diesel}"/>
                        <c:set target="${insertarDatosTrenes}" property="nuevoNumTrenes" value="0"/>
                        <c:set target="${insertarDatosTrenes}" property="nuevoCodCarga" value="10"/>
                        <c:set target="${insertarDatosTrenes}" property="insertarDatosTrenes" value="true"/>
                        <c:set var="count" value="${count + insertarDatosTrenes.numInsertados}"/>
                        <c:if test="${insertarDatosTrenes.numInsertados > 0}">
                            <c:set var="auxMsj" value="${auxMsj}Diesel (${param.diesel})<br/>"/>
                        </c:if>
                    </c:when>
                    <c:otherwise>
                        <c:set target="${editarTrenes}" property="nuevoValor" value="${param.diesel}"/>
                        <c:set target="${editarTrenes}" property="codCargaEdicion" value="10"/>
                        <c:set target="${editarTrenes}" property="editarTrenesTrabajo" value="true"/>
                        <c:set var="count" value="${count + editarTrenes.numEditados}"/>
                        <c:if test="${editarTrenes.numEditados > 0}">
                            <c:set var="auxMsj" value="${auxMsj}Diesel (${param.diesel})<br/>"/>
                        </c:if>
                    </c:otherwise>
                </c:choose>
            </c:if>
        </c:otherwise>
    </c:choose>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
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
            <tr><td class="spacer1"></td></tr>
        </table>
        
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr><td class="spacer1_5" colspan="2"></td></tr>
            <tr>
                <td>
                    <c:choose>
                        <c:when test="${count > 0}">
                            <div class="msj_endosado">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td height="30px" valign="middle">
                                            <b>SE HAN ACTUALIZADO LOS SIGUIENTES DATOS: </b>
                                        </td>
                                     </tr>
                                     <tr>
                                        <td height="30px" valign="middle">
                                            <c:out value="${auxMsj}" escapeXml="false"/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="rep_diario_trenes.jsp">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a datos trenes
                                            </a>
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
                                            <b>NO SE REALIZARON ACTUALIZACIONES EN LOS DATOS DE TRENES</b>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="bottom" height="20px">
                                            <a href="rep_diario_trenes.jsp">
                                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a datos trenes
                                            </a>
                                        </td>
                                    </tr>
                                    <c:if test="${(not empty editarTrenes.msjError)&&(editarTrenes.msjError!='')}">
                                        <tr>
                                            <td>ERROR : <br/><c:out value="${editarTrenes.msjError}"/></td>
                                        </tr>
                                    </c:if>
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