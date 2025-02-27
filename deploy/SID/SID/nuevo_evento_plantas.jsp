<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252"
         errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>Planes Plantas</title>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>PLANES DE PLANTAS PARA EL DIA: </b><c:out value="${param.fechaPlan}"/>
            </td>
        </tr>
    </table>
    <form action="#" id="frm_editar" method="post" onsubmit="guardarEvento('<c:out value="${param.fechaPlan}"/>')">
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr><td class="spacer1_5" colspan="2"></td></tr>
        <tr>
            <td align="center" valign="top" height="150px">
                <div class="titulo1">REGISTRO DE NUEVO EVENTO</div>
                <table border="0" cellpadding="0" cellspacing="4">
                    <tr><td class="spacer1_5" colspan="3"></td></tr>
                    <tr>
                        <th width="90px" align="right">
                            Tipo Evento :
                        </th>
                        <td align="left" colspan="2">
                            <select id="codTipoEvento" name="codTipoEvento" class="" onchange="listarEventos()">
                                <option value="DT">Down Time</option>
                                <option value="LP">Lost Production</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <th width="90px" align="right">
                            Equipo :
                        </th>
                        <td align="left" colspan="2">
                            <select id="equipo" name="equipo" class="" onchange="listarEventos()">
                                <option value="2000000">2000000 - Planta Principal</option>
                                <option value="3000000">3000000 - Planta Secundaria</option>
                                <option value="2040000">2040000 - Planta Lavado</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <th align="right">
                            Evento :
                        </th>
                        <td align="left" colspan="2" id="nuevoEventos">
                            
                        </td>
                    </tr>
                    <tr id="valDuracion">
                        <th  align="right">
                            Duraci&oacute;n :
                        </th>
                        <td width="50px" align="left">
                            <input type="text" id="duracion" name="duracion" 
                                   value="" class="tabla_kpi_text_r"/>
                        </td>
                        <td width="230px" align="left">
                            <span class="textfieldRequiredMsg">Falta duraci&oacute;n del evento</span>
                            <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                        </td>
                    </tr>
                </table>
                <script type="text/javascript">
                    valDuracion = new Spry.Widget.ValidationTextField("valDuracion", "real", {isRequired:true});
                    listarEventos();
                </script>
            </td>
        </tr>
        <tr><td class="spacer1_5"></td></tr>
        <tr>
            <td>
                <table border="0" align="center">
                    <tr>
                        <td align="center" width="150px">
                            <input type="button" value="Guardar" style="width:120px" 
                                   class="boton" onclick="guardarEvento('<c:out value="${param.fechaPlan}"/>')"/>
                        </td>
                        <td align="center" width="150px">
                            <input type="button" value="Cancelar" style="width:120px" class="boton"
                                   onclick="consultarEventos()" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        
        </table>
    </form>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>