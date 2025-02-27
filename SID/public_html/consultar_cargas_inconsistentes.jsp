<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Cargas Inconsistentes</title>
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
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="130" />
    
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
    
    <jsp:useBean id="consultar" class="com.cerrejoncoal.sid.controladores.cargasInconsistentes.ConsultarCargasInconsistentes"/>
    <c:set target="${consultar}" property="conexion" value = "${conexion}"/>
    <c:set var="carbonBotaderos" value="${consultar.carbonHaciaBotaderos}"/>
    <c:set var="numCarbonBotaderos" value="${consultar.numConsultados}"/>
    <c:set var="origenPilsue" value="${consultar.cargasOrigenPilsue}"/>
    <c:set var="numOrigenPilsue" value="${consultar.numConsultados}"/>
    <c:set var="esterilPstpl" value="${consultar.esterilPstpl}"/>
    <c:set var="numEsterilPstpl" value="${consultar.numConsultados}"/>
    <c:set var="esteril23Ptplanlava" value="${consultar.esteril23Ptplanlava}"/>
    <c:set var="numEsteril23Ptplanlava" value="${consultar.numConsultados}"/>
    <c:set var="duplicadosIntransit" value="${consultar.duplicadosIntransit}"/>
    <c:set var="numDuplicadosIntransit" value="${consultar.numConsultados}"/>
    <c:set var="cargasIntercar" value="${consultar.cargasIntercar}"/>
    <c:set var="numCargasIntercar" value="${consultar.numConsultados}"/>
    <c:set var="rechazoNoPlantaLavado" value="${consultar.rechazoNoPlantaLavado}"/>
    <c:set var="numRechazoNoPlantaLavado" value="${consultar.numConsultados}"/>
    <c:set var="carbonCamiones320" value="${consultar.carbonCamiones320}"/>
    <c:set var="numCarbonCamiones320" value="${consultar.numConsultados}"/>
    <c:set var="palasCargandoEnPilas" value="${consultar.palasCargandoEnPilas}"/>
    <c:set var="numPalasCargandoEnPilas" value="${consultar.numConsultados}"/>
    <c:set var="carbonerosConEsteril" value="${consultar.carbonerosConEsteril}"/>
    <c:set var="numCarbonerosConEsteril" value="${consultar.numConsultados}"/>
    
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
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1">CARGAS INCONSISTENTES</td>
                                <td rowspan="2" width="50px" align="center">
                                    <img src="img/actividades.png" alt="Actividades" />
                                </td>
                            </tr>
                            <tr>
                                <td>Listado de cargas inconsistentes identificadas en Power View</td>
                            </tr>
                        </table>
                    </div>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <c:if test="${numCarbonBotaderos > 0}">
                <tr>
                    <td>
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="20">
                                    CARBON PRODUCTIVO HACIA BOTADEROS (<c:out value="${numCarbonBotaderos}"/>)
                                </td>
                            </tr>
                        </table>
                        <table  class="tablesorter" width="100%" cellspacing="1" style="margin-top:0 !important;">
                            <thead>
                                <tr>
                                    <th>FECHA CARGA</th>
                                    <th>SHIFINDEX</th>
                                    <th>TRUCK</th>
                                    <th>EXCAV. ORIGEN</th>
                                    <th>LOC. ORIGEN</th>
                                    <th>LOADTONS</th>
                                    <th>DDBKEY</th>
                                    <th>LOC. DESTINO</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="aux" items="${carbonBotaderos}">
                                    <tr>
                                        <td align="center"><c:out value="${aux['fecha_carga']}"/></td>
                                        <td><c:out value="${aux['shiftindex']}"/></td>
                                        <td><c:out value="${aux['truck_origen']}"/></td>
                                        <td><c:out value="${aux['excav_origen']}"/></td>
                                        <td><c:out value="${aux['loc_origen']}"/></td>
                                        <td><c:out value="${aux['loadtons']}"/></td>
                                        <td><c:out value="${aux['ddbkey']}"/></td>
                                        <td><c:out value="${aux['loc_destino']}"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </td>
                </tr>
                <tr><td class="spacer1"></td></tr>
            </c:if>
            <c:if test="${numOrigenPilsue > 0}">
                <tr>
                    <td>
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="20">
                                    CARBON, MATERIAL (1,6) CON ORIGEN PILSUE (<c:out value="${numOrigenPilsue}"/>)
                                </td>
                            </tr>
                        </table>
                        <table  class="tablesorter" width="100%" cellspacing="1" style="margin-top:0 !important;">
                            <thead>
                                <tr>
                                    <th>FECHA CARGA</th>
                                    <th>SHIFINDEX</th>
                                    <th>TRUCK</th>
                                    <th>EXCAV. ORIGEN</th>
                                    <th>LOC. ORIGEN</th>
                                    <th>LOADTONS</th>
                                    <th>DDBKEY</th>
                                    <th>LOC. DESTINO</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="aux" items="${origenPilsue}">
                                    <tr>
                                        <td align="center"><c:out value="${aux['fecha_carga']}"/></td>
                                        <td><c:out value="${aux['shiftindex']}"/></td>
                                        <td><c:out value="${aux['truck_origen']}"/></td>
                                        <td><c:out value="${aux['excav_origen']}"/></td>
                                        <td><c:out value="${aux['loc_origen']}"/></td>
                                        <td><c:out value="${aux['loadtons']}"/></td>
                                        <td><c:out value="${aux['ddbkey']}"/></td>
                                        <td><c:out value="${aux['loc_destino']}"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </td>
                </tr>
                <tr><td class="spacer1"></td></tr>
            </c:if>
            <c:if test="${numEsterilPstpl > 0}">
                <tr>
                    <td>
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="20">
                                    ESTERIL A PILAS, SILOS, TRITURADORAS Y PLANTA DE LAVADO (<c:out value="${numEsterilPstpl}"/>)
                                </td>
                            </tr>
                        </table>
                        <table  class="tablesorter" width="100%" cellspacing="1" style="margin-top:0 !important;">
                            <thead>
                                <tr>
                                    <th>FECHA CARGA</th>
                                    <th>SHIFINDEX</th>
                                    <th>TRUCK</th>
                                    <th>EXCAV. ORIGEN</th>
                                    <th>LOC. ORIGEN</th>
                                    <th>LOADTONS</th>
                                    <th>DDBKEY</th>
                                    <th>LOC. DESTINO</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="aux" items="${esterilPstpl}">
                                    <tr>
                                        <td align="center"><c:out value="${aux['fecha_carga']}"/></td>
                                        <td><c:out value="${aux['shiftindex']}"/></td>
                                        <td><c:out value="${aux['truck_origen']}"/></td>
                                        <td><c:out value="${aux['excav_origen']}"/></td>
                                        <td><c:out value="${aux['loc_origen']}"/></td>
                                        <td><c:out value="${aux['loadtons']}"/></td>
                                        <td><c:out value="${aux['ddbkey']}"/></td>
                                        <td><c:out value="${aux['loc_destino']}"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </td>
                </tr>
                <tr><td class="spacer1"></td></tr>
            </c:if>
            <c:if test="${numEsteril23Ptplanlava > 0}">
                <tr>
                    <td>
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="20">
                                    ESTERIL, MATERIAL (2 y 3) CON ORIGEN EN PILAS O PLANTAS (<c:out value="${numEsteril23Ptplanlava}"/>)
                                </td>
                            </tr>
                        </table>
                        <table  class="tablesorter" width="100%" cellspacing="1" style="margin-top:0 !important;">
                            <thead>
                                <tr>
                                    <th>FECHA</th>
                                    <th>SHIFINDEX</th>
                                    <th>TRUCK</th>
                                    <th>EXCAV</th>
                                    <th>LOC</th>
                                    <th>TAJO</th>
                                    <th>CARGA</th>
                                    <th>LOADTONS</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="aux" items="${esteril23Ptplanlava}">
                                    <tr>
                                        <td align="center"><c:out value="${aux['fecha_carga']}"/></td>
                                        <td><c:out value="${aux['shiftindex']}"/></td>
                                        <td><c:out value="${aux['camion']}"/></td>
                                        <td><c:out value="${aux['pala']}"/></td>
                                        <td><c:out value="${aux['loc']}"/></td>
                                        <td><c:out value="${aux['tajo']}"/></td>
                                        <td><c:out value="${aux['carga']}"/></td>
                                        <td><c:out value="${aux['loadtons']}"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </td>
                </tr>
                <tr><td class="spacer1"></td></tr>
            </c:if>
            <c:if test="${numDuplicadosIntransit > 0}">
                <tr>
                    <td>
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="20">
                                    REGISTROS DUPLICADOS EN LA TABLA INTRANSIT (<c:out value="${numDuplicadosIntransit}"/>)
                                </td>
                            </tr>
                        </table>
                        <table  class="tablesorter" width="100%" cellspacing="1" style="margin-top:0 !important;">
                            <thead>
                                <tr>
                                    <th>FECHA</th>
                                    <th>SHIFINDEX</th>
                                    <th>DDBKEY</th>
                                    <th>EXCAV</th>
                                    <th>LOAD</th>
                                    <th>CARGA</th>
                                    <th>#</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="aux" items="${duplicadosIntransit}">
                                    <tr>
                                        <td align="center"><c:out value="${aux['fecha']}"/></td>
                                        <td><c:out value="${aux['shiftindex']}"/></td>
                                        <td><c:out value="${aux['ddbkey']}"/></td>
                                        <td><c:out value="${aux['excav']}"/></td>
                                        <td><c:out value="${aux['load']}"/></td>
                                        <td><c:out value="${aux['carga']}"/></td>
                                        <td><c:out value="${aux['count_reg']}"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </td>
                </tr>
            </c:if>
            <c:if test="${numCargasIntercar > 0}">
                <tr>
                    <td>
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="20">
                                    CARGAS DE INTERCAR (<c:out value="${numCargasIntercar}"/>)
                                </td>
                            </tr>
                        </table>
                        <table  class="tablesorter" width="100%" cellspacing="1" style="margin-top:0 !important;">
                            <thead>
                                <tr>
                                    <th>FECHA CARGA</th>
                                    <th>SHIFINDEX</th>
                                    <th>CAMION</th>
                                    <th>PALA</th>
                                    <th>UBICACION</th>
                                    <th>LOADTONS</th>
                                    <th>MATERIAL</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="aux" items="${cargasIntercar}">
                                    <tr>
                                        <td align="center"><c:out value="${aux['fecha_carga']}"/></td>
                                        <td><c:out value="${aux['shiftindex']}"/></td>
                                        <td><c:out value="${aux['truck']}"/></td>
                                        <td><c:out value="${aux['excav']}"/></td>
                                        <td><c:out value="${aux['ubicacion']}"/></td>
                                        <td><c:out value="${aux['loadtons']}"/></td>
                                        <td><c:out value="${aux['material']}"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </td>
                </tr>
                <tr><td class="spacer1"></td></tr>
            </c:if>
            <c:if test="${numRechazoNoPlantaLavado > 0}">
                <tr>
                    <td>
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="20">
                                    RECHAZO NO PROVENIENTE DE PLANTA DE LAVADO (<c:out value="${numRechazoNoPlantaLavado}"/>)
                                </td>
                            </tr>
                        </table>
                        <table  class="tablesorter" width="100%" cellspacing="1" style="margin-top:0 !important;">
                            <thead>
                                <tr>
                                    <th>FECHA CARGA</th>
                                    <th>SHIFINDEX</th>
                                    <th>CAMION</th>
                                    <th>PALA</th>
                                    <th>UBICACION</th>
                                    <th>LOADTONS</th>
                                    <th>MATERIAL</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="aux" items="${rechazoNoPlantaLavado}">
                                    <tr>
                                        <td align="center"><c:out value="${aux['fecha_carga']}"/></td>
                                        <td><c:out value="${aux['shiftindex']}"/></td>
                                        <td><c:out value="${aux['truck']}"/></td>
                                        <td><c:out value="${aux['excav']}"/></td>
                                        <td><c:out value="${aux['ubicacion']}"/></td>
                                        <td><c:out value="${aux['loadtons']}"/></td>
                                        <td><c:out value="${aux['material']}"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </td>
                </tr>
                <tr><td class="spacer1"></td></tr>
            </c:if>
            <c:if test="${numCarbonCamiones320 > 0}">
                <tr>
                    <td>
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="20">
                                    CARBON CARGADO POR CAMIONES 320 (<c:out value="${numCarbonCamiones320}"/>)
                                </td>
                            </tr>
                        </table>
                        <table  class="tablesorter" width="100%" cellspacing="1" style="margin-top:0 !important;">
                            <thead>
                                <tr>
                                    <th>FECHA CARGA</th>
                                    <th>SHIFINDEX</th>
                                    <th>CAMION</th>
                                    <th>PALA</th>
                                    <th>UBICACION</th>
                                    <th>LOADTONS</th>
                                    <th>MATERIAL</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="aux" items="${carbonCamiones320}">
                                    <tr>
                                        <td align="center"><c:out value="${aux['fecha_carga']}"/></td>
                                        <td><c:out value="${aux['shiftindex']}"/></td>
                                        <td><c:out value="${aux['truck']}"/></td>
                                        <td><c:out value="${aux['excav']}"/></td>
                                        <td><c:out value="${aux['ubicacion']}"/></td>
                                        <td><c:out value="${aux['loadtons']}"/></td>
                                        <td><c:out value="${aux['material']}"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </td>
                </tr>
                <tr><td class="spacer1"></td></tr>
            </c:if>
            <c:if test="${numPalasCargandoEnPilas > 0}">
                <tr>
                    <td>
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="20">
                                    CARBON CARGADO POR CAMIONES 320 (<c:out value="${numPalasCargandoEnPilas}"/>)
                                </td>
                            </tr>
                        </table>
                        <table  class="tablesorter" width="100%" cellspacing="1" style="margin-top:0 !important;">
                            <thead>
                                <tr>
                                    <th>FECHA CARGA</th>
                                    <th>SHIFINDEX</th>
                                    <th>CAMION</th>
                                    <th>PALA</th>
                                    <th>UBICACION</th>
                                    <th>LOADTONS</th>
                                    <th>MATERIAL</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="aux" items="${palasCargandoEnPilas}">
                                    <tr>
                                        <td align="center"><c:out value="${aux['fecha_carga']}"/></td>
                                        <td><c:out value="${aux['shiftindex']}"/></td>
                                        <td><c:out value="${aux['truck']}"/></td>
                                        <td><c:out value="${aux['excav']}"/></td>
                                        <td><c:out value="${aux['ubicacion']}"/></td>
                                        <td><c:out value="${aux['loadtons']}"/></td>
                                        <td><c:out value="${aux['material']}"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </td>
                </tr>
                <tr><td class="spacer1"></td></tr>
            </c:if>
            <c:if test="${numCarbonerosConEsteril > 0}">
                <tr>
                    <td>
                        <table border="0" width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td class="titulo1" valign="middle" height="20">
                                    ESTERIL CARGADO POR CAMIONES CARBONEROS (<c:out value="${numCarbonerosConEsteril}"/>)
                                </td>
                            </tr>
                        </table>
                        <table  class="tablesorter" width="100%" cellspacing="1" style="margin-top:0 !important;">
                            <thead>
                                <tr>
                                    <th>FECHA CARGA</th>
                                    <th>CAMION</th>
                                    <th>PALA</th>
                                    <th>UBICACION</th>
                                    <th>LOADTONS</th>
                                    <th>MATERIAL</th>
                                    <th>GRUPO</th>
                                    <th>TIPO</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="aux" items="${carbonerosConEsteril}">
                                    <tr>
                                        <td align="center"><c:out value="${aux['fecha_carga']}"/></td>
                                        <td><c:out value="${aux['truck']}"/></td>
                                        <td><c:out value="${aux['excav']}"/></td>
                                        <td><c:out value="${aux['ubicacion']}"/></td>
                                        <td><c:out value="${aux['loadtons']}"/></td>
                                        <td><c:out value="${aux['carga']}"/></td>
                                        <td><c:out value="${aux['grupo']}"/></td>
                                        <td><c:out value="${aux['tipo']}"/></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </td>
                </tr>
                <tr><td class="spacer1"></td></tr>
            </c:if>
        </table>
        <c:if test="${(numCabonBotaderos + numOrigenPilsue + numEsterilPstpl + numEsteril23Ptplanlava + numDuplicadosIntransit + numCargasIntercar + numRechazoNoPlantaLavado + numCarbonCamiones320 + numPalasCargandoEnPilas + numCarbonerosConEsteril) == 0}">
            <div style="height:70px" class="no_data">NO SE ENCONTRARON CARGAS INCONSISTENTES</div>
        </c:if>
        <br/><br/><br/>
        <table width="100%">
            <tr>
                <td align="center">
                    <input type="button" value="Actualizar" class="boton" style="width:120px"
                           onclick="location.reload();"/>
                 </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">    
    </div>
    
    <script type="text/javascript">
        $.tablesorter.defaults.widgets = ['zebra'];
        $(".tablesorter").tablesorter();
    </script>    
    
  </body>
</html>