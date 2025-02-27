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
    
    <jsp:useBean id="consultarPlanes" class="com.cerrejoncoal.sid.controladores.planesMDC.ConsultarPlanesMDC"/>
    <c:set target="${consultarPlanes}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarPlanes}" property="fechaBusqueda" value="${param.fechaPlan}"/>
    <c:set target="${consultarPlanes}" property="tipoPlanBusqueda" value="${param.tipoPlan}"/>
    <c:set var="logEventos" value="${consultarPlanes.logPlanes}"/>
    <table border="0" class="msj_info">
        <tr>
            <td valign="top" height="20px">
                <b>LOG DE PLANES AJUSTADOS PARA EL DIA: </b><c:out value="${param.fechaPlan}"/>
            </td>
        </tr>
    </table>
    <br/>
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr>
            <td valign="top">
                <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun" width="100%">
                    <tr>
                        <th align="center" width="130px">Fec. Log</th>
                        <th align="center" width="80px">Usuario</th>
                        <th align="center">Material</th>
                        <th align="center" >Descripci&oacute;n</th>
                        <th align="center">Acci&oacute;n</th>
                    </tr>
                    <c:forEach var="aux" items="${logEventos}">
                        <tr>
                            <td align="center"><c:out value="${aux['fec_log']}"/></td>
                            <td align="center" width="80px"><c:out value="${aux['usuario']}"/></td>
                            <td><c:out value="${aux['des_kpi']}"/></td>
                            <td><c:out value="${aux['des_log']}"/></td>
                            <td align="center" width="80px"><c:out value="${aux['accion']}"/></td>
                        </tr>
                    </c:forEach>
                </table>
            </td>
        </tr>
    </table>
    <table border="0" cellpadding="0" cellspacing="0" align="center">
        <tr><td class="spacer1" colspan="3"></td></tr>
        <tr>
            <td width="180px" align="center" valign="middle">
                <input type="button" value="Ver Planes" class="boton" style="width:130px"
                       onclick="consultarPlanes('<c:out value="${param.tipoPlan}"/>')" />
            </td>
        </tr>
    </table>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>