<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Edición de Límite Endoso</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />

    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script type="text/javascript">
    </script>    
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
    
    <jsp:useBean id="consultarLimite" class="com.cerrejoncoal.sid.controladores.ConsultarLimitesEndoso"/>
    <c:set target="${consultarLimite}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarLimite}" property="codLimiteBusqueda" value="${param.codLimiteEndoso}"/>
    <c:set var="limite" value="${consultarLimite.limiteEndoso}"/>
    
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
                    <table  width="100%" class="msj_info" cellspacing="2">
                        <tr>
                            <td>
                                <b>INFORMACION GENERAL DEL LIMITE DE ENDOSO.</b>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <label><b>DESCRIPCION ACTIVIDAD:</b> </label>
                                       <c:out value="${limite.desActividad}"/> 
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <label><b>HORA LIMITE ACTUAL:</b> </label>
                                <c:out value="${limite.horaLimite}"/>
                            </td>
                        </tr>
                        <c:if test="${limite.indActExtLimite=='S'}">
                            <tr>
                                <td align="center">
                                    <label><b>EXTENSION ACTIVA:</b> </label>
                                    <c:out value="${limite.horaExtLimite}"/>
                                </td>
                            </tr>
                        </c:if>
                        <tr>
                            <td>
                                <label><b>REGISTRO:</b></label> 
                                <c:out value="${limite.usrRegistro}"/> 
                                <c:out value="${limite.fecRegistro}"/>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td valign="bottom" height="20px">
                    <a href="#" onclick="javascript:history.back();">
                    <img src="img/atras.png" alt="Volver" align="middle"/> Volver a los l&iacute;mites de endoso
                    </a>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <form id="frm_editar" action="set_editar_lim_endoso.jsp" method="post">
                        <table border="0" width="99.5%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="15px" width="100px">
                                    HORA LIMITE
                                </td>
                                <td valign="middle">
                                     <select id="hora" name="hora" style="text-align:center;">
                                        <option value=""></option>
                                        <c:forEach var="i" begin="1" end="23">
                                            <option value="<fmt:formatNumber type="number" value="${i}" pattern="00" />">
                                                <fmt:formatNumber type="number" value="${i}" pattern="00" />
                                            </option>
                                        </c:forEach>
                                    </select>
                                    :                                    
                                    <select id="minutos" name="minutos" style="text-align: center;">
                                        <option value=""></option>
                                        <c:forEach var="i" begin="0" end="55" step="5">
                                            <option value="<fmt:formatNumber type="number" value="${i}" pattern="00" />">
                                                <fmt:formatNumber type="number" value="${i}" pattern="00" />
                                            </option>
                                        </c:forEach>
                                    </select>

                                </td>
                                <td align="right">
                                    <input type="hidden" id="codLimiteEndoso" name="codLimiteEndoso" value="<c:out value="${limite.codLimiteEndoso}"/>"/>
                                    <input type="submit" id="editar" value="Editar Limite Endoso" class="boton"/>
                                </td>
                            </tr>
                            <tr>
                                
                            </tr>
                            <tr><td class="spacer1_5" colspan="4"></td></tr>
                        </table>
                        
                    </form>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>