<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Ejecución de JOBs</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextarea.css" rel="stylesheet" type="text/css" />

    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script>
    <script src="js/SpryValidationTextarea.js" type="text/javascript"></script>
    <script src="js/jquery.js" type="text/javascript"></script>
    <script language="javascript" type="text/javascript" src="js/SpryData.js"></script> 
    
    <script type="text/javascript">
        function ejecutarJob(nombreJob,db){
            if(valJustificacion.validate()){
                if(confirm("Está seguro de ejecutar el JOB "+nombreJob+"?")) {
                
                    document.getElementById("frm_end").style.display="none";
                    //document.getElementById("ejecutar").disabled="disabled";
                    document.getElementById("msj").style.display="block";
                    
                    var justificacion = document.getElementById("justificacion").value;
                    
                    if(db=='DBDESTEST'){
                        nombreJob = nombreJob.replace(";","@DBLDESTEST;");
                    }
                    $("#msj").load(encodeURI("set_exec_job.jsp?nombreJob=" + nombreJob + "&justificacion="+justificacion),null,
                        function(responseText,textStatus,XMLHttpRequest){
                            if(textStatus == "error"){
                                $("#msj").html(XMLHttpRequest.responseText);
                            }
                        }
                    );
                    //Spry.Utils.updateContent("msj", "set_exec_job.jsp?nombreJob=" + nombreJob + "&justificacion="+justificacion);
                }
            }
            return false;
        }
    </script>    
  </head>

  <body onload="">
    
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id = "sesion" class = "com.cerrejoncoal.sid.controladores.AdminSesion" scope="page" />
    <c:set target="${sesion}" property="conexion" value="${conexion}" />
    <c:set target="${sesion}" property="request" value="<%=request%>" />
    <c:set target="${sesion}" property="codActividadBusqueda" value="4" />
    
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
    
    <jsp:useBean id="fechaKpi" class="com.cerrejoncoal.sid.controladores.ConsultarFechaKpi"/>
    <c:set target="${fechaKpi}" property="conexion" value="${conexion}"/>
    <c:set var="fecha" value="${fechaKpi.fechaKpi}"/>
    
    <jsp:useBean id = "job" class = "com.cerrejoncoal.sid.controladores.ConsultarJobsActividad" scope="page" />
    <c:set target="${job}" property="conexion" value="${conexion}"/>
    <c:set target="${job}" property="nombreJobBusqueda" value="${param.nombreJob}"/>
    <c:set var="auxJob" value="${job.jobActividad}"/>
    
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
                    <c:choose>
                        <c:when test="${empty auxJob}">
                            <table  width="100%" class="msj_alert">
                                <tr>
                                    <td height="30px" valign="middle">
                                        <b>NO SE ENCONTRO INFORMACION DEL JOB.</b>
                                    </td>
                                </tr>
                            </table>
                        </c:when>
                        <c:otherwise>
                            <table id="infoKpi" class="msj_info" width="100%" cellpadding="2">
                                <tr>
                                    <td>
                                        <b>JOB: </b><c:out value="${auxJob.idJob}"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>ULT. EJECUCION: </b><c:out value="${auxJob.ultEjecucion}"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td><b>SIG. EJECUCION: </b> <c:out value="${auxJob.sigEjecucion}"/><br/></td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>DB: </b> <c:out value="${auxJob.dbJob}"/>
                                    </td>
                                </tr>
                            </table>
                            <form id="frm_end" name="frm_end" method="post" action="set_inv_endoso.jsp" 
                                  onsubmit="return validar();"> 
                                <table border="0" cellpadding="0" cellspacing="0">
                                    <tr>
                                        <td id="valJustificacion" align="left">
                                            <br/>
                                            <label><b>JUSTIFICACION:</b> </label> <br/>
                                            <textarea id="justificacion" name="justificacion" 
                                                        onclick="valJustificacion.reset();"
                                                        cols="40" rows="3" style="width:340px"></textarea>
                                            
                                            <div class="spacer1">
                                                <span class="textareaRequiredMsg">
                                                    Debe ingresar una justificaci&oacute;n
                                                </span>
                                            </div>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <input type="button" id="ejecutar" value="Ejecutar JOB" 
                                                   class="boton" style="width:120px" onclick="ejecutarJob('<c:out value="${auxJob.nombreJob}"/>','<c:out value="${auxJob.dbJob}"/>')"/>
                                        </td>
                                    </tr>
                                   
                                </table>
                                <script type="text/javascript">
                                    var valJustificacion = new Spry.Widget.ValidationTextarea("valJustificacion", {isRequired:true});
                                </script>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td height="30px" valign="middle" align="center">
                    <div id="msj" style="display:none">
                        <div class='consultando_kpis'>
                            <br/>
                            Ejecutando JOB, por favor espere.<br/> 
                            Esta operaci&oacute;n puede tardar unos minutos.
                        </div><br/>
                    </div>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">    
    </div>
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
  </body>
</html>