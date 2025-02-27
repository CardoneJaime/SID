<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page contentType="text/html;charset=windows-1252" errorPage="/error.jsp"%>

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
    <title>SID :: Edición de Actividad</title>
    <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    <link href="css/SpryMenuBarHorizontal.css" rel="stylesheet" type="text/css" />
    <link href="css/SpryValidationTextField.css" rel="stylesheet" type="text/css" />
    <script src="js/SpryMenuBar.js" type="text/javascript"></script> 
    <script src="js/SpryValidationTextField.js" type="text/javascript"></script>
    <script type="text/javascript">
        function validar(){
            if(valDes.validate() && valUnd.validate() && valFmt.validate()&& valMin.validate()&& valMax.validate()){
                if(confirm("Está seguro de modificar el indicador?")){
                    document.getElementById("frm_editar").submit();
                }
            }
        }
        
        function validarRango(obj){
            if(!obj.checked){
                document.getElementById("valorMin").disabled = true;
                document.getElementById("valorMax").disabled = true;
            }else{
                document.getElementById("valorMin").disabled = false;
                document.getElementById("valorMax").disabled = false;
            }
        }
        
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
    
    <c:if test="${empty sessionScope.usuario}"> 
    <c:set  target="${conexion}" property="cerrarConexion" value="true" /> 
    <c:redirect url="msj.jsp"> 
        <c:param name="caso" value="NO_IDENTIFICADO"/> 
    </c:redirect> </c:if> <c:if test="${sesion.usuarioActividad == false}">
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
    
    <jsp:useBean id="consultarKpi" class="com.cerrejoncoal.sid.controladores.ConsultarKpis"/>
    <c:set target="${consultarKpi}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarKpi}" property="idKpiBusqueda" value="${param.idKpi}"/>
    <c:set var="kpi" value="${consultarKpi.kpi}"/>
    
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
                    
                    <table  width="100%" class="msj_info">
                        <tr>
                            <td>
                                <b>EDICION DE INDICADOR ( <c:out value="${kpi.desKpi}" /> ).</b> 
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Recuerde que el ingreso incorrecto de informaci&oacute;n del indicador puede afectar la consulta de datos del d&iacute;a
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td valign="bottom" height="20px">
                    <a href="#" onclick="javascript:history.back();">
                    <img src="img/atras.png" alt="Volver" align="middle"/> Volver a los indicadores
                    </a>
                </td>
            </tr>
            <tr><td class="spacer1_5"></td></tr>
            <tr>
                <td>
                    <form id="frm_editar" action="set_editar_kpi.jsp" method="post">
                        <table border="0" width="99%" cellpadding="0" cellspacing="4" align="left">
                            <tr>
                                <td width="70px" align="right">
                                    <label><b>DESCRIPCION: </b></label>
                                </td>
                                <td >
                                    <span id="valDes">
                                        <input type="text" id="desKpi" name="desKpi" 
                                               value="<c:out value="${kpi.desKpi}"/>" class="tabla_kpi_text_l"
                                               style="width:200px" onfocus="valDes.reset()"/> 
                                        <span id="msjRequeridoDes" class="textfieldRequiredMsg">
                                            Debe ingresar una descripci&oacute;n
                                        </span>
                                    </span>
                                    <script type="text/javascript">
                                        var valDes = new Spry.Widget.ValidationTextField("valDes","none", {useCharacterMasking:false, validateOn:["submit"]});
                                    </script>
                                </td>
                            </tr>
                             <tr>
                                <td align="right">
                                     <label><b>UND: </b></label>
                                </td>
                                <td>
                                    <span id="valUnd">
                                        <input type="text" id="und" name="und" 
                                           value="<c:out value="${kpi.und}"/>" class="tabla_kpi_text_l"
                                           style="width:100px" onfocus="valUnd.reset()"/> 
                                        <span id="msjRequeridoUnd" class="textfieldRequiredMsg">
                                            Debe ingresar las unidades Ej. Tons
                                        </span>
                                    </span>
                                    <script type="text/javascript">
                                        var valUnd = new Spry.Widget.ValidationTextField("valUnd","none", {useCharacterMasking:false, validateOn:["submit"]});
                                    </script>
                                </td>
                            </tr>
                            <tr>
                                <td align="right">
                                    <label><b>FORMATO: </b></label>
                                </td>
                                <td>
                                    <span id="valFmt">
                                        <input type="text" id="formato" name="formato" 
                                           value="<c:out value="${kpi.formato}"/>" class="tabla_kpi_text_l"
                                           style="width:100px" onfocus="valFmt.reset()"/> 
                                        <span id="msjRequeridoFmt" class="textfieldRequiredMsg">
                                            Debe ingresar el formato Ej. #,##0
                                        </span>
                                    </span>
                                    <script type="text/javascript">
                                        var valFmt = new Spry.Widget.ValidationTextField("valFmt","none", {useCharacterMasking:false, validateOn:["submit"]});
                                    </script>
                                </td>
                            </tr>
                            <tr>
                                <td align="right">
                                    <label><b>VALIDAR: </b></label>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${aux.IndValidacion=='S'}">
                                            <c:set var="auxCk" value="checked='checked'"/>
                                        </c:when>
                                        <c:otherwise>
                                            <c:set var="auxCk" value=""/>
                                        </c:otherwise>
                                    </c:choose>
                                    <input type="checkbox" id="indValidacion" name="indValidacion"
                                           title="Validar valor m&iacute;nimo y m&aacute;ximo" 
                                           <c:out value="${auxCk}"/>
                                           onclick="validarRango(this)"/> 
                                </td>
                            </tr>
                            <tr>
                                <td align="right">
                                    <label><b>VALOR MIN: </b></label>
                                </td>
                                <td>
                                    <span id="valMin">
                                        <input type="text" id="valorMin" name="valorMin" 
                                           value="<c:out value="${kpi.valorMin}"/>" class="tabla_kpi_text_l"
                                           style="width:100px" onfocus="valMin.reset()"/> 
                                           <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                                    </span>
                                    <script type="text/javascript">
                                        var valMin = new Spry.Widget.ValidationTextField("valMin","real", {isRequired:false,useCharacterMasking:false, validateOn:["submit"]});
                                    </script>
                                </td>
                            </tr>
                            <tr>
                                <td align="right">
                                    <label><b>VALOR MAX: </b></label>
                                </td>
                                <td>
                                    <span id="valMax">
                                        <input type="text" id="valorMax" name="valorMax" 
                                           value="<c:out value="${kpi.valorMax}"/>" class="tabla_kpi_text_l"
                                           style="width:100px" onfocus="valMax.reset()"/> 
                                           <span class="textfieldInvalidFormatMsg">Debe ingresar un valor num&eacute;rico</span>
                                    </span>
                                    <script type="text/javascript">
                                        var valMax = new Spry.Widget.ValidationTextField("valMax","real", {isRequired:false,useCharacterMasking:false, validateOn:["submit"]});
                                    </script>
                                </td>
                            </tr>
                        </table>
                        <input type="hidden" id="idKpi" name="idKpi" value="<c:out value="${kpi.idKpi}"/>"/>
                    </form>
                </td>
            </tr>
            <tr>
                <td align="left">
                    <table border="0" cellpadding="0" cellspacing="0" width="300px">
                        <tr><td class="spacer1_5"></td></tr>
                        <tr>
                            <td align="center">
                                <input type="button" id="editar" value="Editar Indicador" 
                                       class="boton" onclick="validar()"/>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </div>
    <div class="pie_marco">    
    </div>
    
    <c:set  target="${conexion}" property="cerrarConexion" value="true" />
    
    <script type="text/javascript">
        var obj = document.getElementById("indValidacion");
        
        if('<c:out value = "${kpi.indValidacion}"/>'=='S'){
            obj.checked = true;
        }else{
            obj.checked = false;
            document.getElementById("valorMin").value = "";
            document.getElementById("valorMax").value = "";
        }
        validarRango(obj); 
    </script>
  </body>
</html>