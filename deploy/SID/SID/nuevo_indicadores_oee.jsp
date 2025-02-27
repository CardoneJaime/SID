<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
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
                INDICADORES OEE PARA EL DIA: <b><c:out value="${param.fechaOee}"/></b>
            </td>
        </tr>
    </table>
    
    <form action="set_nuevo_indicadores_oee.jsp" id="frm_nuevo" method="post" onsubmit="return set_nuevo();">
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr><td class="spacer1_5" colspan="2"></td></tr>
            <tr>
                <td align="center" valign="top" <c:out value="${auxH}"/> >
                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                        <tr  id="valRealDia">
                            <th width="170px" align="right">
                                Flota:
                            </th>
                            <td width="100px" align="left">
                                <select id="flota" name="flota"class="tabla_kpi_text_r">
                                    <option value=""></option>
                                    <option value="Cam320">Cam320</option>
                                    <option value="Camion240">Camion240</option>
                                    <option value="Total">Total</option>
                                    
                                </select>
                            </td>
                            <th width="170px" align="right">
                                Departamento:
                            </th>
                            <td width="100px" align="left">
                                <input type="text" id="depto" name="depto" value="PRD" readonly="readonly" class="tabla_kpi_text_r"/>
                            </td>
                        </tr>
                        <tr  id="valRealDia">
                            <th width="170px" align="right">
                                % Cumpl. prod. real d&iacute;a:
                            </th>
                            <td width="100px" align="left">
                                <input type="text" id="realDia" name="realDia" class="tabla_kpi_text_r"/>
                            </td>
                            <th width="170px" align="right">
                                OEE d&iacute;a:
                            </th>
                            <td width="100px" align="left">
                                <input type="text" id="oeeDia" name="oeeDia" class="tabla_kpi_text_r"/>
                            </td>
                        </tr>
                        <tr id="valRealPeriodo">
                            <th width="170px" align="right">
                                % Cumpl. prod. real periodo:
                            </th>
                            <td width="100px" align="left">
                                <input type="text" id="realPeriodo" name="realPeriodo" class="tabla_kpi_text_r"/>
                            </td>
                            <th width="170px" align="right">
                                OEE periodo:
                            </th>
                            <td width="100px" align="left">
                                <input type="text" id="oeePeriodo" name="oeePeriodo" class="tabla_kpi_text_r"/>
                            </td>
                        </tr>
                        <tr  id="valRealYtd">
                            <th width="170px" align="right">
                                % Cumpl. prod. real YTD:
                            </th>
                            <td width="100px" align="left">
                                <input type="text" id="realYtd" name="realYtd" class="tabla_kpi_text_r"/>
                            </td>
                            <th width="170px" align="right">
                                OEE YTD:
                            </th>
                            <td width="100px" align="left">
                                <input type="text" id="oeeYtd" name="oeeYtd" class="tabla_kpi_text_r"/>
                            </td>
                        </tr>
                    </table>
                    <script type="text/javascript">
                       /*valRealDia = new Spry.Widget.ValidationTextField("valRealDia", "real", {isRequired:true});
                        valOeeDia = new Spry.Widget.ValidationTextField("valOeeDia", "real", {isRequired:true});
                        valRealPeriodo = new Spry.Widget.ValidationTextField("valRealPeriodo", "real", {isRequired:true});
                        valOeePeriodo = new Spry.Widget.ValidationTextField("valOeePeriodo", "real", {isRequired:true});
                        valRealYtd = new Spry.Widget.ValidationTextField("valRealYtd", "real", {isRequired:true});
                        valOeeYtd = new Spry.Widget.ValidationTextField("valOeeYtd", "real", {isRequired:true});*/
                    </script>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <table border="0" align="center">
                        <tr>
                            <td align="center" width="150px">
                                <input type="hidden" id="fechaOee" name="fechaOee" value="${param.fechaOee}" />
                                <input type="button" value="Guardar OEE" style="width:120px" class="boton" onclick="set_nuevo();"/>
                            </td>
                            <td align="center" width="150px">
                                <input type="button" value="Cancelar" style="width:120px" class="boton"
                                       onclick="consultarIndicadores()" />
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