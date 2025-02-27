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
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="request" value="<%=request%>" /> 
    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    <c:set var="auxMenu" value="${menu.htmlMenu}"/>
    
    <jsp:useBean id="nuevoBuque" class="com.cerrejoncoal.sid.beans.buquesSuministro.SlateProgramadoBean"/>
    
    <c:set target="${nuevoBuque}" property="nomBuque" value="${param.nomBuque}"/>
    <c:set target="${nuevoBuque}" property="fecLlegada" value="${param.fecLlegada} ${param.horLlegada}"/>
    <c:set target="${nuevoBuque}" property="fecSalidaBuque" value="${param.fecSalidaBuque} ${param.horSalidaBuque}"/>
    <c:set target="${nuevoBuque}" property="estado" value="${param.estado}"/>
    <c:set target="${nuevoBuque}" property="tipo" value="${param.tipo}"/>
    <c:set target="${nuevoBuque}" property="usrRegistro" value="${sessionScope.usuario}"/>
    <c:set target="${nuevoBuque}" property="indBuque" value="OTROS"/>
    
    <jsp:useBean id="insertar" class="com.cerrejoncoal.sid.controladores.buquesSuministro.InsertarProgramacionBuque"/>
    <c:set target="${insertar}" property="conexion" value="${conexion}" />
    <c:set target="${insertar}" property="nuevoBuqueProgramado" value="${nuevoBuque}" />
    
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
    <c:choose>
        <c:when test="${insertar.numBuquesInsertados > 0}">
            <div style="text-align:center;width:100%">
                <table border="0" width="695px" cellpadding="0" cellspacing="0" style="padding:4px">
                    <tr>
                        <td height="170px">
                                <span class="aviso_ok">
                                    <b>SE HA REGISTRADO EL BUQUE
                                    <c:out value="${nuevoBuque.slate} - ${nuevoBuque.nomBuque}"/>, FECHA: <c:out value="${nuevoBuque.fecLlegada}"/></b><br/>
                                </span>
                                <br/>
                                <p align="center">
                                    <input type="button" value="Nueva Programaicion" class="boton2" onclick="cargarNuevoBuqueOtro()"/>
                                </p>
                        </td>
                        <td align="right" width="20px" valign="top">
                            <img src="img/cerrar.png" alt="Cerrar nuevo / Edici&oacute;n" 
                                 title="Cerrar nuevo / Edici&oacute;n"/ onclick="datosOtrosUp.start()"
                                 style="cursor:pointer" />
                        </td>
                    </tr>
                </table>
            </div>
            <script type="text/javascript">
                consultarOtrosBuques();
            </script>
        </c:when>
        <c:otherwise>
            <div class="msj_alert">
                <table border="0" cellspacing="0" cellpadding="4" width="100%">
                    <tr>
                        <td valign="middle" height="30px">
                            <b>NO FUE PROSIBLE REGISTRAR EL BUQUE <c:out value="${param.slate} - ${param.nomBuque}"/></b>
                        </td>
                    </tr>
                    <tr>
                        <td>ERROR : <br/><c:out value="${insertar.msjError}"/></td>
                    </tr>
                    <tr>
                        <td valign="bottom" height="20px">
                            <a href="prog_buques_suministro.jsp">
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