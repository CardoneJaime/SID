<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Monitoreo de Endosos</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryTabbedPanels.css" rel="stylesheet" type="text/css" />
    
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/jquery.js" type="text/javascript"></script> 
    <script src="js/endosos.js" type="text/javascript"></script>
    <script src="js/SpryTabbedPanels.js" type="text/javascript"></script> 
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script> 
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script> 
    <script language="javascript" type="text/javascript" src="js/SpryEffects.js"></script> 
    
    <script type="text/javascript">
        var htmlCargando = "<div class='consultando_kpis'>Consultando Indicadores<//div>";
        
        function iniciarEdicion(codActividad){
            if(codActividad==10){
                location.href = "editar_kpis_trenes.jsp?codActividad=10";
            }
            
            if(codActividad==40){
                location.href = "editar_kpis_pbv.jsp?codActividad=40";
            }
            
            if(codActividad==30){
                location.href = "editar_kpis_plantas.jsp?codActividad=30";
            }
        }
        
        function extEndoso(codActividadExt){
            location.href = "extender_endosos.jsp?codActividad=2&codActividadExt=" +codActividadExt;
        }
        
        function invEndoso(codActividadEnd){
            location.href = "invalidar_endosos.jsp?codActividad=3&codActividadEnd=" +codActividadEnd;
        }
        
        function cargarEndosoTab(codActividad){
        
            switch(codActividad){
                case 10: contenedor = "kpisTrenes"; break;
                case 20: contenedor = "kpisProduccion"; break;
                case 30: contenedor = "kpisPlantas"; break;
                case 40: contenedor = "kpisPbv"; break;
                case 50: contenedor = "kpisSeguridad"; break;
                case 180: contenedor = "kpisOee"; break;
            }
            
            var obj = document.getElementById(contenedor);
            
            if(obj){
               if($(obj).find('[data-vacio = "S" ]').size() > 0){
                    cargarEndoso(codActividad);
                }
            }
        }
        
        function cargarEndoso(codActividad){
            var fecha = document.getElementById("fechaKpi").value;
            var contenedor="";
            var periodo = document.getElementById("periodo_kpi").value;
            switch(codActividad){
                case 10: contenedor = "kpisTrenes"; 
                    document.getElementById(contenedor).innerHTML=htmlCargando;
                    Spry.Utils.updateContent(contenedor, "monitorear_trenes.jsp?fechaKpi="+fecha+"&codActividad=" + codActividad);
                break;
                case 20: contenedor = "kpisProduccion"; break;
                case 30: contenedor = "kpisPlantas"; break;
                case 40: contenedor = "kpisPbv"; break;
                case 50: contenedor = "kpisSeguridad"; 
                    document.getElementById(contenedor).innerHTML=htmlCargando;
                    Spry.Utils.updateContent(contenedor, "monitorear_seg.jsp?fechaKpi="+fecha+"&codActividad=" + codActividad);
                break;
                case 180: contenedor = "kpisOee"; break;
                default:break;
            }
                
            if((codActividad != 10)&&(codActividad != 50)){
                document.getElementById(contenedor).innerHTML=htmlCargando;
                Spry.Utils.updateContent(contenedor, "monitorear_endosos_kpis.jsp?fechaKpi="+fecha+"&codActividad=" + codActividad+"&periodo="+periodo);
            }
        }
        
        function diaDiaPeriodo(codActividad,id_kpi,des_kpi){
            if(confirm("Desea ver el detalle día a día del periodo para el indicador: "+des_kpi+" ?")){
                var contenedor="";
                var periodo = document.getElementById("periodo_kpi").value;
                
                switch(codActividad){
                    case 10: contenedor = "tab_endosos_10"; break;
                    case 20: contenedor = "tab_endosos_20"; break;
                    case 30: contenedor = "tab_endosos_30"; break;
                    case 40: contenedor = "tab_endosos_40"; break;
                    case 180: contenedor = "tab_endosos_180"; break;
                    default:break;
                }
                document.getElementById(contenedor).style.display="none";
                document.getElementById("diadia_"+contenedor).style.display="block";
                //$("#"+contenedor).fadeOut(200,function(){$("#diadia_"+contenedor).fadeIn(200)});
                document.getElementById("diadia_"+contenedor).innerHTML = htmlCargando;
                Spry.Utils.updateContent("diadia_"+contenedor, "monitorear_dia_dia_kpis.jsp?periodo="+periodo+"&codActividad=" + codActividad + "&id_kpi=" + id_kpi+ "&des_kpi=" + des_kpi);
            }
        }
        
        function diaDiaAnio(codActividad,id_kpi,des_kpi){
            if(confirm("Desea ver el detalle día a día del año para el indicador: "+des_kpi+" ?")){
                var contenedor="";
                
                var anio = document.getElementById("periodo_kpi").value.substring(0,4);
                
                switch(codActividad){
                    case 10: contenedor = "tab_endosos_10"; break;
                    case 20: contenedor = "tab_endosos_20"; break;
                    case 30: contenedor = "tab_endosos_30"; break;
                    case 40: contenedor = "tab_endosos_40"; break;
                    case 40: contenedor = "tab_endosos_180"; break;
                    default:break;
                }
                document.getElementById(contenedor).style.display="none";
                document.getElementById("diadia_"+contenedor).style.display="block";
                //$("#"+contenedor).fadeOut(200,function(){$("#diadia_"+contenedor).fadeIn(200)});
                document.getElementById("diadia_"+contenedor).innerHTML = htmlCargando;
                Spry.Utils.updateContent("diadia_"+contenedor, "monitorear_dia_dia_kpis.jsp?anio="+anio+"&codActividad=" + codActividad + "&id_kpi=" + id_kpi+ "&des_kpi=" + des_kpi);
            }
        }
        
        
        function monitorear(codActividad){
            var contenedor="";
            switch(codActividad){
                case 10: contenedor = "tab_endosos_10"; break;
                case 20: contenedor = "tab_endosos_20"; break;
                case 30: contenedor = "tab_endosos_30"; break;
                case 40: contenedor = "tab_endosos_40"; break;
                case 180: contenedor = "tab_endosos_180"; break;
                default:break;
            }
            document.getElementById("diadia_"+contenedor).style.display="none";
            document.getElementById(contenedor).style.display="block";
        }
        
        function registrarAjustes(){
            document.getElementById("frm_ajustes").submit();
        }
        
        function eliminarAjustes(){
            location.href = "eliminar_ajustes_inv.jsp";
        }
        
    </script>
    
    <%response.setHeader("Cache-Control","no-cache");%>
    <%response.setHeader("Pragma","no-cache");%>
    <%response.setDateHeader("Expires",-1);%>
    
  </head>

  <body onload="cargarEndoso(10)">
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="1" />
    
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
        
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    
    <jsp:useBean id="menu" class="com.cerrejoncoal.sid.controladores.ConsultarOpcionesMenu"/>
    <c:set target="${menu}" property="conexion" value="${conexion}"/>
    <c:set target="${menu}" property="usuarioBusqueda" value="${sessionScope.usuario}"/>
    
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
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <table class="fecha_kpi" border="0" cellpadding="0" 
                           cellspacing="0" align="center">
                        <tr>
                            <td align="center" colspan="2">
                                <c:out value="${fecha.fechaKpi}"/>
                                <input type="hidden" id="fechaKpi" name="fechaKpi" value="<c:out value="${fecha.fechaKpi}"/>"/>
                            </td>
                        </tr>
                        <tr class="info_small">
                            <td width="50%" >Periodo: <c:out value="${fecha.periodoKpi}"/></td>
                            <td>D&iacute;as Periodo: <c:out value="${fecha.nroDiasPeriodo}"/></td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <div class="TabbedPanels" id="tabKpis">
                        <ul class="TabbedPanelsTabGroup">
                            <li class="TabbedPanelsTab" onclick="cargarEndosoTab(10)">DATOS DE TRENES</li> 
                            <li class="TabbedPanelsTab" onclick="cargarEndosoTab(20)">DATOS DE PRODUCCION</li> 
                            <li class="TabbedPanelsTab" onclick="cargarEndosoTab(30)">DATOS DE PLANTAS</li> 
                            <li class="TabbedPanelsTab" onclick="cargarEndosoTab(40)">DATOS DE PBV</li>
                            <li class="TabbedPanelsTab" onclick="cargarEndosoTab(180)">IND. OEE</li>
                            <li class="TabbedPanelsTab" onclick="cargarEndosoTab(50)">INCIDENTES SEGURIDAD</li>
                        </ul>
                        <div class="TabbedPanelsContentGroup">
                            <div class="TabbedPanelsContent"  id="kpisTrenes">
                                <span data-vacio='S'> KPIS </span>
                            </div>
                            <div class="TabbedPanelsContent"  id="kpisProduccion">
                                <span data-vacio='S'> KPIS </span>
                            </div>
                            <div class="TabbedPanelsContent"  id="kpisPlantas">
                                <span data-vacio='S'> KPIS </span>
                            </div> 
                            <div class="TabbedPanelsContent"  id="kpisPbv">
                                <span data-vacio='S'> KPIS </span>
                            </div>
                            <div class="TabbedPanelsContent"  id="kpisOee">
                                <span data-vacio='S'> KPIS </span>
                            </div> 
                             <div class="TabbedPanelsContent"  id="kpisSeguridad">
                                <span data-vacio='S'> KPIS </span>
                            </div> 
                        </div>
                    </div>
                    <script type="text/javascript">
                        var paneles = new Spry.Widget.TabbedPanels("tabKpis");
                         <c:if test="${not empty param.tabDefault}">
                            paneles.showPanel(<c:out value="${param.tabDefault}"/>);
                        </c:if>
                    </script> 
                </td>
            </tr>
        </table>
        <input type="hidden" name="periodo_kpi" id="periodo_kpi" value="<c:out value="${fecha.periodoKpi}"/>"/>
        <input type="hidden" name="anio_kpi" id="anio_kpi" value="<c:out value="${fecha.numrAno}"/>"/>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>