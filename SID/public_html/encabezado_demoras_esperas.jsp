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
    <form id="frmDemoras" action="set_nuevo_demora_espera.jsp" method="post">
        <table border="0" width="700px" cellpadding="0" cellspacing="0" style="padding:4px">
            <tr>
                <td align="center">
                    <span id="titulo_cab">REGISTRO DE NUEVA ESPERA, DEMORA O MANTENIMIENTO</span>
                </td>
                <td align="right" width="20px">
                    <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" 
                         title="Cerrar nuevo / Edici&oacute;n"/ onclick="al_terminar()"
                         style="cursor:pointer" />
                </td>
            </tr>
            <tr>
                <td height="170px" valign="top">
                    <br/>
                    <table border="0" width="100%">
                        <tr>
                            <td align="right" width="130px"><label><b>CODIGO:</b></label></td>
                            <td align="left" width="130px">
                                <span id="hdCodigo"></span>
                                <span id="valCodigo">
                                <input type="text" id="codigo" name="codigo"
                                       class="text_center" value="" 
                                       style="width:100px"/>
                                <span class="textfieldMaxCharsMsg">
                                    <span class="info_small">Max. 10</span></span>
                                </span>
                            </td>
                            <td align="right"><label><b>DESCRIPCION:</b></label></td>
                            <td align="left">
                                <span id="valDescripcion">
                                <input type="text" id="descripcion" name="descripcion"
                                       class="text_left" value=""
                                       style="width:250px"/>
                                </span>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" height="25px"><label><b>TIPO:</b></label></td>
                            <td align="left">
                                <select id="nuevoTipo" name="nuevoTipo" style="width:110px">
                                    <option value="D">Demora</option>
                                    <option value="E">Espera</option>
                                    <option value="M">Mantenimiento</option>
                                </select>
                            </td>
                            <td align="right"><label><b>EQUIPO:</b></label></td>
                            <td align="left">
                                <span id="valEquipo">
                                <select id="equipo" name="equipo" style="width:150px">
                                    <option value=""></option>
                                    <c:forEach var="aux" items="${consultarEquipos.equipos}">
                                        <option value="<c:out value="${aux[0]}"/>"><c:out value="${aux[1]}"/></option>
                                    </c:forEach>
                                </select>
                                </span>
                            </td>
                        </tr>
                        
                        <tr>
                            <td align="right" height="25px"><label><b>AFECTA CARGUE:</b></label></td>
                            <td align="left">
                                <input type="checkbox" id="indAfectaCargue" name="indAfectaCargue"/>
                            </td>
                            <td align="right" height="25px"><label><b>AFECTA DESCARGUE:</b></label></td>
                            <td align="left">
                                <input type="checkbox" id="indAfectaDescargue" name="indAfectaDescargue"/>
                            </td>
                            <td align="right" height="25px"><label><b>ACTIVO:</b></label></td>
                            <td align="left">
                                <input type="checkbox" id="indActivo" name="indActivo"/>
                            </td>
                        </tr>
                        <tr><td class="spacer1" colspan="4"></td></tr>
                        <tr>
                            <td colspan="4">
                                <table width="250px" cellpadding="0" cellspacing="0" border="0" align="center">
                                    <tr>
                                        <td align="center">
                                            <input id="registrar" type="submit" value="Registrar" class="boton2" style="width:100px"/>
                                        </td>
                                        <td align="center">
                                            <input type="button" value="Cancelar" class="boton2" style="width:100px"
                                                   onclick="al_terminar()" />
                                        </td>
                                    </tr>
                                </table>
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
        valCodigo = new Spry.Widget.ValidationTextField("valCodigo","none", {useCharacterMasking:false, validateOn:["submit"],maxChars:10});
        valDescripcion = new Spry.Widget.ValidationTextField("valDescripcion","none", {useCharacterMasking:false, validateOn:["submit"],maxChars:100});
        valEquipo = new Spry.Widget.ValidationSelect("valEquipo");
    </script> 
  </body>
</html>