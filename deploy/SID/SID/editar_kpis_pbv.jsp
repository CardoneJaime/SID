<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - KPIs de Puerto Bolivar</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />
    
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    <script src="js/SpryValidationCheckbox.js" type="text/javascript"></script>
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script>

    <script type="text/javascript">
        function validar(){
            if(validador.validate()&&valJustificacion.validate()){
                return confirm("Está seguro de editar estos indicadores ?.");
            }
            return false;
        }
    </script>
        
  </head>

  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="1" />
    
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
    
    <c:set target="${endosos}" property="conexion" value="${conexion}"/>
    <c:set target="${endosos}" property="codActividadBusqueda" value="${param.codActividad}"/>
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
        <table border="0" cellpadding="0" cellspacing="0" width="100%" >
            <tr>
                <td>
                    <c:out value="${menu.htmlMenu}" escapeXml="false"/>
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
                        <c:when test="${not empty endosoActual}">
                            <div class="msj_alert">
                                <table border="0" cellspacing="0" cellpadding="2">
                                    <tr>
                                        <td valign="middle">
                                            <b>No esposible iniciar la edici&oacute;n. Existe un endoso activo para estos indicadores.</b><br/>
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
                        </c:when>
                        <c:otherwise>
                            <jsp:useBean id="kpisPbv" class="com.cerrejoncoal.sid.controladores.ConsultarKpiPbv" scope="page" />
                            <c:set target="${kpisPbv}" property="conexion" value="${conexion}"/>
                            <c:set var="auxKpis" value="${kpisPbv.kpisPbv}" />
                            <table  border="0" width="100%" cellpadding="0" cellspacing="0">
                                <tr>
                                    <td width="700px" valign="top">
                                        <c:choose>
                                            <c:when test="${kpisPbv.numKpisConsultados>0}">
                                                <form id="frmEdicion" action="set_editar_kpis_pbv.jsp" method="post">
                                                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                                                        <tr>
                                                            <td colspan="2"><div class="titulo1">INDICADORES</div></td>
                                                            <th align="right" width="130px">D&iacute;a</th>
                                                            <th align="right" width="130px">Mes</th>
                                                            <th align="right" width="130px">A&ntilde;o</th>
                                                        </tr>
                                                        <c:forEach var="aux" items="${auxKpis}">
                                                            <c:if test="${aux.idKpi!=17}">
                                                                <tr>
                                                                    <th width="200px" align="left"><c:out value="${aux.desKpi}"/></th>
                                                                    <th width="50px" align="center"><c:out value="${aux.und}"/></th>
                                                                    <td nowrap="nowrap" align="right" class="<c:out value="${claseVal}"/>">
                                                                        <input type="text" id="kpi_<c:out value="${aux.idKpi}"/>" name="kpi_<c:out value="${aux.idKpi}"/>" 
                                                                               class="tabla_kpi_text_r" value="<c:out value="${aux.valor}"/>"/>
                                                                    </td>
                                                                    <td nowrap="nowrap" align="right" class="<c:out value="${claseVal}"/>">
                                                                        <input type="text" id="kpi_<c:out value="${aux.idKpiMes}"/>" name="kpi_<c:out value="${aux.idKpiMes}"/>" 
                                                                               class="tabla_kpi_text_r" value="<c:out value="${aux.valorMes}"/>"/>
                                                                    </td>
                                                                    <td nowrap="nowrap" align="right" class="<c:out value="${claseVal}"/>">
                                                                        <input type="text" id="kpi_<c:out value="${aux.idKpiYear}"/>" name="kpi_<c:out value="${aux.idKpiYear}"/>" 
                                                                               class="tabla_kpi_text_r" value="<c:out value="${aux.valorYear}"/>"/>
                                                                        
                                                                        <input type="hidden" id='des_kpi_<c:out value="${aux.idKpi}"/>'
                                                                               name='des_kpi_<c:out value="${aux.idKpi}"/>' value='<c:out value="${aux.desKpi}"/>'/>
                                                                        <input type="hidden" id='kpi_<c:out value="${aux.idKpi}"/>'
                                                                                   name='kpi_<c:out value="${aux.idKpi}"/>' value='<c:out value="${aux.valor}"/>'/>
                                                                        <c:if test="${not empty aux.idKpiMes}">
                                                                            <input type="hidden" id='des_kpi_<c:out value="${aux.idKpiMes}"/>'
                                                                                   name='des_kpi_<c:out value="${aux.idKpiMes}"/>' value='<c:out value="${aux.desKpiMes}"/>'/>
                                                                            <input type="hidden" id='kpi_<c:out value="${aux.idKpiMes}"/>'
                                                                                   name='kpi_<c:out value="${aux.idKpiMes}"/>' value='<c:out value="${aux.valorMes}"/>'/>
                                                                        </c:if>
                                                                        <c:if test="${not empty aux.idKpiYear}">
                                                                            <input type="hidden" id='des_kpi_<c:out value="${aux.idKpiYear}"/>'
                                                                                   name='des_kpi_<c:out value="${aux.idKpiYear}"/>' value='<c:out value="${aux.desKpiYear}"/>'/>
                                                                            <input type="hidden" id='kpi_<c:out value="${aux.idKpiYear}"/>'
                                                                                   name='kpi_<c:out value="${aux.idKpiYear}"/>' value='<c:out value="${aux.valorYear}"/>'/>
                                                                        </c:if>
                                                                    </td>                                         
                                                                </tr>
                                                            </c:if>
                                                        </c:forEach>
                                                    </table>
                                                    
                                                    <div class="textfieldRequiredMsg">Debe asignar un valor a todos los indicadores</div>
                                                    <div class="textfieldInvalidFormatMsg">Debe ingresar valores num&eacute;ricos</div>
                                                    <br/>
                                                    <table border="0" id="valJustificacion">
                                                        <tr><td><label><b>JUSTIFICACION:</b> </label></td></tr>
                                                        <tr>
                                                            <td >
                                                                <textarea id="justificacion" name="justificacion" onclick="valJustificacion.reset();"
                                                                          cols="44" rows="3" style="width:370px"></textarea>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td class="spacer1" align="center">
                                                                <div class="textareaRequiredMsg" style="width:250px;">Debe ingresar una justificaci&oacute;n</div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center"><input type="submit" value="Actualizar" class="boton"/></td>
                                                        </tr>
                                                    </table>
                                                    <script type="text/javascript">
                                                        var valJustificacion = new Spry.Widget.ValidationTextarea("valJustificacion", {isRequired:true});
                                                    </script>
                                                </form>
                                            </c:when>
                                            <c:otherwise>
                                                <div style="height:70px">AUN NO HAY DATOS DISPONIBLES</div>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td valign="top">
                                        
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
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>