<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252"%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    </head>
    
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarTipos" class="com.cerrejoncoal.sid.controladores.programacionBuques.ConsultarTiposBuques"/>
    <c:set target="${consultarTipos}" property="conexion" value="${conexion}" />
    <c:set var="tiposBuques" value="${consultarTipos.tiposBuques}"/> 
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    <body>
        <table border="0" width="695px" cellpadding="0" cellspacing="0" style="padding:4px">
            <tr>
                <td height="170px">
                    <form id="frm_add_otros" action="set_nuevo_otros_buque_prog.jsp" method="post">
                        <table border="0" cellspacing="4" width="100%">
                            <thead></thead>
                            <tfoot></tfoot>
                            <tbody>
                            <tr>
                                <td align="left" width="33%" height="40px" valign="top">
                                    <label><b>NOMBRE BUQUE: </b></label><br/>
                                    <span id="valNomBuqueOtros">
                                        <input type="text" id="nomBuqueOtros" name="nomBuque"
                                               class="text_left" style="width:162px" />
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
                                           onclick="valFecLlegadaOtros.reset();return showCalendar('fecLlegadaOtros', 'mm/dd/y');"/>
                                    </span>
                                    <span id="valHorLlegadaOtros">
                                    <input type="text" id="horLlegadaOtros" name="horLlegada"
                                           class="text_center" style="width:50px"/>
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <td align="left" valign="top"><label><b>FECHA DE SALIDA: </b></label><br/>
                                    <span id="valFecSalidaOtros">
                                    <input type="text" id="fecSalidaBuqueOtros" name="fecSalidaBuque" readonly="readonly"
                                           class="text_left" style="width:100px;cursor:pointer" 
                                           onclick="valFecSalidaOtros.reset();return showCalendar('fecSalidaBuqueOtros', 'mm/dd/y');"/>
                                    </span>
                                    <span id="valHorSalidaOtros">
                                    <input type="text" id="horSalidaOtros" name="horSalidaBuque"
                                           class="text_center" style="width:50px"/>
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
                                    <input type="button" value="Insertar Programaci&oacute;n Buque" class="boton2" onclick="insertarProgramacionOtros()"/>
                                </td>
                            </tr>
                            </tbody>
                        </table>
                    </form>
                    <script type="text/javascript">
                        valNomBuqueOtros = new Spry.Widget.ValidationTextField("valNomBuqueOtros","none", {validateOn:["submit"]});
                        valFecLlegadaOtros = new Spry.Widget.ValidationTextField("valFecLlegadaOtros","date", {format:"MM/dd/yyyy", validateOn:["submit"]});
                        valFecSalidaOtros = new Spry.Widget.ValidationTextField("valFecSalidaOtros","date", {format:"MM/dd/yyyy", validateOn:["submit"]});
                        valHorLlegadaOtros = new Spry.Widget.ValidationTextField("valHorLlegadaOtros","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                        valHorSalidaOtros = new Spry.Widget.ValidationTextField("valHorSalidaOtros","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                        
                        valTipoOtros = new Spry.Widget.ValidationSelect("valTipoOtros");
                        valEstadoOtros = new Spry.Widget.ValidationSelect("valEstadoOtros");
                    </script>
                </td>
                <td align="right" width="20px" valign="top">
                    <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" 
                         title="Cerrar nuevo / Edici&oacute;n"/ onclick="datosOtrosUp.start()"
                         style="cursor:pointer" />
                </td>
            </tr>
        </table>
    </body>
</html>