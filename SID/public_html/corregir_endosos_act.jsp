<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Consulta de Endosos</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/endosos.js" type="text/javascript"></script>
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
    <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    
    <c:set target="${endosos}" property="conexion" value="${conexion}"/>
    <c:set target="${endosos}" property="codEndosoBusqueda" value="${param.cod_endoso}"/>
    <c:set var="endoso" value="${endosos.endosoActividad}"/>
    <c:set var="auxKpis" value="${endosos.detallesEndoso}"/>
    <div class="tab_endosos">
        <table width="100%" border="0" cellpadding="0" cellspacing="0">
            <tr>
                <td valign="top">
                    <table id="infoKpi" class="msj_info" width="100%" cellpadding="2">
                        <tr><td valign="middle"><b>INFORMACION GENERAL</b><br/></td></tr>
                        <tr><td>Fecha Kpi: <c:out value="${endoso.fecKpi}"/></td></tr>
                        <tr><td>Endosado por: <c:out value="${endoso.usrEndoso}"/><br/></td></tr>
                        <tr><td>Fecha de endoso: <c:out value="${endoso.fecEndoso}"/></td></tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td valign="top">
                    <br/>&nbsp;
                    <form id="frm_corregir_endoso" action="set_corregir_endosos_act.jsp" method="post"
                          style="padding:0;margin:0;" onsubmit="return set_corregir()">
                        <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                            <tr>
                                <td colspan="2"><div class="titulo1">INDICADOR</div></td>
                                <th align="right" width="100px">VLR ENDOSADO</th>
                                <th align="right" width="100px">VLR COREGIDO</th>
                                <c:if test="${not empty param.admin}">
                                    <th align="center" width="30">&nbsp;</th>
                                </c:if>
                            </tr>
                            <c:forEach var="aux" items="${auxKpis}">
                                <c:if test="${aux.idKpi == param.id_kpi}">
                                    <c:set var="justificacion" value="${aux.comCorreccion}"/>
                                    <tr>
                                        <th width="205px" align="left"><c:out value="${aux.desKpi}"/></th>
                                        <th width="50px" align="center"><c:out value="${aux.und}"/></th>
                                        <td align="right">
                                            <fmt:formatNumber type="number" value="${aux.valorKpi}" pattern="${aux.formato}" />
                                        </td>
                                        <td align="right">
                                            <span id="valVlrCorregido">
                                                <input type="text" id='vlr_corregido' 
                                                       name='vlr_corregido' class="tabla_kpi_text_r"
                                                       value="<c:out value="${aux.valorCorregido}"/>" />
                                            </span>
                                            <script type="text/javascript">
                                                new Spry.Widget.ValidationTextField("valVlrCorregido","real",{isRequired:false});
                                            </script>
                                        </td>
                                    </tr>
                                </c:if>
                            </c:forEach>
                        </table>
                        <br/><br/>
                        <b>JUSTIFICACION</b><br/>
                        <span id="valJustificacion">
                            <textarea id="com_correccion" name="com_correccion" cols="63" rows="3"
                                      ><c:out value="${justificacion}"/></textarea><br/>
                        </span>
                        <script type="text/javascript">
                            var valJustificacion = new Spry.Widget.ValidationTextarea("valJustificacion", {isRequired:true});
                        </script>
                        <br/><br/>
                        <input type="hidden" id="cod_endoso" name="cod_endoso" value="<c:out value="${endoso.codEndoso}"/>"/>
                        <input type="hidden" id="id_kpi" name="id_kpi" value="<c:out value="${param.id_kpi}"/>"/>
                        <input type="submit" id="editar" value="Corregir Indicador" class="boton"/>
                    </form>
                </td>
            </tr>
        </table>
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>