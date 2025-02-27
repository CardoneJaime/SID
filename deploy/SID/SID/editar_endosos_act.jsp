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
    <c:choose>
    <c:when test="${(not empty param.codActividadEndoso)&&(not empty param.fechaKpi)}">
        <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
        <jsp:useBean id = "endosos" class = "com.cerrejoncoal.sid.controladores.ConsultarEndosos" scope="page" />
        <c:set target="${conexion}" property="nombreDb" value="DBSID" />
        <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
        
        <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
        <c:set target="${sesion}" property="conexion" value="${conexion}" />
        <c:set target="${sesion}" property="request" value="<%=request%>" />
        
        <c:set target="${endosos}" property="conexion" value="${conexion}"/>
        <c:set target="${endosos}" property="codActividadBusqueda" value="${param.codActividadEndoso}"/>
        <c:set target="${endosos}" property="fechaBusqueda" value="${param.fechaKpi}"/>
        
        <c:set var="endoso" value="${endosos.endosoActividad}"/>
        
        <jsp:useBean id="getJustificaciones" class="com.cerrejoncoal.sid.controladores.ConsultarJustificacionesEdicionEndoso" scope="page"/>
        <c:set target="${getJustificaciones}" property="conexion" value="${conexion}"/>
        <c:set var="justificaciones" value="${getJustificaciones.justificacionesEdicionEndoso}" scope="page"/>
        
        
        <c:choose>
            <c:when test="${not empty endoso}">
                <jsp:useBean id="getEdiciones" class="com.cerrejoncoal.sid.controladores.ConsultarEdicionesEndoso" scope="page"/>
                <c:set target="${getEdiciones}" property="conexion" value="${conexion}"/>
                <c:set target="${getEdiciones}" property="condiciones" value=" AND EDIT.COD_ENDOSO = ${endoso.codEndoso}"/>
                <c:set var="ediciones" value="${getEdiciones.edicionesEndoso}" scope="page"/>
                <c:set var="numEdiciones" value="${getEdiciones.numEdicionesConsultadas}" scope="page"/>
                
                <c:set target="${endosos}" property="codEndosoBusqueda" value="${endoso.codEndoso}"/>
                <c:set var="auxKpis" value="${endosos.detallesEndoso}"/>
                <div class="tab_endosos">
                    <table border="0" cellpadding="0" cellspacing="0" width="100%" >
                        <tr>
                            <td>
                                <table width="100%" border="0" cellpadding="0" cellspacing="0">
                                    <tr>
                                        <td valign="top">
                                            <table id="infoKpi" class="msj_info" width="100%" cellpadding="2">
                                                <tr>
                                                    <td valign="middle">
                                                        <b>INFORMACION GENERAL</b><br/>
                                                    </td>                                                
                                                </tr>
                                                <tr>
                                                    <td>
                                                        Fecha Kpi: <c:out value="${endoso.fecKpi}"/>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>Endosado por: <c:out value="${endoso.usrEndoso}"/><br/></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        Fecha de endoso: <c:out value="${endoso.fecEndoso}"/>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="top">
                                            <br/>&nbsp;
                                            <c:choose>
                                                <c:when test="${endosos.numDetallesEncontrados>0}">
                                                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi">
                                                        <tr>
                                                            <td colspan="2"><div class="titulo1">INDICADORES</div></td>
                                                            <th align="right" width="100px">D&iacute;a</th>
                                                            <th align="right" width="100px">Mes</th>
                                                            <th align="right" width="100px">A&ntilde;o</th>
                                                        </tr>
                                                        <c:forEach var="aux" items="${auxKpis}">
                                                            <tr>
                                                                <th width="205px" align="left"><c:out value="${aux.desKpi}"/></th>
                                                                <th width="50px" align="center"><c:out value="${aux.und}"/></th>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux.valorKpi}" pattern="${aux.formato}" />
                                                                </td>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux.valorMes}" pattern="${aux.formato}" />
                                                                </td>
                                                                <td align="right">
                                                                    <fmt:formatNumber type="number" value="${aux.valorYear}" pattern="${aux.formato}" />
                                                                </td>
                                                            </tr>                                                    
                                                        </c:forEach>
                                                    </table>
                                                </c:when>
                                                <c:otherwise>
                                                    <div style="height:70px">NO SE ENCONTRARON LOS DETALLES DEL ENDOSO</div>
                                                </c:otherwise>
                                            </c:choose>                                
                                        </td>
                                    </tr>
                                    <tr>
                                        <td valign="top">
                                            <br/><br/>
                                            <b>OBSERVACIONES</b><br/>
                                            <span id="val_observaciones">
                                                <textarea id="observaciones" name="observaciones" cols="63" rows="3"
                                                          readonly="readonly"
                                                          ><c:out value="${endoso.comentarios}"/></textarea><br/>
                                            </span>
                                            <script type="text/javascript">
                                                //var val_observaciones = new Spry.Widget.ValidationTextarea("val_observaciones", {maxChars:200,isRequired:false});
                                            </script>
                                        </td>
                                    </tr>
                                </table>
                                <c:if test="${numEdiciones > 0}">
                                    <br/><br/>
                                    <b>HISTORIAL DE EDICIONES</b>
                                     <table border="0" cellpadding="0" cellspacing="1" class="tabla_comun_small" width="100%">
                                        <tr>
                                            <th align="center">HORA ANT</th>
                                            <th align="center" >NUEVA HORA</th>
                                            <th align="center" >JUSTIFICACION</th>
                                            <th align="center" >EDITADO POR</th>
                                            <th align="center" >FEC. EDICION</th>
                                        </tr>
                                        <c:forEach var="edit" items="${ediciones}">
                                          <tr>   
                                            <td align="center"><c:out value="${edit.horaEndosoAnt}"/></td>
                                            <td align="center"><c:out value="${edit.horaEndoso}"/></td>
                                            <td><c:out value="${edit.desJustificacion}"/></td>
                                            <td align="center"><c:out value="${edit.usrEdicion}"/></td>
                                            <td align="center"><c:out value="${edit.fecEdicion}"/></td>
                                          </tr>  
                                        </c:forEach>
                                    </table>
                                </c:if>
                                <br/><br/>
                                <b>EDICION DE ENDOSO</b>
                                <form id="frmEditar" action="set_editar_endosos_act.jsp" method="post"
                                      onsubmit="return validar()" style="padding:0;margin-top:2px;">
                                    <table border="0" cellpadding="0" cellspacing="1" class="tabla_kpi" width="100%">
                                        <tr>
                                            <th align="left" width="150px">Nueva hora de endoso</th>
                                            <td valign="middle" align="left">
                                                <span id="valHoraEndoso">
                                                <input type="text" id="hor_endoso" name="hor_endoso"
                                                       class="text_center" 
                                                       value='<c:out value="${endoso.hhEndoso}:${endoso.minEndoso}"/>'
                                                       style="width:50px"
                                                       />
                                                </span>
                                                <script type="text/javascript">
                                                    valHoraEndoso = new Spry.Widget.ValidationTextField("valHoraEndoso","time", {useCharacterMasking:true, validateOn:["submit"], format:"HH:mm",hint:"hh:mm"});
                                                </script>
                                            </td>
                                        </tr>
                                        <tr>
                                            <th align="left">Justificaci&oacute;n</th>
                                            <td valign="middle" align="left">
                                                <span id="valJustificacion">
                                                    <select id="cod_justificacion" name="cod_justificacion" style="width:444px">
                                                        <option value=""></option> 
                                                        <c:forEach var="causa" items="${justificaciones}">
                                                            <option value="<c:out value="${causa.codCausa}"/>">
                                                                <c:out value="${causa.desCausa}"/>
                                                            </option>
                                                        </c:forEach>
                                                    </select>
                                                </span>
                                            </td>
                                        </tr>
                                    </table>
                                    <br/><br/>
                                    <input type="hidden" id="cod_endoso" name="cod_endoso" value="<c:out value="${endoso.codEndoso}"/>"/>
                                    <input type="hidden" id="fec_endoso_ant" name="fec_endoso_ant" value="<c:out value="${endoso.fecEndosoMmDdYyyy}"/>"/>
                                    <input type="hidden" id="hor_endoso_ant" name="hor_endoso_ant" value="<c:out value="${endoso.hhEndoso}:${endoso.minEndoso}"/>"/>
                                    <input type="submit" id="editar" value="Editar Endoso" class="boton"/>
                                </form>
                            </td>
                        </tr>
                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <table id="infoEndoso" class="msj_alert" width="100%" cellpadding="2">    
                    <tr>
                        <td valign="middle" height="20px">
                            <b>NO SE ENCOTRARON DATOS ENDOSADOS PARA EL DIA <c:out value="${param.fechaKpi}"/> 
                            </b>
                        </td>                                                
                    </tr>
                </table>
            </c:otherwise>
        </c:choose>
        
        <c:set  target="${conexion}" property="cerrarConexion" value="true" />
        
    </c:when>
    <c:otherwise>
        <table id="infoEndoso" class="msj_alert" width="100%" cellpadding="2">    
            <tr>
                <td valign="middle" height="20px">
                    <b>NO SE HA IDENTIFICADO EL CODIGO DE LA ACTIVIDAD</b><br/>
                </td>                                                
            </tr>
            <tr>
                <td>CONTACTE AL ADMINISTRADOR.</td>
            </tr>
        </table>
    </c:otherwise>
    </c:choose>
  </body>
</html>