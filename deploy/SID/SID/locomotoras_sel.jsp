<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=windows-1252"%>

<jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
<c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
<c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
<c:set target="${conexion}" property="conectar" value="true"/>

<jsp:useBean id="consultarLoc" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarDemorasEsperas" scope="page"/>
<c:set target="${consultarLoc}" property="conexion" value="${conexion}"/>
<c:set target="${consultarLoc}" property="fechaBusqueda" value="${param.fechaConsulta}"/>
<c:set var="locomotoras" value="${consultarLoc.locomotorasMtk}"/>

<c:set target="${conexion}" property="cerrarConexion" value="true"/>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID::Vagones</title>
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
        <div class="titulo_pop">
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <thead></thead>
                <tfoot></tfoot>
                <tbody>
                    <tr>
                        <td><b>SELECCIONE LA LOCOMOTORA ASOCIADA AL VAGON</b></td>
                        <td width="20px" align="center">
                            <img src="img/cerrar_pop.png" alt="Cerrar" 
                                 style="cursor:pointer" onclick="cerrar_pop()"/>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        <br/>
        <div class="contenido_scroll" style="height:300px;padding:5px;padding-top:0;">
            <table width="100%" cellpadding="0" cellspacing="0" class="tablesorter" id="tbl_locomotoras"
                   style="width:95% !important" >
                <thead>
                    <tr>
                        <th width="33%" height="20">TREN</th>
                        <th width="33%" height="20">FEC. SALIDA</th>
                        <th>LOCOMOTORA</th>
                    </tr>
                </thead>
                <tfoot></tfoot>
                <tbody>
                    <c:forEach var="loc" items="${locomotoras}">
                        <tr>
                            <td align="center" height="20"><c:out value="${loc['cod_tren']}"/></td>
                            <td align="center"><c:out value="${loc['fec_salida']}"/></td>
                            <td align="center">
                                <a href="javascript:set_locomotora('${loc['cod_tren']}','${loc['locomotoras']}')"
                                   style="text-decoration:none;font-size:11px" >
                                    <c:out value="${loc['locomotoras']}"/>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
        <table align="center">
            <thead></thead>
            <tfoot></tfoot>
            <tbody>
                <tr><td class="spacer1" colspan="2"></td></tr>
                <tr>
                    <td align="center" colspan="2" width="130">
                        <input type="button" value="Cancelar" class="boton" style="width:100px" onclick="cerrar_pop()"/>
                    </td>
                </tr>
                <tr><td class="espacio1" colspan="2"></td></tr>
            </tbody>
        </table>
        <script type="text/javascript">
            $.tablesorter.defaults.widgets = ['zebra'];
            $(".tablesorter").tablesorter();
        </script>    
  </body>
</html>