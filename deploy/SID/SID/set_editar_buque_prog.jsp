<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Programación de Buques</title>
       
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
  </head>
  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>    
        
    <jsp:useBean id="buqueEdicion" class="com.cerrejoncoal.sid.beans.programacionBuques.SlateProgramadoBean"/>
    
    <c:set target="${buqueEdicion}" property="codSlate" value="${param.codSlate}"/>
    <c:set target="${buqueEdicion}" property="nombreBuque" value="${param.nombreBuque}"/>
    <c:set target="${buqueEdicion}" property="rataCargue" value="${param.rataCargue}"/>
    <c:set target="${buqueEdicion}" property="fechaIniCarguePlan" value="${param.fechaIniCarguePlan} ${param.horaIniCarguePlan}"/>
    <c:set target="${buqueEdicion}" property="fechaIngreso" value="${param.fechaIngreso}"/>
    <c:set target="${buqueEdicion}" property="estado" value="${param.estado}"/>
    <c:set target="${buqueEdicion}" property="ordenCargue" value="${param.ordenCargue}"/>
    <c:set target="${buqueEdicion}" property="tipoCarbon" value="${param.tipoCarbon}"/>
    <c:set target="${buqueEdicion}" property="usrDigitador" value="${sessionScope.usuario}"/>
    
    <jsp:useBean id="editar" class="com.cerrejoncoal.sid.controladores.programacionBuques.EditarProgramacionBuque"/>
    <c:set target="${editar}" property="conexion" value="${conexion}" />
    <c:set target="${editar}" property="buqueProgramadoEdicion" value="${buqueEdicion}" />
    
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
    <c:choose>
        <c:when test="${editar.numBuquesEditados > 0}">
            <div style="text-align:center;width:100%">
                <span class="aviso_ok">
                    <b>SE HA ACTUALIZADO EL BUQUE
                    <c:out value="${buqueEdicion.codSlate} - ${buqueEdicion.nombreBuque}"/></b><br/>
                </span>
            </div>
            <script type="text/javascript">
                consultarBuques();
            </script>
        </c:when>
        <c:otherwise>
            <div class="msj_alert">
                <table border="0" cellspacing="0" cellpadding="4" width="100%">
                    <tr>
                        <td valign="middle" height="30px">
                            <b>NO FUE PROSIBLE ACTUALIZAR EL BUQUE <c:out value="${param.codSlate} - ${param.nombreBuque}"/></b>
                        </td>
                    </tr>
                    <tr>
                        <td>ERROR : <br/><c:out value="${editar.msjError}"/></td>
                    </tr>
                    <tr>
                        <td valign="bottom" height="20px">
                            <a href="programacion_buques.jsp?">
                            <img src="img/atras.png" alt="Volver" align="middle"/> Volver a programaci&oacute;n de buques
                            </a>
                        </td>
                    </tr>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
    
  </body>
</html>