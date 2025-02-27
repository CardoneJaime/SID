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
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarVagones" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarDemorasEsperas"/>
    <c:set target="${consultarVagones}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarVagones}" property="fechaBusqueda" value="${param.fecha}"/>
    <c:set target="${consultarVagones}" property="condiciones" value=" AND COD_EQUIPO ='${param.equipo}'"/>
    <c:set var="vagones" value="${consultarVagones.vagonesEsperasDia}"/>
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                Vagones sin abrir del tren <b><c:out value="${param.tren}"/></b> para la fecha/hora <b><c:out value="${param.fecha}"/></b>
            </td>
        </tr>
    </table>
 
    <form action="set_editar_vagones_esperas_dia.jsp" id="frm_editar" method="post"
          onsubmit="return validar_edicion()"  >
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            
            <c:if test="${not empty vagones}">
                <tr>
                    <td>
                        <b>Vagones actuales</b><hr width="30%"/>
                        <c:forEach var="vagon" items="${vagones}">
                            <div style="padding:0 0 5px 0">
                                <c:out value="${vagon.nroVagon}"/> &nbsp; &nbsp; 
                                <span class="no_data"> Digitado por <c:out value="${vagon.usrDigitador}"/> (<c:out value="${vagon.fecDigitacion}"/>)</span>
                                 &nbsp; 
                                <label>
                                    <input type="checkbox" id='del_vagon_<c:out value="${vagon.nroVagon}"/>' 
                                           name='del_vagon_<c:out value="${vagon.nroVagon}"/>' 
                                           value='<c:out value="${vagon.fechaEvento};${vagon.codEquipo}"/>'
                                           style="vertical-align:middle"/>
                                    Eliminar
                                </label>
                            </div>
                        </c:forEach>
                    </td>
                </tr>
                <tr><td class="spacer1_5"></td></tr>
            </c:if>
            <tr>
                <td>
                    <b>Nuevos Vagones</b><hr width="30%"/>
                    <div style="width:80px" id="val_nro_vagon_1">
                        <input type="text" id="nro_vagon_1" name="nro_vagon_1" class="tabla_kpi_text_c"/>
                    </div>
                    <br/>
                    <div style="width:80px" id="val_nro_vagon_2">
                        <input type="text" id="nro_vagon_2" name="nro_vagon_2" class="tabla_kpi_text_c"/>
                    </div>
                    <br/>
                    <div style="width:80px" id="val_nro_vagon_3">
                        <input type="text" id="nro_vagon_3" name="nro_vagon_3" class="tabla_kpi_text_c"/>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer3"></td></tr>
            <tr>
                <td>
                    <table border="0" align="center">
                        <tr>
                            <td align="center" width="150px">
                                <input type="hidden" id="fecha" name="fecha" value="<c:out value = "${param.fecha}"/>" />
                                <input type="hidden" id="equipo" name="equipo" value="<c:out value = "${param.equipo}"/>" />
                                <input type="submit" value="Actualizar Vagones" style="width:120px" class="boton"/>
                            </td>
                            <td align="center" width="150px">
                                <input type="button" value="Cancelar " style="width:120px" class="boton"
                                       onclick="consultarDemorasDia()" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        <script type="text/javascript">
            new Spry.Widget.ValidationTextField("val_nro_vagon_1", "integer", {isRequired:false});
            new Spry.Widget.ValidationTextField("val_nro_vagon_2", "integer", {isRequired:false});
            new Spry.Widget.ValidationTextField("val_nro_vagon_3", "integer", {isRequired:false});
        </script>
    </form>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>