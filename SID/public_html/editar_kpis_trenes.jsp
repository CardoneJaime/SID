<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - KPIs de Trenes</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />
    
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    <script src="js/SpryValidationCheckbox.js" type="text/javascript"></script>
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script>

    <script type="text/javascript">
        function validarTrenes(){
            if(!valTren.validate()){
                var obj = document.getElementById("avisoError");
                obj.innerHTML = "Debe ingresar un código de tren válido. Ej: T10C1154";
                obj.style.display = "block";
                return false;
            }
            
            if(!valVagones.validate()){
                var obj = document.getElementById("avisoError");
                obj.innerHTML = "Debe ingresar un número de vagones válido. Ej: 90";
                obj.style.display = "block";
                return false;
            }
            
            if(!valTons.validate()){
                var obj = document.getElementById("avisoError");
                obj.innerHTML = "Debe ingresar un número de toneladas válido. Ej: 9630";
                obj.style.display = "block";
                return false;
            }
            
            var tren = document.getElementById("codTren").value;
            var vagones = document.getElementById("vagones").value;
            return confirm("Está seguro de agregar el tren " + tren + " con " + vagones + " vagones ?.");
        }
        function ocultarAvisoError(){
            document.getElementById("avisoError").style.display = "none";
        }
    </script>
        
  </head>

  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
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
    <c:set target="${endosos}" property="codActividadBusqueda" value="10"/>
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
                            <jsp:useBean id="kpisTrenes" class="com.cerrejoncoal.sid.controladores.ConsultarKpiTrenes" scope="page" />
                            <c:set target="${kpisTrenes}" property="conexion" value="${conexion}"/>
                            <c:set var="auxKpis" value="${kpisTrenes.kpisTrenes}" />
                            <table  border="0" width="100%" cellpadding="0" cellspacing="0">
                                <tr>
                                    <td width="380px" valign="top">
                                        <c:choose>
                                            <c:when test="${kpisTrenes.numKpisConsultados>0}">
                                                <form id="frmEdicion" action="set_editar_kpis_trenes.jsp" method="post">
                                                    <div class="titulo1">DATOS DEL DIA</div>
                                                    <span class="info_small">Ingrese el n&uacute;mero de trenes, vagones y tons adicionales</span><br/><br/>
                                                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                                                        <c:forEach var="aux" items="${auxKpis}">
                                                            <c:set var="claseVal" value=""/>
                                                            <c:choose>
                                                                <c:when test="${aux.indValidacion=='N'}">
                                                                    <c:set var="claseVal" value=""/>
                                                                </c:when>
                                                                <c:when test="${aux.valor<aux.valorMin}">
                                                                    <c:set var="claseVal" value="val_inferior"/>
                                                                </c:when>
                                                                <c:when test="${aux.valor>aux.valorMax}">
                                                                    <c:set var="claseVal" value="val_superior"/>
                                                                </c:when>
                                                            </c:choose>
                                                            <c:choose>
                                                            <c:when test="${aux.formato=='#,##0'}">
                                                                <c:set var="auxFmt" value="0"/>
                                                            </c:when>
                                                            <c:when test="${aux.formato=='#,##0.00'}">
                                                                <c:set var="auxFmt" value="##0.00"/>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <c:set var="auxFmt" value="${aux.formato}"/>
                                                            </c:otherwise>
                                                        </c:choose>
                                                        <tr>
                                                            <th width="170px" align="left"><c:out value="${aux.desKpi}"/></th>
                                                            <td width="80px" align="right" class="<c:out value="${claseVal}"/>">
                                                                <fmt:formatNumber type="number" value="${aux.valor}" pattern="${aux.formato}" />
                                                            </td>
                                                            <td width="80px" align="center">
                                                                <input type="hidden" id="actual_kpi_<c:out value="${aux.idKpi}"/>" name="actual_kpi_<c:out value="${aux.idKpi}"/>" 
                                                                       value="<fmt:formatNumber type="number" value="${aux.valor}" pattern="${auxFmt}" />"/>
                                                                <input type="hidden" id="des_kpi_<c:out value="${aux.idKpi}"/>" name="des_kpi_<c:out value="${aux.idKpi}"/>" 
                                                                       value="<c:out value="${aux.desKpi}"/>"/>
                                                                <input type="text" id="kpi_<c:out value="${aux.idKpi}"/>" name="kpi_<c:out value="${aux.idKpi}"/>" 
                                                                       class="tabla_kpi_text_r" value=""/>
                                                                
                                                                <script type="text/javascript">
                                                                    var validador = new Spry.Widget.ValidationTextField("kpi_<c:out value="${aux.idKpi}"/>", "real", {useCharacterMasking:false, validateOn:["blur"]});
                                                                </script>
                                                            </td>              
                                                        </tr>
                                                        </c:forEach>
                                                    </table>
                                                    <div class="textfieldRequiredMsg">Debe asignar un valor a todos los indicadores</div>
                                                    <div class="textfieldInvalidFormatMsg">Debe ingresar valores num&eacute;ricos</div>
                                                    <br/>
                                                    <table border="0" id="valJustificacion">
                                                        <tr><td><label><b>JUSTIFICACION:</b></label></td></tr>
                                                        <tr>
                                                            <td >
                                                                <textarea id="justificacion" name="justificacion" onclick="valJustificacion.reset();"
                                                                          cols="40" rows="3" style="width:340px"></textarea>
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
                                        <c:set var="auxTrenes" value="${kpisTrenes.trenes}" />
                                        <div class="titulo1">TRENES DESPACHADOS</div>
                                        <span class="info_small">Ingrese los trenes adicionales al final de la tabla</span>
                                        <c:choose>
                                            <c:when test="${kpisTrenes.numTrenesConsultados>0}">
                                                <form id="frmTrenes" action="set_nuevo_tren.jsp" method="post" onsubmit="return validarTrenes()">
                                                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun">
                                                        <tr>
                                                            <th width="110px" align="center">COD TREN</th>
                                                            <th width="110px" align="center">No. DE VAGONES</th>
                                                            <th width="110px" align="center">TONS</th>
                                                        </tr>
                                                        <c:set var="indSecuencia" value="S"/>
                                                        <c:forEach var="aux" items="${auxTrenes}">
                                                            <c:set var="claseSec" value=""/>
                                                            <c:if test="${aux.indSecuencia=='N'}">
                                                                <c:set var="claseSec" value="val_inferior"/>
                                                                <c:set var="indSecuencia" value="N"/>
                                                            </c:if>
                                                            <tr>
                                                                <td align="center" class="<c:out value="${claseSec}"/>">
                                                                    <c:out value="${aux.codTren}"/>
                                                                </td>
                                                                <td align="center"><fmt:formatNumber type="number" value="${aux.vagones}" pattern="#,##0" /></td>
                                                                <td align="center"><fmt:formatNumber type="number" value="${aux.toneladas}" pattern="#,##0" /></td>
                                                            </tr>
                                                        </c:forEach>
                                                        <tr>
                                                            <td align="center">
                                                                <input type="text" id="codTren" name="codTren" class="tabla_kpi_text_c" onblur="valTren.reset();ocultarAvisoError();"/>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="vagones" name="vagones" class="tabla_kpi_text_c" onblur="valVagones.reset();ocultarAvisoError();"/>
                                                            </td>
                                                            <td align="center">
                                                                <input type="text" id="toneladas" name="toneladas" class="tabla_kpi_text_c" onblur="valTons.reset();ocultarAvisoError();"/>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                    <script type="text/javascript">
                                                        var valTren = new Spry.Widget.ValidationTextField("codTren","custom", {useCharacterMasking:false, pattern:"T00C0000",validateOn:["submit"]});
                                                    </script>
                                                    <script type="text/javascript">
                                                        var valVagones = new Spry.Widget.ValidationTextField("vagones","real", {useCharacterMasking:false, validateOn:["submit"]});
                                                    </script>
                                                    <script type="text/javascript">
                                                        var valTons = new Spry.Widget.ValidationTextField("toneladas","real", {useCharacterMasking:false, validateOn:["submit"]});
                                                    </script>
                                                    <div class="spacer1" style="text-align:center;padding-top:4px">
                                                        <span id="avisoError" class="aviso_error" style="display:none;">
                                                             Error
                                                         </span>
                                                     </div>
                                                    <c:if test="${indSecuencia=='N'}">
                                                        <div style="width:100%;text-align:center;">
                                                            <br/>
                                                             <img src="img/alert2.png" alt="Alert" align="top">
                                                             Existen trenes que no cumplen con la secuencia.
                                                         </div>
                                                    </c:if>
                                                    <br/>
                                                    <div style="width:100%;text-align:center;"><input type="submit" value="Agregar tren" class="boton"/></div>
                                                </form>
                                            </c:when>
                                            <c:otherwise>
                                                <div>AUN NO HAY DATOS DISPONIBLES</div>
                                            </c:otherwise>
                                        </c:choose>
                                        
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