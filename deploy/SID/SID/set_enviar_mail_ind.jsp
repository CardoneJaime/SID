<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>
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
    
    <jsp:useBean id="f" class="com.cerrejoncoal.sid.utils.SubirArchivo" scope="page"/>
    <c:set target="${f}" property="request" value="${pageContext.request}"/>
        
    <jsp:useBean id="mail" class="com.cerrejoncoal.sid.ws.generales.GeneralesWS"/>
    <c:set target="${f}" property="nomParametro" value="asunto"/>
    <c:set target="${mail}" property="mailAsunto" value="${f.valorParametro}"/>
    <c:set target="${f}" property="nomParametro" value="para"/>
    <c:set target="${mail}" property="para" value="${f.valorParametro}"/>
    <c:set target="${f}" property="nomParametro" value="remitente"/>
    <c:set target="${mail}" property="mailRemitente" value="${f.valorParametro}"/>
    
    <c:set target="${f}" property="nomParametro" value="importancia"/>
    <c:set target="${mail}" property="importancia" value="${f.valorParametro}"/>
    <c:set target="${f}" property="nomParametro" value="html_contenido"/>
    <c:set target="${mail}" property="htmlContenido" value="${f.valorParametro}"/>
    
    <c:set target="${f}" property="nomParametro" value="mensaje"/>
    <c:set target="${mail}" property="htmlContenido" value="${f.valorParametro}"/>
    
    <c:set target="${f}" property="nomParametro" value="can_adj"/>
    <c:set var="can_adj" value="${f.valorParametro}"/>
    
    <c:forEach var="i" begin="1" end="${can_adj}" varStatus="j">
    
        <c:set target="${f}" property="nomParametro" value="ruta_adj_${i}"/>
        <c:set target="${mail}" property="rutaAdjunto" value="${f.valorParametro}"/>
        
        <c:set target="${f}" property="nomParametro" value="mimetype_adj_${i}"/>
        <c:set target="${mail}" property="mimeTypeAdjunto" value="${f.valorParametro}"/>
        
        <c:set target="${f}" property="nomParametro" value="nom_adjunto_${i}"/>
        <c:set target="${mail}" property="nombreAdjunto" value="${f.valorParametro}"/>
        
        <c:set target="${f}" property="nomParametro" value="archivo_adjunto_${i}"/>
        <c:if test="${not empty f.inputStreamParametro}">
            <c:set target="${mail}" property="archivoAdjunto" value="${f.inputStreamParametro}"/>
        </c:if>
        
    </c:forEach>
    
    <c:set target="${f}" property="nomParametro" value="can_cont"/>
    <c:set var="can_cont" value="${f.valorParametro}"/>
    
    <c:forEach var="i" begin="1" end="${can_cont}" >
    
        <c:set target="${f}" property="nomParametro" value="ruta_html_${i}"/>
        <c:set target="${mail}" property="rutaContenido" value="${f.valorParametro}"/>
            
        <c:set target="${f}" property="nomParametro" value="archivo_contenido_${i}"/>
        <c:if test="${not empty f.inputStreamParametro}">
            <c:set target="${mail}" property="archivoContenido" value="${f.inputStreamParametro}"/>
        </c:if>
    </c:forEach>
    
    <c:set target="${mail}" property="enviarMail" value="true"/>
    
    <c:choose>
        <c:when test="${empty mail.msjError}">
            <jsp:useBean id="log" class="com.cerrejoncoal.sid.controladores.InsertarEnvioMailLog"/>
            <c:set target="${log}" property="conexion" value="${conexion}"/>
            <c:set target="${f}" property="nomParametro" value="id_envio"/>
            <c:set target="${log}" property="idEnvio" value="${f.valorParametro}"/>
            <c:set target="${log}" property="usrLog" value="${sessionScope.usuario}"/>
            <c:set target="${log}" property="destinatarios" value="${mail.para}"/>
            <c:set target="${log}" property="desLog" value="Remitente: ${mail.mailRemitente},Adjunto: ${mail.rutaAdjunto},Html: ${mail.htmlContenido}"/>
            <c:set target="${log}" property="insertar" value="true"/>
        </c:when>
    </c:choose>
    <c:set target="${conexion}" property="cerrarConexion" value="true" />
    
    <c:choose>
        <c:when test="${empty mail.msjError}">
            <c:redirect url="msj_enviar_mail_ind.jsp">
                <c:param name="asunto" value="${mail.mailAsunto}"/>
            </c:redirect>
        </c:when>
        <c:otherwise>
            <c:set var="asunto" value="${mail.mailAsunto}" scope="request"/>
            <c:set var="msjError" value="${mail.msjError}" scope="request"/>
            <jsp:forward page="/msj_enviar_mail_ind.jsp"/>
        </c:otherwise>
    </c:choose>
  </body>
</html>