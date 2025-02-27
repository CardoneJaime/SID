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
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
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
            <jsp:useBean id="consultarEstados" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarEstadosSlate"/>
            <c:set target="${consultarEstados}" property="conexion" value="${conexion}" />
            <c:set var="estados" value="${consultarEstados.estados}"/> 
            
             <jsp:useBean id="consultarTipos" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarTiposBuques"/>
            <c:set target="${consultarTipos}" property="conexion" value="${conexion}" />
            <c:set var="tiposBuques" value="${consultarTipos.tiposBuques}"/> 
            
            <form id="frm_edit" action="set_editar_buque_suministro_prog.jsp" method="post">
                <table border="0" cellspacing="4">
                    <thead></thead>
                    <tfoot></tfoot>
                    <tbody>
                    <tr>
                        <td align="left" width="320px" height="40px" valign="top">
                            <label><b>NOMBRE BUQUE: </b></label><br/>
                            <input type="text" id="nomBuque" name="nomBuque" readonly="readonly"
                                   class="text_left" value="<c:out value="${slate.nomBuque}"/>"
                                   style="width:162px" />
                        </td>
                        <td align="left" width="270px" valign="top">
                            <label><b>TIPO: </b></label><br/>
                            <span id="valTipo">
                                <select id="tipo" name="tipo"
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
                        <td align="left" width="180px" valign="top">
                            <label><b>FEC. LLEGADA: </b></label><br/>
                            <span id="valFechaIniCarguePlan">
                                <input type="text" id="fecLlegada" name="fecLlegada" readonly="readonly"
                                       class="text_left" value="<c:out value="${slate.fecLlegada} ${slate.horLlegada}"/>"
                                       style="width:150px;"/>
                            </span>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" height="40px" valign="top"><label><b>FECHA INICIO DESCARGUE: </b></label><br/>
                            <span id="valFecIniDescargue">
                            <input type="text" id="fecIniDescargue" name="fecIniDescargue" readonly="readonly"
                                   class="text_left" style="width:100px;cursor:pointer" 
                                   value="<c:out value="${slate.fecIniDescargue}"/>"
                                   onclick="valFecIniDescargue.reset();return showCalendar('fecIniDescargue', 'mm/dd/y');"/>
                            </span>
                            <span id="valHorIniDescargue">
                            <input type="text" id="horIniDescargue" name="horIniDescargue"
                                   value="<c:out value="${slate.horIniDescargue}"/>" 
                                   class="text_center" style="width:50px"/>
                            </span>
                        </td>
                        <td align="left" height="40px" valign="top"><label><b>FECHA FIN DESCARGUE: </b></label><br/>
                            <span id="valFecFinDescargue">
                            <input type="text" id="fecFinDescargue" name="fecFinDescargue" readonly="readonly"
                                   class="text_left" style="width:100px;cursor:pointer" 
                                   value="<c:out value="${slate.fecFinDescargue}"/>"
                                   onclick="valFecFinDescargue.reset();return showCalendar('fecFinDescargue', 'mm/dd/y');"/>
                            </span>
                            <span id="valHorFinDescargue">
                            <input type="text" id="horFinDescargue" name="horFinDescargue"
                                   value="<c:out value="${slate.horFinDescargue}"/>" 
                                   class="text_center" style="width:50px"/>
                            </span>
                        </td>
                        <td align="left" valign="top"><label><b>FECHA DE SALIDA: </b></label><br/>
                            <span id="valFecSalida">
                            <input type="text" id="fecSalidaBuque" name="fecSalidaBuque" readonly="readonly"
                                   class="text_left" style="width:100px;cursor:pointer" 
                                   value="<c:out value="${slate.fecSalidaBuque}"/>"
                                   onclick="valFecSalida.reset();return showCalendar('fecSalidaBuque', 'mm/dd/y');"/>
                            </span>
                            <span id="valHorSalida">
                            <input type="text" id="horSalida" name="horSalida"
                                   value="<c:out value="${slate.horSalidaBuque}"/>" 
                                   class="text_center" style="width:50px"/>
                            </span>
                        </td>
                    </tr>
                    <tr>
                        <td align="left"><label><b>ESTADO: </b></label><br/>
                            <input type="text" id="desEstado" name="desEstado" readonly="readonly"
                                   class="text_left" value="<c:out value="${slate.estado} - ${slate.desEstado}"/>"
                                   style="width:162px" />
                            <input type="hidden" id="estado" name="estado" 
                                   value="<c:out value="${slate.estado}"/>"/>
                        </td>
                        <td align="left">
                        </td>
                        <td align="left">&nbsp;</td>
                    </tr>
                    <tr>
                        <td align="center" colspan="3">
                            <br/><br/>
                            <input type="hidden" id="slate_" name="slate" value="<c:out value = "${param.slate}"/>"/>
                            <input type="button" value="Actualizar Programaci&oacute;n Buque" class="boton2" onclick="editarProgramacion()"/>
                        </td>
                    </tr>
                    </tbody>
                </table>
            </form>
            
            <script type="text/javascript">
                valFecIniDescargue = new Spry.Widget.ValidationTextField("valFecIniDescargue","date", {format:"MM/dd/yyyy", validateOn:["submit"]});
                valFecFinDescargue = new Spry.Widget.ValidationTextField("valFecFinDescargue","date", {format:"MM/dd/yyyy", validateOn:["submit"]});
                valFecSalida = new Spry.Widget.ValidationTextField("valFecSalida","date", {format:"MM/dd/yyyy", validateOn:["submit"]});
                
                valHorIniDescargue = new Spry.Widget.ValidationTextField("valHorIniDescargue","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                valHorFinDescargue = new Spry.Widget.ValidationTextField("valHorFinDescargue","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                valHorSalida =       new Spry.Widget.ValidationTextField("valHorSalida","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                
                valTipo = new Spry.Widget.ValidationSelect("valTipo");
                
                document.getElementById("slate").disabled = true;
                document.getElementById("buscarSlate").disabled = true;
                
                document.getElementById("tipo").value = '<c:out value="${slate.tipo}"/>';
            </script>
            <span id="auxFechaFinSalida"></span>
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