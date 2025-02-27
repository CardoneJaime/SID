<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=windows-1252" errorPage="/error_simple.jsp"%>

<%response.setHeader("Cache-Control","no-cache");%>
<%response.setHeader("Pragma","no-cache");%>
<%response.setDateHeader("Expires",-1);%>
    <jsp:useBean id="conexion" class="com.cerrejoncoal.sid.db.Conexion" scope="session"/> <c:set target="${conexion}" property="usuario" value="${sessionScope.usuario}"/> <c:set target="${conexion}" property="url" value="${pageContext.request.requestURL}"/>
    <c:set target="${conexion}" property="nombreDb" value="DBSID" />
    <c:if test="${not empty sessionScope.conexion}"><c:set target="${sessionScope.conexion}" property="cerrarConexion" value="true"/></c:if><c:set target="${conexion}" property="conectar" value="true"/>
    
    <jsp:useBean id="consultarPilas" class="com.cerrejoncoal.sid.controladores.planesMDC.ConsultarPlanesPilasAR"/>
    <c:set target="${consultarPilas}" property="conexion" value="${conexion}"/>
    <c:set target="${consultarPilas}" property="fechaDesde" value="${param.fec_plan}"/>
    <c:set target="${consultarPilas}" property="embarque" value="${param.embarque}"/>
    <c:set target="${consultarPilas}" property="pila" value="${param.pila}"/>
    <c:forEach var="aux" items="${consultarPilas.planes}">
        <c:set var="plan" value="${aux}"/>
    </c:forEach>
    
    <div class="titulo_pop">
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <thead></thead>
            <tfoot></tfoot>
            <tbody>
                <tr>
                    <td><b>EDICI&Oacute;N DEL PLAN</b></td>
                    <td width="20px" align="center">
                        <img src="img/cerrar_pop.png" alt="Cerrar" 
                             style="cursor:pointer" onclick="cerrar_pop()"/>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
    <br/>
    <form id="frm_editar" action="set_editar_planes_pilas_ar.jsp" method="post" onsubmit="return set_editar_plan();">
        <table border="0" width="99%" cellpadding="0" cellspacing="4">
            <tr>
                <td width="70px" align="right">
                    <label><b>FECHA PLAN: </b></label>
                </td>
                <td>
                    <input type="text" value="${plan['fec_plan']}" class="tabla_kpi_text_l" style="width:200px" disabled="disabled"/> 
                </td>
            </tr>
             <tr>
                <td align="right">
                     <label><b>PILA: </b></label>
                </td>
                <td>
                    <input type="text" value="${plan['pila']}" class="tabla_kpi_text_l" style="width:200px" disabled="disabled"/> 
                </td>
            </tr>
            <tr>
                <td align="right">
                    <label><b>EMBARQUE: </b></label>
                </td>
                <td>
                    <input type="text" value="${plan['nom_embarque']}" class="tabla_kpi_text_l" style="width:200px" disabled="disabled"/> 
                </td>
            </tr>
            <tr>
                <td align="right">
                    <label><b>VALOR MIN: </b></label>
                </td>
                <td>
                    <span id="val_tons_plan">
                        <input type="text" id="tons_plan" name="tons_plan" 
                           value="${plan['tons_plan']}" class="tabla_kpi_text_l"
                           style="width:100px"/> 
                    </span>
                    <script type="text/javascript">
                        var val_tons_plan = new Spry.Widget.ValidationTextField("tons_plan","real", {isRequired:true,useCharacterMasking:false, validateOn:["submit"]});
                    </script>
                </td>
            </tr>
        </table>
        <input type="hidden" id="fec_plan" name="fec_plan" value="${plan['fec_plan']}"/>
        <input type="hidden" id="embarque" name="embarque" value="${plan['embarque']}"/>
        <input type="hidden" id="pila" name="pila" value="${plan['pila']}"/>
        <input type="hidden" id="tons_plan_actual" name="tons_plan_actual" value="${plan['tons_plan']}"/>
        <table align="center">
            <tr><td class="spacer1" colspan="2"></td></tr>
            <tr>
                <td align="center" width="130">
                    <input type="submit" value="Guardar" class="boton" style="width:100px"/>
                </td>
                <td align="center" width="130">
                    <input type="button" value="Cancelar" class="boton" style="width:100px" onclick="cerrar_pop()"/>
                </td>
            </tr>
            <tr><td class="espacio1" colspan="2"></td></tr>
        </table>
    </form>
    