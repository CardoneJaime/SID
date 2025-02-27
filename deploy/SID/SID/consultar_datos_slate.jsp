<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Consulta de Slate</title>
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
    
    <jsp:useBean id="consultar" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarProgramacionBuques"/>
    <c:set target="${consultar}" property="conexion" value="${conexion}" />
    <c:set target="${consultar}" property="slateBusqueda" value="${param.slate}" />
    <c:set target="${consultar}" property="fechaBusqueda" value="${param.fechaReporte}" />
    <c:set var="slateProgramado" value="${consultar.slateProgramado}"/>
    
    <c:set var="slate" value="${consultar.slate}"/>
    
    <c:choose>
        <c:when test="${not empty slate}">
            <jsp:useBean id="consultarEstados" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarEstadosSlate"/>
            <c:set target="${consultarEstados}" property="conexion" value="${conexion}" />
            <c:set var="estados" value="${consultarEstados.estados}"/> 
            
            <form action="" method="post">
                <table border="0" cellspacing="4">
                    <thead></thead>
                    <tfoot></tfoot>
                    <tbody>
                    <tr>
                        <td align="left" width="320px" height="40px" valign="top">
                            <label><b>NOMBRE BUQUE: </b></label><br/>
                            <input type="text" id="nombreBuque" name="nombreBuque" readonly="readonly"
                                   class="text_left" value="<c:out value="${slate.nombreBuque}"/>"
                                   style="width:162px" />
                        </td>
                        <td align="left" width="270px" valign="top">
                            <label><b>TONS SOLICITADAS: </b></label><br/>
                            <input type="text" id="tonsSolicitadas" name="tonsSolicitadas" readonly="readonly"
                                   class="text_right" value="<c:out value="${slate.tonsSolicitadas}"/>"
                                   style="width:150px" />
                        </td>
                        <td align="left" width="180px" valign="top">
                            <label><b>RATA DE CARGUE: </b></label><br/>
                            <span id="valRata">
                            <c:choose>
                                <c:when test="${slate.rataCargue == 0}">
                                    <c:set var="auxRataCargue" value=""/>
                                </c:when>
                                <c:otherwise>
                                    <c:set var="auxRataCargue" value="${slate.rataCargue}"/>
                                </c:otherwise>
                            </c:choose>
                            <input type="text" id="rataCargue" name="rataCargue"
                                   class="text_right" value="<c:out value="${auxRataCargue}"/>"
                                   style="width:150px" onchange="limpiarFechasFinSalida()" onclick="valRata.reset()"/>
                            </span>
                        </td>
                    </tr>
                    <tr>
                        <td align="left" height="40px" valign="top"><label><b>FECHA INICIO CARGUE PLAN: </b></label><br/>
                            <span id="valFechaIniCarguePlan">
                            <input type="text" id="fechaIniCarguePlan" name="fechaIniCarguePlan" readonly="readonly"
                                   class="text_center" value="<c:out value="${slate.fechaIniCarguePlan}"/>"
                                   style="width:100px;cursor:pointer" 
                                   onclick="valFechaIniCarguePlan.reset();valHora.reset(); return showCalendar('fechaIniCarguePlan', 'mm/dd/y');"/>
                            </span>
                            <span id="valHora">
                            <input type="text" id="horaIniCarguePlan" name="horaIniCarguePlan"
                                   class="text_center" value="<c:out value="${slate.fechaIniCarguePlan}"/>"
                                   style="width:50px" onchange="limpiarFechasFinSalida()"/>
                            </span>
                            <img src="img/check.png" alt="Consultar fechas de fin y salida"
                                 onclick="consultarFechaFinSalida()" style="cursor:pointer"/>
                        </td>
                        <td align="left" valign="top"><label><b>FECHA FIN: </b></label><br/>
                            <span id="valFechaFin">
                            <input type="text" id="fechaFin" name="fechaFin" readonly="readonly"
                                   class="text_center" value="<c:out value="${slate.fechaFin}"/>"
                                   style="width:150px" onclick="valFechaFin.reset()"/>
                            </span>
                        </td>
                        <td align="left" valign="top"><label><b>FECHA SALIDA: </b></label><br/>
                            <span id="valFechaSalida">
                            <input type="text" id="fechaSalida" name="fechaSalida" readonly="readonly"
                                   class="text_center" value="<c:out value="${slate.fechaSalida}"/>"
                                   style="width:150px" onclick="valFechaSalida.reset()"/>
                            </span>
                        </td>
                    </tr>
                    <tr>
                        <td align="left"><label><b>ESTADO: </b></label><br/>
                            <span id="valEstado">
                            <select id="estado" name="estado"
                                    style="width:170px">
                               <option value=""> </option>
                                <c:forEach var="aux" items="${estados}">
                                    <option value="<c:out value = "${aux}"/>">
                                        <c:out value = "${aux}"/>
                                    </option>
                                </c:forEach>
                            </select>
                            </span>
                        </td>
                        <td align="left"><label><b>ORDEN CARGUE: </b></label><br/>
                            <span id="valOrdenCargue">
                            <select id="ordenCargue" name="ordenCargue"
                                    style="width:100px">
                               <option value=""> </option>
                                <c:forEach var="aux" begin="1" end="9">
                                    <option value="<c:out value = "${aux}"/>">
                                        <c:out value = "${aux}"/>
                                    </option>
                                </c:forEach>
                            </select>
                            </span>
                        </td>
                        <td align="left"><label><b>TIPO CARBON: </b></label><br/>
                            <span id="valTipoCarbon">
                                <input type="text" id="tipoCarbon" name="tipoCarbon"
                                       class="text_center" value="<c:out value="${slate.tipoCarbon}"/>"
                                       style="width:150px" onclick="valTipoCarbon.reset()" />
                            </span>  
                        </td>
                    </tr>
                    <tr>
                        <td align="left" height="40px" valign="bottom"><label><b>FECHA DE LLEGADA: </b></label><br/>
                            <input type="text" id="fechaLlegada" name="fechaLlegada" readonly="readonly"
                                   class="text_center" value="<c:out value="${slate.fechaLlegada}"/>"
                                   style="width:150px"/>
                        </td>
                    </tr>
                    <tr>
                        <td align="center" colspan="3">
                            <c:choose>
                                <c:when test="${not empty slateProgramado}">
                                    <div style="text-align:center;width:100%">
                                        <span class="aviso_ok">EL SLATE <b><c:out value="${param.slate}" /></b> YA SE ENCUENTRA PROGRAMADO</span>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <input type="hidden" id="codSlate" name="codSlate" value="<c:out value = "${slate.codSlate}"/>"/>
                                    <input type="hidden" id="anoSlate" name="anoSlate" value="<c:out value = "${slate.anoSlate}"/>"/>
                                    <input type="hidden" id="fechaLlegada" name="fechaLlegada" value="<c:out value = "${slate.fechaLlegada}"/>"/>
                                    <input type="hidden" id="fechaIngreso" name="fechaIngreso" value="<c:out value = "${param.fechaReporte}"/>"/>
                                    <input type="button" value="Insertar Programaci&oacute;n Buque" class="boton2" onclick="insertarProgramacion()"/>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                    </tbody>
                </table>
            </form>
            <script type="text/javascript">
                valFechaIniCarguePlan = new Spry.Widget.ValidationTextField("valFechaIniCarguePlan","none", {useCharacterMasking:false, validateOn:["submit"]});
                valHora = new Spry.Widget.ValidationTextField("valHora","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                valFechaFin = new Spry.Widget.ValidationTextField("valFechaFin","none", {useCharacterMasking:false, validateOn:["submit"]});
                valFechaSalida = new Spry.Widget.ValidationTextField("valFechaSalida","none", {useCharacterMasking:false, validateOn:["submit"]});
                valTipoCarbon = new Spry.Widget.ValidationTextField("valTipoCarbon","none", {isRequired:true, validateOn:["submit"]});
                valRata = new Spry.Widget.ValidationTextField("valRata","real", {useCharacterMasking:false, validateOn:["submit"],minValue:1});
                valEstado = new Spry.Widget.ValidationSelect("valEstado");
                valOrdenCargue = new Spry.Widget.ValidationSelect("valOrdenCargue");
                document.getElementById("slate").disabled = true;
                document.getElementById("buscarSlate").disabled = true;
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