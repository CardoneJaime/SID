<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Invalidar Endosos</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />

    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script>
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script>
    
    <script type="text/javascript">
        function validar(usuario){
            if(valJustificacion.validate()){
                return confirm("Está seguro de invalidar el endoso de "+usuario+"?");
            }
            return false;
        }
    </script>    
  </head>

  <body onload="">
    <c:if test="${(empty param.codActividadEnd)}">
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="NO_ACTIVIDAD"/>
        </c:redirect>
    </c:if>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="3" />
    
    <c:if test="${empty sessionScope.usuario}"> <c:set  target="${conexion}" property="cerrarConexion" value="true" /> <c:redirect url="msj.jsp"> <c:param name="caso" value="NO_IDENTIFICADO"/> </c:redirect> </c:if> <c:if test="${sesion.usuarioActividad == false}">
        <c:set  target="${conexion}" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="NO_AUTORIZADO"/>
        </c:redirect>
    </c:if>
    
    <c:if test="${sesion.actividadActiva == false}">
        <c:set  target="${conexion}" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="ACT_INACTIVA"/>
        </c:redirect>
    </c:if>
    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    
    <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
    <c:set target="${endosos}" property="conexion" value="${conexion}"/>
    <c:set target="${endosos}" property="codActividadBusqueda" value="${param.codActividadEnd}"/>
    <c:set var="endosoActual" value="${endosos.endosoActividad}"/>
    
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
                            <table  width="100%" class="msj_alert">
                                <tr>
                                    <td>
                                        <b>NO SE ENCONTRO UN ENDOSO ACTIVO PARA ESTOS INDICADORES.</b>
                                    </td>
                                </tr>
                            </table>
                        </c:when>
                        <c:otherwise>
                            <table id="infoKpi" class="msj_info" width="100%" cellpadding="2">
                                <tr>
                                    <td>
                                        <b>ACTIVIDAD: </b><c:out value="${endosoActual.desActividad}"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>FECHA KPI: </b><c:out value="${endosoActual.fecKpi}"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td><b>ENDOSADO POR: </b> <c:out value="${endosoActual.usrEndoso}"/><br/></td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>FECHA DE ENDOSO: </b> <c:out value="${endosoActual.fecEndoso}"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <a href="consultar_endosos.jsp?codActividadEndoso=<c:out value="${param.codActividadEnd}"/>&fechaKpi=<c:out value="${endosoActual.fecKpi}"/>">
                                           Ver detalles</a>
                                    </td>
                                </tr>
                            </table>
                            <form id="frm_end" name="frm_end" method="post" action="set_inv_endoso.jsp" 
                                  onsubmit="return validar('<c:out value="${endosoActual.usrEndoso}"/>');"> 
                                <table border="0" cellpadding="0" cellspacing="0">
                                    <tr>
                                        <td id="valJustificacion" align="left">
                                            <br/>
                                            <label><b>JUSTIFICACION:</b> </label> <br/>
                                            <textarea id="justificacion" name="justificacion" 
                                                        onclick="valJustificacion.reset();"
                                                        cols="40" rows="3" style="width:340px"></textarea>
                                            
                                            <div class="spacer1">
                                                <span class="textareaRequiredMsg">
                                                    Debe ingresar una justificaci&oacute;n
                                                </span>
                                            </div>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <input type="hidden" id="codActividadEnd" name="codActividadEnd" value="<c:out value = "${param.codActividadEnd}"/>" />
                                            <input type="submit" id="invalidar" value="Invalidar Endoso" 
                                                   class="boton" style="width:120px"/>
                                        </td>
                                    </tr>
                                </table>
                                <script type="text/javascript">
                                    var valJustificacion = new Spry.Widget.ValidationTextarea("valJustificacion", {isRequired:true});
                                </script>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>