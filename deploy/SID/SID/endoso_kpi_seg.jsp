<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Endoso Kpis de Seguridad</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationCheckbox.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />
    
    <script src="js/SpryValidationCheckbox.js" type="text/javascript"></script> 
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script> 
    <script src="js/endosos.js" type="text/javascript"></script>
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script type="text/javascript">
        function confirmarIncidentes(){
            var n = document.getElementById("numKpisConsultados").value;
            if(n>0){
                if (validador.validate()){
                    return confirm("Está seguro de endosar estos indicadores?  \n\n No es posible desahacer esta operación.");
                }
            }else{
                return confirm("Está seguro de endosar estos indicadores?  \n\n No es posible desahacer esta operación.");
            }
            return false;
        }
    </script> 
  </head>

  <body onload="iniciarConteo()">
   
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="50" />
    
    <c:if test="${empty sessionScope.usuario}"> <c:set  target="${conexion}" property="cerrarConexion" value="true" /> <c:redirect url="msj.jsp"> <c:param name="caso" value="NO_IDENTIFICADO"/> </c:redirect> </c:if> <c:if test="${sesion.usuarioActividad == false}">
        <jsp:setProperty name="conexion" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="NO_AUTORIZADO"/>
        </c:redirect>
    </c:if>
    
    <c:if test="${sesion.actividadActiva == false}">
        <jsp:setProperty name="conexion" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="ACT_INACTIVA"/>
        </c:redirect>
    </c:if>
    
    <c:set target="${endosos}" property="conexion" value="${conexion}"/>
    <c:set target="${endosos}" property="codActividadBusqueda" value="50"/>
    <c:set var="endosoActual" value="${endosos.endosoActividad}"/>
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    
    <div class="cab_marco">
        <table>
            <tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr>
        </table>
    </div>
    <div class="marco_principal">
        <form id="frmEndoso" action="set_nuevo_endoso.jsp" method="post" onsubmit="return confirmarIncidentes()">
            <table border="0" cellpadding="0" cellspacing="0" width="100%"  id="tblKpis">
                <tr>
                    <td>
                        <c:out value="${menu.htmlMenu}" escapeXml="false"/>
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
                        <jsp:useBean id="incidentes" class="com.cerrejoncoal.sid.controladores.ConsultarIncidentesSeguridad" scope="page" />
                        <c:set target="${incidentes}" property="conexion" value="${conexion}"/>
                        <c:set var="auxIncidentes" value="${incidentes.incidentes}" />
                        
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            
                            <tr>
                                <td valign="top">
                                    <c:choose>
                                        <c:when test="${not empty endosoActual}">
                                            <table id="infoKpi" class="msj_endosado" width="100%" cellpadding="2">
                                                <tr>
                                                    <td valign="top" height="20px">
                                                        <b>INCIDENTES ENDOSADOS</b>
                                                    </td>                                                
                                                </tr>
                                                <tr>
                                                    <td><c:out value="${endosoActual.usrEndoso}"/><br/></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <c:out value="${endosoActual.fecEndoso}"/>&nbsp;&nbsp;&nbsp;
                                                        <a href="consultar_endosos.jsp?codActividadEndoso=50&fechaKpi=<c:out value="${fecha.fechaKpi}"/>">
                                                            Ver detalles</a>
                                                    </td>
                                                </tr>
                                            </table>
                                        </c:when>
                                        <c:otherwise>
                                            <jsp:useBean id="limiteEndoso" class="com.cerrejoncoal.sid.controladores.ConsultarLimitesEndoso" scope="page"/>
                                            <c:set target="${limiteEndoso}" property="codActividadBusqueda" value="${param.codActividad}"/>
                                            <c:set target="${limiteEndoso}" property="conexion" value="${conexion}"/>
                                            <c:set var="auxLimite" value="${limiteEndoso.limiteEndoso}" scope="page"/>
                                            <c:choose>
                                                <c:when test="${auxLimite.minRestantesHoy <= 10}">
                                                    <c:set var = "claseInfo" value="msj_alert"/>
                                                </c:when>
                                                <c:otherwise>
                                                    <c:set var = "claseInfo" value="msj_info"/>
                                                </c:otherwise>
                                            </c:choose>
                                            <div>
                                                <table border="0" id="infoKpi" class="<c:out value="${claseInfo}"/>">
                                                    <tr>
                                                        <td valign="top" height="20px">
                                                            <b>INCIDENTES SIN ENDOSAR</b>
                                                        </td>                                                
                                                    </tr>
                                                    <tr>
                                                        <td width="165px" valign="top">
                                                            Hora limite de endoso : <b><c:out value="${auxLimite.horaLimite}"/></b>&nbsp;
                                                        </td>
                                                        <td valign="top" id="msjTiempoFaltante">
                                                            <c:choose>
                                                                <c:when test="${auxLimite.minRestantesHoy>0}">
                                                                    (faltan <span id="minFaltantes"><c:out value="${auxLimite.minRestantesHoy}"/></span> min.)
                                                                </c:when>
                                                                <c:otherwise>
                                                                    (tiempo excedido)
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </td>
                                                    </tr>
                                                    <c:if test="${not empty auxLimite.horaExtLimite}">
                                                        <tr>
                                                            <td width="165px" valign="top">
                                                                Hora limite extendida : <b><c:out value="${auxLimite.horaExtLimite}"/></b>&nbsp;
                                                            </td>
                                                            <td valign="top" id="msjTiempoExtFaltante">
                                                                <c:choose>
                                                                    <c:when test="${auxLimite.minExtRestantesHoy>0}">
                                                                        (faltan <span id="minExtFaltantes"><c:out value="${auxLimite.minExtRestantesHoy}"/></span> min.)
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        (tiempo ext. excedido)
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                        </tr>
                                                    </c:if>
                                                </table>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                            <tr><td class="spacer1" align="left"></td></tr>
                            <tr>
                                <td valign="top">
                                    <div class="titulo1">INCIDENTES PENDIENTES</div>
                                    <c:choose>
                                        <c:when test="${incidentes.numIncidentesConsultados>0}">
                                            <table border="0" cellpadding="0" cellspacing="1" class="tabla_incidentes">
                                                <tr>
                                                    <th>#</th>
                                                    <th>CASO</th>
                                                    <th>FECHA</th>
                                                    <th>DESCRIPCION</th>
                                                    <th>TIPO</th>
                                                    <th>DEPTO</th>
                                                    <th>SUPERINT</th>
                                                    <th>EMPRESA</th>
                                                    <th>NRO. LESIONADOS</th>
                                                    <c:if test="${empty endosoActual}">
                                                        <th>REV.</th>
                                                    </c:if>
                                                </tr>
                                                <c:forEach var="aux" items="${auxIncidentes}" varStatus="i">
                                                <tr>
                                                    <td width="10px" align="center"><c:out value="${i.index+1}"/></td>
                                                    <td width="40px" align="center"><c:out value="${aux.codAccidente}"/></td>
                                                    <td width="50px" align="center"><c:out value="${aux.fecCaso}"/></td>
                                                    <td align="left"><c:out value="${aux.desAccidente}"/></td>
                                                    <td width="40px" align="center"><c:out value="${aux.tipoLesion}"/></td>
                                                    <td width="40px" align="center"><c:out value="${aux.deptoLesionado}"/></td>
                                                    <td width="80px" align="center"><c:out value="${aux.superintLesionado}"/></td>
                                                    <td width="80px" align="center"><c:out value="${aux.empresa}"/></td>
                                                    <td width="80px" align="center"><b><c:out value="${aux.nroLesionados}"/></b></td>
                                                    
                                                    <c:if test="${empty endosoActual}">
                                                        <td width="40px" align="center">
                                                            <input type="hidden" id="des_kpi_<c:out value="${aux.codAccidente}"/>" 
                                                                   name="des_kpi_<c:out value="${aux.codAccidente}"/>" value="INCIDENTE PENDIENTE"/>
                                                            <input type="hidden" id="kpi_<c:out value="${aux.codAccidente}"/>" 
                                                                   name="kpi_<c:out value="${aux.codAccidente}"/>" value="<c:out value="${aux.codAccidente}"/>"/>
                                                                   
                                                            <input type="checkbox" id="ck_<c:out value="${aux.codAccidente}"/>" 
                                                                   name="ck_<c:out value="${aux.codAccidente}"/>" title="Revisado"
                                                                   onclick="ocultarMsj()" />
                                                        </td>
                                                    </c:if>
                                                </tr>
                                                </c:forEach>
                                            </table>
                                        </c:when>
                                        <c:otherwise>
                                            <div style="height:70px">NO SE ENCONTRARON INCIDENTES PENDIENTES</div>
                                        </c:otherwise>
                                    </c:choose>                                
                                </td>
                            </tr>
                            <tr><td class="spacer1" align="left"></td></tr>
                            <tr>
                                <td>
                                    <b>OBSERVACIONES</b><br/>
                                    <span id="val_observaciones">
                                        <c:set var="r" value=""/>
                                        <c:if test="${not empty endosoActual}">
                                            <c:set var="r" value="readonly='readonly'"/>    
                                        </c:if>
                                        <textarea id="observaciones" name="observaciones" cols="63" rows="3"
                                                  <c:out value="${r}" escapeXml="false"/>
                                                  ><c:out value="${endosoActual.comentarios}"/></textarea><br/>
                                    </span>
                                    <span class="info_small2">
                                        Estas observaciones se mostrar&aacute;n en el reporte de indicadores diarios.
                                    </span>
                                    <script type="text/javascript">
                                        var val_observaciones = new Spry.Widget.ValidationTextarea("val_observaciones", {maxChars:200,isRequired:false});
                                    </script>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                
                <tr>
                    <td class="spacer2" align="center">
                        <div id="msjMinSeleccion" class="checkboxMinSelectionsMsg" style="width:200px">
                            Faltan indicadores por revisar
                        </div>
                        <div id="msjRequerido" class="checkboxRequiredMsg" style="width:350px">
                            Debe marcar como revisado todos los indicadores
                        </div>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <c:if test="${empty endosoActual}">
                            <c:if test="${(auxLimite.minRestantesHoy>0)||((auxLimite.minExtRestantesHoy>0))}">
                                    <input type="hidden" id="numKpisConsultados" name="numKpisConsultados" value="<c:out value="${incidentes.numIncidentesConsultados}"/>"/>
                                    <input type="hidden" id="codActividad" name="codActividad" value="50"/>
                                    <input type="hidden" id="codActividad" name="desActividad" value="SEGURIDAD"/>
                                    <input type="submit" id="endosar" value="Endosar Indicadores" class="boton"/>
                                    <script type="text/javascript"> 
                                        validador = new Spry.Widget.ValidationCheckbox("tblKpis", {minSelections:<c:out value="${incidentes.numIncidentesConsultados}"/>, validateOn:["submit"]});
                                    </script> 
                            </c:if>
                        </c:if>
                    </td>
                </tr>
            </table>
        </form>
    </div>
    <div class="pie_marco">    
    </div>
    <jsp:setProperty name="conexion" property="cerrarConexion" value="true" />
  </body>
</html>