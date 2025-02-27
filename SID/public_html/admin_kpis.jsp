<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Administración de Actividades</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/tablesorter/style.css"  rel="stylesheet" type="text/css" />
    
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script language="JavaScript" type="text/JavaScript" src="js/jquery.js"></script>
    <script language="JavaScript" type="text/JavaScript" src="js/jquery.tablesorter.js"></script>
    
    <script type="text/javascript">
    </script>    
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
    
  </head>

  <body>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/>
    <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/>
    <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}">
    <c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/>
    </c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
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
    <c:set var="auxMenu" value="${menu.htmlMenu}"/>
    
    <jsp:useBean id="consultar" class="com.cerrejoncoal.sid.controladores.ConsultarKpis"/>
    <c:set target="${consultar}" property="conexion" value = "${conexion}"/>                    
    <c:set var="kpis" value="${consultar.kpis}"/>
    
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
            <tr><td class="spacer2"></td></tr>
            <tr>
                <td>
                    <div class="opc_admin">
                        <table border="0" width="100%"  cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">
                                    INDICADORES
                                </td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/kpis.png" alt="Indicadores" />
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    Consulta y modificación de nombres, unidades y formato de indicadores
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
                                INDICADORES REGISTRADOS (<c:out value="${consultar.numKpisConsultados}"/>)
                            </td>
                        </tr>
                    </table>
                    <table class="tablesorter" width="100%" cellspacing="1">
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>NOMBRE</th>
                            <th>UND</th>
                            <th>FORMATO</th>
                            <th>VLR. MIN</th>
                            <th>VLR. MAX</th>
                            <th>EDIT</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="aux" items="${kpis}">
                            <tr>
                                <td align="center"><c:out value="${aux.idKpi}"/></td>
                                <td align="left"><c:out value="${aux.desKpi}"/></td>
                                <td align="center"><c:out value="${aux.und}"/></td>
                                <td align="center"><c:out value="${aux.formato}"/></td>
                                <td align="center">
                                    <c:if test="${aux.indValidacion=='S'}">
                                        <fmt:formatNumber type="number" value="${aux.valorMin}" pattern="${aux.formato}" />
                                    </c:if>
                                </td>
                                <td align="center">
                                    <c:if test="${aux.indValidacion=='S'}">
                                        <fmt:formatNumber type="number" value="${aux.valorMax}" pattern="${aux.formato}" />
                                    </c:if>    
                                </td>
                                <td align="center">
                                    <a href="editar_kpi.jsp?<c:out value="idKpi=${aux.idKpi}"/>">
                                    <img src="img/editar.png" alt="Editar <c:out value="${aux.desKpi}"/>"/>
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
    <script type="text/javascript">
        $.tablesorter.defaults.widgets = ['zebra'];
        $(".tablesorter").tablesorter({
                headers:{6:{sorter:false}}//No ordenar por icono
        });
    </script>    
    
  </body>
</html>