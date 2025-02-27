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
 
    <form action="set_nuevos_vagones_falla_apertura.jsp" id="frm_add" method="post"
          onsubmit="return validar_vagones_falla()"  >
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr>
                <td>
                    <b>Nuevos Vagones</b><hr width="30%" align="left"/>
                    <table class="tabla_listado" cellspacing="1" cellpadding="0" width="99.5%">
                        <thead></thead>
                        <tfoot></tfoot>
                        <tbody id="bd_vagones">
                            <tr>
                                <th width="82px" height="20px">Vagon</th>
                                <th width="100px">Fecha</th>
                                <th width="80px">Hora(HH:mm)</th>
                                <th width="120px">Locomotora</th>
                                <th width="180px">Comentarios</th>
                                <th colspan="2">Posibles Fallas</th>
                            </tr>
                            <tr>
                                <td id="val_nro_vagon_1" style="padding:5px">
                                    <input type="text" id="nro_vagon_1" name="nro_vagon_1" class="tabla_kpi_text_c"
                                           maxlength="4"/>
                                </td>
                                <td id="val_fec_evento_1" align="center">
                                    <input type="text" id="fec_evento_1" name="fec_evento_1" class="tabla_kpi_text_c"
                                           maxlength="10"/>
                                </td>
                                <td id="val_hor_evento_1" align="center">
                                    <input type="text" id="hor_evento_1" name="hor_evento_1" class="tabla_kpi_text_c"
                                           maxlength="5"/>
                                </td>
                                <td id="val_locomotora_1" align="center">
                                    <input type="text" id="des_locomotora_1" name="des_locomotora_1" class="tabla_kpi_text_c"
                                           maxlength="10" readonly="readonly" onclick="sel_locomotora(1)"/>
                                    <input type="hidden" id="locomotora_1" name="locomotora_1" value=""/> 
                                    <input type="hidden" id="nro_tren_1" name="nro_tren_1" value=""/> 
                                </td>
                                <td id="val_comentarios_1" align="center">
                                    <input type="text" id="comentarios_1" name="comentarios_1" class="tabla_kpi_text_l"
                                           maxlength="200"/>
                                </td>
                                <td width="4%">
                                    <input type="hidden" id="causas_1" name="causas_1" value=""/> 
                                    <img src="img/causas_g.png" id="img_causas_1" onclick="edit_causas(1)"/>
                                </td>
                                <td><ol id="lista_1"></ol></td>
                            </tr>
                            <tr>
                                <td id="val_nro_vagon_2" style="padding:5px">
                                    <input type="text" id="nro_vagon_2" name="nro_vagon_2" class="tabla_kpi_text_c"
                                           maxlength="4"/>
                                </td>
                                <td id="val_fec_evento_2" align="center">
                                    <input type="text" id="fec_evento_2" name="fec_evento_2" class="tabla_kpi_text_c"
                                           maxlength="10"/>
                                </td>
                                <td id="val_hor_evento_2" align="center">
                                    <input type="text" id="hor_evento_2" name="hor_evento_2" class="tabla_kpi_text_c"
                                           maxlength="5"/>
                                </td>
                                <td id="val_locomotora_2" align="center">
                                    <input type="text" id="des_locomotora_2" name="des_locomotora_2" class="tabla_kpi_text_c"
                                           maxlength="10" readonly="readonly" onclick="sel_locomotora(2)"/>
                                    <input type="hidden" id="locomotora_2" name="locomotora_2" value=""/> 
                                    <input type="hidden" id="nro_tren_2" name="nro_tren_2" value=""/> 
                                </td>
                                <td id="val_comentarios_2" align="center">
                                    <input type="text" id="comentarios_2" name="comentarios_2" class="tabla_kpi_text_l"
                                           maxlength="200" />
                                </td>
                                <td width="4%">
                                    <input type="hidden" id="causas_2" name="causas_2" value=""/> 
                                    <img src="img/causas_g.png" id="img_causas_2" onclick="edit_causas(2)"/>
                                </td>
                                <td><ol id="lista_2"></ol></td>
                            </tr>
                            <tr>
                                <td id="val_nro_vagon_3" style="padding:5px">
                                    <input type="text" id="nro_vagon_3" name="nro_vagon_3" class="tabla_kpi_text_c"
                                           maxlength="4" />
                                </td>
                                <td id="val_fec_evento_3" align="center">
                                    <input type="text" id="fec_evento_3" name="fec_evento_3" class="tabla_kpi_text_c"
                                           maxlength="10"/>
                                </td>
                                <td id="val_hor_evento_3" align="center">
                                    <input type="text" id="hor_evento_3" name="hor_evento_3" class="tabla_kpi_text_c"
                                           maxlength="5"/>
                                </td>
                                <td id="val_locomotora_3" align="center">
                                    <input type="text" id="des_locomotora_3" name="des_locomotora_3" class="tabla_kpi_text_c"
                                           maxlength="10" readonly="readonly" onclick="sel_locomotora(3)"/>
                                    <input type="hidden" id="locomotora_3" name="locomotora_3" value=""/> 
                                    <input type="hidden" id="nro_tren_3" name="nro_tren_3" value=""/> 
                                </td>
                                <td id="val_comentarios_3" align="center">
                                    <input type="text" id="comentarios_3" name="comentarios_3" class="tabla_kpi_text_l"
                                           maxlength="200" />
                                </td>
                                <td width="4%">
                                    <input type="hidden" id="causas_3" name="causas_3" value=""/> 
                                    <img src="img/causas_g.png" id="img_causas_3" onclick="edit_causas(3)"/>
                                </td>
                                <td><ol id="lista_3"></ol></td>
                            </tr>
                        </tbody>
                    </table>
                    <br/>
                    <!--<a href="#" onclick="return agregar_vagon()">M&aacute;s vagones</a>-->
                </td>
            </tr>
            <tr><td class="spacer3"></td></tr>
            <tr>
                <td>
                    <table border="0" align="center">
                        <tr>
                            <td align="center" width="150px">
                                <input type="submit" value="Guardar Vagones" style="width:120px" class="boton"/>
                            </td>
                            <td align="center" width="150px">
                                <input type="button" value="Cancelar " style="width:120px" class="boton"
                                       onclick="consultarVagonesFallaApertura()" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        <script type="text/javascript">
            $('input[name^="fec_"]').datepicker({showAnim:''});
            $('input[name^="hor_"]').ptTimeSelect({containerWidth:450});
            new Spry.Widget.ValidationTextField("val_nro_vagon_1", "integer", {isRequired:false});
            new Spry.Widget.ValidationTextField("val_nro_vagon_2", "integer", {isRequired:false});
            new Spry.Widget.ValidationTextField("val_nro_vagon_3", "integer", {isRequired:false});
        </script>
    </form>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>