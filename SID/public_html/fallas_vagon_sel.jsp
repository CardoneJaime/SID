<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=windows-1252"%>

<jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
<c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
<c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
<c:set target="${conexion}" property="conectar" value="true"/>

<jsp:useBean id="consultarCausas" class="com.cerrejoncoal.sid.controladores.demorasEsperas.ConsultarDemorasEsperas" scope="page"/>
<c:set target="${consultarCausas}" property="conexion" value="${conexion}"/>
<c:set var="causas" value="${consultarCausas.listadoCausasVagon}"/>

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
                        <td><b>FALLAS ASOCIADAS AL VAGON</b></td>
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
            <table width="100%" cellpadding="0" cellspacing="0" class="tablesorter" id="tbl_causas"
                   style="width:95% !important" >
                <thead>
                    <tr>
                        <th width="20" align="center">...</th>
                        <th width="30" align="center">COD</th>
                        <th>DESCRIPCION</th>
                    </tr>
                </thead>
                <tfoot></tfoot>
                <tbody>
                    <c:forEach var="causa" items="${causas}">
                        <tr>
                            <td class="tag_frm" align="center">
                                <c:set var="ck" value=""/>
                                <c:forTokens delims="," var="cod_falla" items="${param.causas}">
                                    <c:if test="${cod_falla == causa['cod_falla']}">
                                        <c:set var="ck" value="checked='checked'"/>
                                    </c:if>
                                </c:forTokens>
                                
                                <input type="checkbox" id="ck_causa_<c:out value="${causa['cod_falla']}"/>" 
                                       name="ck_causa_<c:out value="${causa['cod_falla']}"/>"
                                       <c:out value="${ck}" escapeXml="false"/>/>
                            </td>
                            <td align="center">
                                <b><c:out value="${causa['cod_falla']}"/></b>
                            </td>
                            <td align="left">
                                <label id="des_falla_<c:out value="${causa['cod_falla']}"/>" for="ck_causa_<c:out value="${causa['cod_falla']}"/>">
                                    <c:out value="${causa['des_falla']}"/>
                                </label>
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
                        <input type="button" value="OK" class="boton" style="width:100px" onclick="set_causas()"/>
                    </td>
                    <td align="center" colspan="2" width="130">
                        <input type="button" value="Cancelar" class="boton" style="width:100px" onclick="cerrar_pop()"/>
                    </td>
                </tr>
                <tr><td class="espacio1" colspan="2"></td></tr>
            </tbody>
        </table>
    
  </body>
</html>