<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Env&iacute;o de Indicadores</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <link href="css/tablesorter/style.css"  rel="stylesheet" type="text/css" />
    
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script> 
    <script language="javascript" type="text/javascript" src="js/SpryUtils.js"></script> 
    <script language="JavaScript" type="text/JavaScript" src="js/jquery.js"></script>
    <script language="JavaScript" type="text/JavaScript" src="js/jquery.tablesorter.js"></script>
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
    
  </head>

  <body>
    
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="5" />
    
    <c:if test="${empty sessionScope.usuario}"> <c:set  target="${conexion}" property="cerrarConexion" value="true" /> <c:redirect url="msj.jsp"> <c:param name="caso" value="NO_IDENTIFICADO"/> </c:redirect> </c:if> <c:if test="${sesion.usuarioActividad == false}">
        <c:set  target="${conexion}" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="NO_AUTORIZADO"/>
        </c:redirect>
    </c:if>
    
    <c:if test="${sesion.actividadActiva == false}">
        <c:set  target="${conexion}" property="cerrarConexion" value="true" />
        <c:redirect url="msj.jsp">
            <c:param name="caso" value="ACT_INACTIVA"/>
        </c:redirect>
    </c:if>
  
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    
    <jsp:useBean id="mail" class="com.cerrejoncoal.sid.controladores.ConsultarEnvioMailIndicadores"/>
    <c:set target="${mail}" property="conexion" value="${conexion}"/>
    
    <c:set var="envios" value="${mail.datosEnvioMail}"/>
    
    <div class="cab_marco">
        <table>
            <tr><td>Usuario: <c:out value="${sessionScope.usuario}"/></td></tr>
        </table>
    </div>
    <div class="marco_principal">
        <table border="0" cellpadding="0" cellspacing="0" width="100%" >
            <tr>
                <td>
                    <c:out value="${menu.htmlMenu}" escapeXml="false"/>
                </td>
            </tr>
            <tr><td class="spacer2"></td></tr>
            <tr>
                <td>
                    <div class="opc_admin">
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">
                                    ENVIO DE INDICADORES
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/mail.png" alt="" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Env&iacute;o de correo de indicadores diarios.
                                </td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <table border="0" width="100%">
                        <tr>
                            <td class="titulo1" valign="middle" height="25px">
                                REPORTES REGISTRADOS (<c:out value="${mail.numConsultados}"/>)
                            </td>
                            <td valign="middle" width="80px" align="right">
                                <img src="img/add_evento.png" alt="Nuevo envio"/>
                            </td>
                            <td class="titulo1" width="80px" align="right" valign="middle">
                                <a href="nuevo_mail_ind.jsp" class="nuevo">Nuevo Env&iacute;o</a>
                            </td>
                        </tr>
                    </table>
                    <table  class="tablesorter" width="100%" cellspacing="1">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>ASUNTO</th>
                                <th>DESTINATARIOS</th>
                                <th>UBICACION ADJ</th>
                                <th>IMPORT.</th>
                                <th>...</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="aux" items="${envios}">
                                <tr>
                                    <td align="center"><c:out value="${aux['id']}"/></td>
                                    <td style="word-wrap: break-word;width:200px;"><c:out value="${aux['asunto']}"/></td>
                                    <td style="word-wrap: break-word;width:200px;">
                                        <c:forTokens delims=";" var="dest" items="${aux['destinatarios']}">
                                            <c:out value="${dest}"/><br/>
                                        </c:forTokens>
                                    </td>
                                    <td style="word-wrap: break-word;width:200px;"><c:out value="${aux['ubicacion_adj']}"/></td>
                                    <td align="center"><c:out value="${aux['importancia']}"/></td>
                                    <td align="center">
                                        <a href="admin_mail_ind_det.jsp?id=<c:out value="${aux['id']}"/>">
                                        <img src="img/editar.png" alt="Ver detalles"/>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    <script type="text/javascript">
        $.tablesorter.defaults.widgets = ['zebra'];
        $(".tablesorter").tablesorter({
                headers:{5:{sorter:false}}//No ordenar por icono
        });
    </script>    
  </body>
</html>