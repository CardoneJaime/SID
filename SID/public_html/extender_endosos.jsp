<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Extender Tiempo L&iacute;mite de Endosos</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationSelect.css" rel="stylesheet" type="text/css" />

    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script>
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script>
    <script src="js/SpryValidationSelect.js" type="text/javascript"></script>
    
    <script type="text/javascript">
        function validar(){
            if(valJustificacion.validate()){
                var hExt = document.getElementById("hora").value;
                var mExt = document.getElementById("minutos").value;
                
                var hActual = String(document.getElementById("horaActual").value).substring(0,2);
                var mActual = String(document.getElementById("horaActual").value).substring(3,5);
                
                var horaActual = new Date(10,0,1,parseInt(hActual),parseInt(mActual),0);
                var horaExt = new Date(10,0,1,parseInt(hExt),parseInt(mExt),0);
                
                if (horaActual > horaExt){
                    alert("La hora de extensión debe ser mayor a la hora de endoso");
                    return false;
                }else{
                    return true;
                }
            }
            return false;
        }
        
        function ocultarMsj(){
            document.getElementById("msj").style.display = "none";
        }
    </script>    
  </head>

  <body onload="">
    <c:if test="${(empty param.codActividadExt)}">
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
    <c:set target="${sesion}" property="codActividadBusqueda" value="2" />
    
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
    
    <jsp:useBean id="limiteEndoso" class="com.cerrejoncoal.sid.controladores.ConsultarLimitesEndoso" scope="page"/>
    <c:set target="${limiteEndoso}" property="codActividadBusqueda" value="${param.codActividadExt}"/>
    <c:set target="${limiteEndoso}" property="conexion" value="${conexion}"/>
    <c:set var="auxLimite" value="${limiteEndoso.limiteEndoso}" scope="page"/>
    
    <jsp:useBean id="getCausas" class="com.cerrejoncoal.sid.controladores.ConsultarCausasExtEndosos" scope="page"/>
    <c:set target="${getCausas}" property="conexion" value="${conexion}"/>
    <c:set var="causas" value="${getCausas.causasExtEndoso}" scope="page"/>
    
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
                    <c:set var="auxClase" value="msj_info"/>
                    <c:if test="${auxLimite.indActExtLimite=='S'}">
                        <c:set var="auxClase" value="msj_alert"/>
                    </c:if>
                    
                    <table  width="100%" class="<c:out value="${auxClase}"/>">
                        <c:if test="${auxLimite.indActExtLimite=='S'}">
                            <tr>
                                <td>
                                    <b>YA EXITE UNA EXTENSION VIGENTE PARA ESTA ACTIVIDAD.</b>
                                </td>
                            </tr>
                        </c:if>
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
                        <c:if test="${not empty auxLimite.horaExtLimite}">
                            <tr>
                                <td>
                                    <label><b>EXTENSION ACTUAL:</b> <c:out value="${auxLimite.horaExtLimite}"/></label>
                                </td>
                            </tr>
                        </c:if>
                    </table>
                    <c:if test="${auxLimite.indActExtLimite=='N'}">
                        <div class="spacer1"></div>
                        <form id="frm_ext" name="frm_ext" method="post" action="set_ext_endoso.jsp" onsubmit="return validar();"> 
                            <table border="0" cellpadding="0" cellspacing="0">
                                <tr>
                                    <td>
                                        <table border="0" cellpadding="0" cellspacing="0">
                                            <tr>
                                                <td valign="middle" width="100px">
                                                    <label><b>EXTENDER HASTA:</b> </label>
                                                </td>
                                                <td valign="middle">
                                                     <select id="hora" name="hora" style="text-align:center;">
                                                        <option value=""></option>
                                                        <c:forEach var="i" begin="1" end="23">
                                                            <option value="<c:out value="${i}"/>">
                                                                <fmt:formatNumber type="number" value="${i}" pattern="00" />
                                                            </option>
                                                        </c:forEach>
                                                    </select>
                                                    :                                    
                                                    <select id="minutos" name="minutos" style="text-align: center;">
                                                        <option value=""></option>
                                                        <c:forEach var="i" begin="0" end="55" step="5">
                                                            <option value="<fmt:formatNumber type="number" value="${i}" pattern="00" />">
                                                                <fmt:formatNumber type="number" value="${i}" pattern="00" />
                                                            </option>
                                                        </c:forEach>
                                                    </select>
                
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                                <tr>
                                    <td id="valCausa" align="left">
                                        <br/><br/>
                                        <label><b>CAUSA:</b> </label> <br/>
                                        <select id="cod_causa" name="cod_causa" style="width:344px">
                                            <option value=""></option> 
                                            <c:forEach var="causa" items="${causas}">
                                                <option value="<c:out value="${causa.codCausa}"/>">
                                                    <c:out value="${causa.desCausa}"/>
                                                </option>
                                            </c:forEach>
                                        </select>
                                        <div class="spacer1">
                                            <span class="selectRequiredMsg">
                                                Debe seleccionar una causa
                                            </span>
                                        </div>
                                    </td>
                                </tr>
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
                                        <input type="hidden" id="horaActual" name="horaActual" value="<c:out value="${auxLimite.horaLimite}"/>" />
                                        <input type="hidden" id="codLimiteEndoso" name="codLimiteEndoso" value="<c:out value = "${auxLimite.codLimiteEndoso}"/>" />
                                        <input type="hidden" id="codActividadExt" name="codActividadExt" value="<c:out value = "${param.codActividadExt}"/>" />
                                        <input type="submit" id="extender" value="Extender Endoso" 
                                               class="boton" style="width:120px"/>
                                    </td>
                                </tr>
                            </table>
                            <script type="text/javascript">
                                var valJustificacion = new Spry.Widget.ValidationTextarea("valJustificacion", {isRequired:true});
                            </script>
                        </form>
                    </c:if>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>