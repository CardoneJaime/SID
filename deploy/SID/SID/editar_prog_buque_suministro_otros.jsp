<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Editar Programación Buque</title>
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />    
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
    
    <jsp:useBean id="consultar" class="com.cerrejoncoal.sid.controladores.buquesSuministro.ConsultarProgramacionBuques"/>
    <c:set target="${consultar}" property="conexion" value="${conexion}" />
    <c:set target="${consultar}" property="slateBusqueda" value="${param.slate}" />
    <c:set target="${consultar}" property="fechaBusqueda" value="${param.fechaReporte}" />
    <c:set target="${consultar}" property="fechaBusquedaHasta" value="${param.fechaReporteH}" />
    <c:set var="slate" value="${consultar.slateProgramado}"/>
    
    <c:choose>
        <c:when test="${not empty slate}">
            
            <jsp:useBean id="consultarTipos" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarTiposBuques"/>
            <c:set target="${consultarTipos}" property="conexion" value="${conexion}" />
            <c:set var="tiposBuques" value="${consultarTipos.tiposBuques}"/> 
            
            <table border="0" width="695px" cellpadding="0" cellspacing="0" style="padding:4px">
                <tr>
                    <td height="170px">
                        <form id="frm_edit_otros" action="set_editar_buque_suministro_prog_otros.jsp" method="post">
                            <table border="0" cellspacing="4"  width="100%">
                                <thead></thead>
                                <tfoot></tfoot>
                                <tbody>
                                <tr>
                                    <td align="left" width="33%" height="40px" valign="top">
                                        <label><b>NOMBRE BUQUE: </b></label><br/>
                                        <span id="valNomBuqueOtros">
                                            <input type="text" id="nomBuqueOtros" name="nomBuque"
                                                   class="text_left" style="width:162px" 
                                                   value="<c:out value="${slate.nomBuque}"/>"/>
                                        </span>
                                    </td>
                                    <td align="left" width="33%" valign="top">
                                        <label><b>TIPO: </b></label><br/>
                                        <span id="valTipoOtros">
                                            <select id="tipoOtros" name="tipo"
                                                style="width:170px">
                                               <option value=""> </option>
                                                <c:forEach var="aux" items="${tiposBuques}">
                                                    <option value="<c:out value = "${aux}"/>">
                                                        <c:out value = "${aux}"/>
                                                    </option>
                                                </c:forEach>
                                            </select>
                                        </span>
                                    </td>
                                    <td align="left" valign="top">
                                        <label><b>FEC. LLEGADA: </b></label><br/>
                                        <span id="valFecLlegadaOtros">
                                            <input type="text" id="fecLlegadaOtros" name="fecLlegada" readonly="readonly"
                                               class="text_left" style="width:100px;cursor:pointer" 
                                               onclick="valFecLlegadaOtros.reset();return showCalendar('fecLlegadaOtros', 'mm/dd/y');"
                                               value="<c:out value="${slate.fecLlegada}"/>"/>
                                        </span>
                                        <span id="valHorLlegadaOtros">
                                        <input type="text" id="horLlegadaOtros" name="horLlegada"
                                               class="text_center" style="width:50px"
                                               value="<c:out value="${slate.horLlegada}"/>"/>
                                        </span>
                                    </td>
                                    
                                </tr>
                                <tr>
                                    <td align="left" valign="top"><label><b>FECHA DE SALIDA: </b></label><br/>
                                        <span id="valFecSalidaOtros">
                                        <input type="text" id="fecSalidaBuqueOtros" name="fecSalidaBuque" readonly="readonly"
                                               class="text_left" style="width:100px;cursor:pointer" 
                                               onclick="valFecSalidaOtros.reset();return showCalendar('fecSalidaBuqueOtros', 'mm/dd/y');"
                                               value="<c:out value="${slate.fecSalidaBuque}"/>"/>
                                        </span>
                                        <span id="valHorSalidaOtros">
                                        <input type="text" id="horSalidaOtros" name="horSalidaBuque"
                                               class="text_center" style="width:50px"
                                               value="<c:out value="${slate.horSalidaBuque}"/>" />
                                        </span>
                                    </td>
                                    <td align="left"><label><b>ESTADO: </b></label><br/>
                                        <span id="valEstadoOtros">
                                            <select id="estadoOtros" name="estado"
                                                    style="width:170px">
                                               <option value=""> </option>
                                               <option value="1">1 - Berthed in coal pier</option>
                                               <option value="1*">1* - Berthed in commodity pier</option>
                                               <option value="2">2 - Anchored</option>
                                               <option value="3">3 - ETA supplied agent/vessel</option>
                                               <option value="4">4 - ETA supplied Marked/Whouse</option>
                                               <option value="5">5 - ETA assumed by LAYCAN</option>
                                            </select>
                                        </span>
                                    </td>
                                    <td align="left">
                                    </td>
                                    
                                </tr>
                                <tr>
                                    <td align="center" colspan="3">
                                        <br/><br/>
                                        <input type="hidden" id="slate_" name="slate" value="<c:out value = "${param.slate}"/>"/>
                                        <input type="button" value="Actualizar Programaci&oacute;n Buque" class="boton2" onclick="editarProgramacionOtros()"/>
                                    </td>
                                </tr>
                                </tbody>
                            </table>
                        </form>
                        <script type="text/javascript">
                        valNomBuqueOtros = new Spry.Widget.ValidationTextField("valNomBuqueOtros","none", {validateOn:["submit"]});
                        valTipoOtros = new Spry.Widget.ValidationTextField("valTipoOtros","none", {validateOn:["submit"]});
                        valFecLlegadaOtros = new Spry.Widget.ValidationTextField("valFecLlegadaOtros","date", {format:"MM/dd/yyyy", validateOn:["submit"]});
                        valFecSalidaOtros = new Spry.Widget.ValidationTextField("valFecSalidaOtros","date", {format:"MM/dd/yyyy", validateOn:["submit"]});
                        valHorLlegadaOtros = new Spry.Widget.ValidationTextField("valHorLlegadaOtros","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                        valHorSalidaOtros = new Spry.Widget.ValidationTextField("valHorSalidaOtros","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                        
                        valEstadoOtros = new Spry.Widget.ValidationSelect("valEstadoOtros");
                        
                        document.getElementById("tipoOtros").value = '<c:out value="${slate.tipo}"/>';
                        document.getElementById("estadoOtros").value = '<c:out value="${slate.estado}"/>';
                    </script>
                </td>
                <td align="right" width="20px" valign="top">
                    <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" 
                         title="Cerrar nuevo / Edici&oacute;n"/ onclick="datosOtrosUp.start()"
                         style="cursor:pointer" />
                </td>
            </tr>
        </table>
            
        </c:when>
        <c:otherwise>
            <div style="text-align:center;width:100%">
                <span class="aviso_error">NO SE ENCONTRO INFORMACION DEL SLATE <b><c:out value="${param.slate}" /></b></span>
            </div>
        </c:otherwise>
    </c:choose>
    
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>