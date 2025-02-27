<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Demoras y Esperas</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="page"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <%--<c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>--%>
    <c:set target="${conexion}" property="conectar" value="true"/>
    <jsp:useBean id="consultarEquipos" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarEquipos"/>
    <c:set target="${consultarEquipos}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarEquipos}" property="fechaBusqueda" value="${param.fechaReporte}"/>
    <form id="frmDemorasDia" action="" method="post" 
          onsubmit="return validarMinutos()">
        <table border="0" width="700px" cellpadding="0" cellspacing="0" style="padding:4px">
            <tr>
                <td align="center">
                    <span id="titulo_cab_dia">REGISTRO DE NUEVA ESPERA, DEMORA O MANTENIMIENTO</span>
                </td>
                <td align="right" width="17px">
                    <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" 
                         title="Cerrar nuevo / Edici&oacute;n"/ onclick="datosDemorasDiaUp.start()"
                         style="cursor:pointer" />
                </td>
            </tr>
            <tr>
                <td height="170px">
                    <table border="0" width="100%" id="tbl_demoras">
                        <tr>
                            <td align="right" height="25px"><label><b>TIPO:</b></label></td>
                            <td align="left">
                                <span id="hdTipo" style="display:none"></span>
                                <select id="tipo" name="tipo" style="width:110px" onchange="listarDemoras()">
                                    <option value="D" <c:if test="${param.tipo == 'D'}">selected="selected"</c:if>>Demora</option>
                                    <option value="E" <c:if test="${param.tipo == 'E'}">selected="selected"</c:if>>Espera</option>
                                    <option value="M" <c:if test="${param.tipo == 'M'}">selected="selected"</c:if>>Mantenimiento</option>
                                </select>
                            </td>
                            <td align="right" width="100px"><label><b>DESCRIPCION:</b></label></td>
                            <td align="left" width="280px">
                                <span id="hdCodEvento" style="display:none"></span>
                                <div id="seleccionEventos" >-</div>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" height="25px"><label><b>FECHA INICIAL:</b></label></td>
                            <td align="left">
                                <input id="hdFechaInicial" name="hdFechaInicial" type="hidden" value=""/>
                                <span id="valFechaInicial">
                                <input type="text" id="fechaInicial" name="fechaInicial" readonly="readonly"
                                       class="text_center" value='<c:out value="${param.fechaReporte}"/>'
                                       style="width:100px;cursor:pointer" 
                                       onclick="valFechaInicial.reset();valHoraInicial.reset(); return showCalendar('fechaInicial', 'mm/dd/y');"
                                       />
                                </span>
                                <span id="valHoraInicial">
                                <input type="text" id="horaInicial" name="horaInicial"
                                       class="text_center" value=""
                                       style="width:50px"
                                       />
                                </span>
                            </td>
                            <td align="right" height="25px"><label><b>COMENTARIO:</b></label></td>
                            <td align="left">
                                <input type="text" id="comentario" name="comentario"
                                       class="text_left" value=""
                                       style="width:250px"/>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" height="25px"><label><b>FECHA FINAL:</b></label></td>
                            <td align="left">
                                <span id="valFechaFinal">
                                <input type="text" id="fechaFinal" name="fechaFinal" readonly="readonly"
                                       class="text_center" value='<c:out value="${param.fechaReporte}"/>'
                                       style="width:100px;cursor:pointer" 
                                       onclick="valFechaFinal.reset();valHoraFinal.reset(); return showCalendar('fechaFinal', 'mm/dd/y');"
                                       />
                                </span>
                                <span id="valHoraFinal">
                                <input type="text" id="horaFinal" name="horaFinal"
                                       class="text_center" value=""
                                       style="width:50px"/>
                                </span>
                            </td>
                            <td align="right"><label><b>EMBARQUE:</b></label></td>
                            <td align="left">
                                <select id="embarque" name="embarque" style="width:260px">
                                    <option value=""></option>
                                    <c:forEach var="aux" items="${consultarEquipos.embarques}">
                                        <option value="<c:out value="${aux}"/>"><c:out value="${aux}"/></option>
                                    </c:forEach>
                                </select>
                                <input type="text" id="embarqueManual1" name="embarqueManual1"
                                       class="text_left" value=""
                                       style="width:50px;display:none"/>
                                      <span id="sepEmabarqueManual" style="display:none"> - </span>
                                <input type="text" id="embarqueManual2" name="embarqueManual2"
                                       class="text_left" value=""
                                       style="width:180px;display:none"/>
                                <img src="img/editar.png" alt="Seleccionar de la lista"
                                     onclick="cambiarEmbarqueManual()" style="cursor:pointer"/>
                            </td>
                        </tr>
                        <tr>
                            <td align="right"><label><b>MIN. CARGUE:</b></label></td>
                            <td align="left">
                                <span id="valMinCargue">
                                <input type="text" id="minAfectaCargue" name="minAfectaCargue"
                                       class="text_right" value="" title="Minutos que afectan al cargue"
                                       style="width:50px"/>
                                </span>
                                <img src="img/check.png" alt="Calcular minutos que afecta cargue"
                                 onclick="setMinutos('cargue')" style="cursor:pointer"/>
                            </td>
                            <td align="right" height="25px"><label><b>TREN:</b></label></td>
                            <td align="left">
                                <select id="nroTren" name="nroTren" style="width:150px">
                                    <option value=""></option>
                                    <c:forEach var="aux" items="${consultarEquipos.trenes}">
                                        <option value="<c:out value="${aux}"/>"><c:out value="${aux}"/></option>
                                    </c:forEach>
                                </select>
                                 <input type="text" id="nroTrenManual" name="nroTrenManual"
                                       class="text_left" value=""
                                       style="width:144px;display:none"/>
                                <img src="img/editar.png" alt="Seleccionar de la lista"
                                 onclick="cambiarTrenManual()" style="cursor:pointer"/>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" height="25px"><label><b>MIN. DESCARGUE:</b></label></td>
                            <td align="left">
                                <span id="valMinDescargue">
                                <input type="text" id="minAfectaDescargue" name="minAfectaDescargue"
                                       class="text_right" value="" title="Minutos que afectan al descargue"
                                       style="width:50px"/>
                                </span>
                                <img src="img/check.png" alt="Calcular minutos que afecta descargue"
                                 onclick="setMinutos('descargue')" style="cursor:pointer"/>
                            </td>
                            
                            <td align="right"><label><b>EQUIPO:</b></label></td>
                            <td align="left">
                                <input id="hdCodEquipo" name="hdCodEquipo" type="hidden" value=""/>
                                <span id="valCodEquipo">
                                <select id="codEquipo" name="codEquipo" style="width:150px">
                                    <option value=""></option>
                                    <c:forEach var="aux" items="${consultarEquipos.equipos}">
                                        <option value="<c:out value="${aux[0]}"/>"><c:out value="${aux[1]}"/></option>
                                    </c:forEach>
                                </select>
                                </span>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" height="25px"><label><b>MIN. PREDESCAR.:</b></label></td>
                            <td align="left">
                                <span id="valMinPredescargue">
                                <input type="text" id="minAfectaPredescargue" name="minAfectaPredescargue"
                                       class="text_right" value="" title="Minutos que afectan al predescargue"
                                       style="width:50px"/>
                                </span>
                                <img src="img/check.png" alt="Calcular minutos que afecta predescargue"
                                     onclick="setMinutos('predescargue')" style="cursor:pointer"/>
                            </td>
                            <td align="right"><label><b>MUELLE:</b></label></td>
                            <td align="left">
                                <select id="nroMuelle" name="nroMuelle" style="width:150px">
                                    <option value=""></option>
                                    <option value="1">MUELLE #1</option>
                                    <option value="2">MUELLE #2</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" height="25px"><label><b>MIN. MTO.:</b></label></td>
                            <td align="left">
                                <span id="valMinMto">
                                <input type="text" id="minAfectaMto" name="minAfectaMto"
                                       class="text_right" value="" title="Minutos que afectan el Mantenimiento"
                                       style="width:50px"/>
                                </span>
                                <img src="img/check.png" alt="Calcular minutos que afecta predescargue"
                                     onclick="setMinutos('mto')" style="cursor:pointer"/>
                            </td>
                            <td align="right"><label><b>GRUPO:</b></label></td>
                            <td align="left">
                                <select id="grupo" name="grupo" style="width:150px">
                                    <option value=""></option>
                                    <option value="CORSARIOS">CORSARIOS</option>
                                    <option value="VIKINGOS">VIKINGOS</option>
                                </select>
                            </td>
                        </tr>
                    </table>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <table width="250px" cellpadding="0" cellspacing="0" border="0" align="center">
                        <tr>
                            <td align="center">
                                <input type="hidden" id="codEventoEdicion" name="codEventoEdicion" value=""/>
                                <input type="hidden" id="desEvento" name="desEvento" value=""/>
                                <input type="button" id="registrar_dia" value="Registrar" class="boton2" 
                                       style="width:100px" onclick="insertarDemoraEsperaDia()"/>
                            </td>
                            <td align="center">
                                <input type="button" value="Cancelar" class="boton2" style="width:100px"
                                       onclick="datosDemorasDiaUp.start()" />
                            </td>
                        </tr>
                    </table>
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </form>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    <script type="text/javascript">
        
        valFechaInicial = new Spry.Widget.ValidationTextField("valFechaInicial","none", {useCharacterMasking:false, validateOn:["submit"]});
        valHoraInicial = new Spry.Widget.ValidationTextField("valHoraInicial","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
        valFechaFinal = new Spry.Widget.ValidationTextField("valFechaFinal","none", {useCharacterMasking:false, validateOn:["submit"]});
        valHoraFinal = new Spry.Widget.ValidationTextField("valHoraFinal","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
        valMinCargue = new Spry.Widget.ValidationTextField("valMinCargue","real", {useCharacterMasking:false, validateOn:["submit"]});
        valMinDescargue = new Spry.Widget.ValidationTextField("valMinDescargue","none", {useCharacterMasking:false, validateOn:["submit"]});
        valMinPredescargue = new Spry.Widget.ValidationTextField("valMinPredescargue","none", {useCharacterMasking:false, validateOn:["submit"]});
        valMinMto = new Spry.Widget.ValidationTextField("valMinMto","none", {useCharacterMasking:false, validateOn:["submit"]});
        valCodEquipo = new Spry.Widget.ValidationSelect("valCodEquipo");
        datosDemorasDiaDown = new Spry.Effect.Slide('datosDemorasDia',{duration:500,from:'0', to:'280',toggle:false});
        datosDemorasDiaUp = new Spry.Effect.Slide('datosDemorasDia',{duration:500,from:'280', to:'0',toggle:false,finish: al_terminar_dia});
        al_iniciar_dia();
        listarDemoras();
        
        if(document.getElementById("tipoDemorasDia").checked){
            if(document.getElementById("tipo")){
                document.getElementById("tipo").value = "D";
            }
        }else{
            if(document.getElementById("tipoEsperasDia").checked){
                if(document.getElementById("tipo")){
                    document.getElementById("tipo").value = "E";
                }
            }
        }
        
    </script> 
  </body>
</html>