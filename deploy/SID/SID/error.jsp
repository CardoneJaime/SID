<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" isErrorPage="true"
         import="java.io.CharArrayWriter, java.io.PrintWriter"%>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID - Notificaci&oacute;n de error</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
  </head>
  <body>
  
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> 
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> 
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    <c:set var="auxMenu" value="${menu.htmlMenu}" />
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
  <div class="cab_marco">
        <table>
            <tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr>
        </table>
  </div>
  <div class="marco_principal">
     <table border="0" cellpadding="0" cellspacing="0" width="100%" >
        <tr>
            <td>
                <c:out value="${auxMenu}" escapeXml="false"/>
            </td>
        </tr>
        <tr><td class="spacer1"></td></tr>
    </table>
  
    <table id="infoKpi" class="msj_alert" width="100%" cellpadding="2">    
        <tr>
            <td valign="middle" height="20px">
                <b>HA OCURRIDO UN ERROR. CONTACTE AL ADMINISTRADOR</b><br/>
            </td>                                                
        </tr>
        <tr>
            <td>
                ERROR:<br/>
                <div class="contenido_scroll" style="width:720px">
                <pre>
                    <%
                      if (exception != null) 
                      { 
                        out.println(exception.getMessage());
                        CharArrayWriter charArrayWriter = new CharArrayWriter(); 
                        PrintWriter printWriter = new PrintWriter(charArrayWriter, true); 
                        exception.printStackTrace(printWriter); 
                        out.println(charArrayWriter.toString()); 
                      } 
                    %>
                 </pre>
                 </div>
            </td>
        </tr>
    </table>
  </div>
  <div class="pie_marco">    
  </div>
  </body>
</html>