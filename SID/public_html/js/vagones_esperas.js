$(document).ready(function(){$('#fechaBusqueda').datepicker({showAnim:''});});

var num_vagones = 3;
var htmlCargando = "<div class='consultando_kpis'>Consultando datos<\/div>";
var index_vagon_;

function consultarDemorasDia(){
    var fechaReporte = document.getElementById("fechaBusqueda").value;
    
    if(fechaReporte==""){
        document.getElementById("msj").style.display = "block";
    }else{
        document.getElementById("demorasEsperasDia").innerHTML = htmlCargando;
        Spry.Utils.updateContent("demorasEsperasDia", "consultar_vagones_esperas_dia.jsp?fechaReporte="+fechaReporte);
    }
    return false;
}

function consultarVagonesFallaApertura(){
    var fechaBusqueda = document.getElementById("fechaBusqueda").value;
    
    if(fechaBusqueda == ""){
        document.getElementById("msj").style.display = "block";
    }else{
        document.getElementById("vagonesFallaApertura").innerHTML = htmlCargando;
        Spry.Utils.updateContent("vagonesFallaApertura", "consultar_vagones_falla_apertura.jsp?fechaBusqueda="+fechaBusqueda);
    }
}

function consultarParetoVagones(){
    var diasAntes = document.getElementById("diasAntes").value;
    var locomotoras = document.getElementById("locomotoras").value;
    
    if((diasAntes == "")||(locomotoras == "")){
        alert("Debe ingresar los dias de consulta y las locomotoras");
    }else{
        document.getElementById("paretoVagones").innerHTML = htmlCargando;
        Spry.Utils.updateContent("paretoVagones", "consultar_pareto_vagones.jsp?diasAntes="+diasAntes + "&locomotoras="+locomotoras);
    }
}

function nuevos_vagones_falla_apertura(){
    document.getElementById("vagonesFallaApertura").innerHTML = htmlCargando;
    Spry.Utils.updateContent("vagonesFallaApertura", "nuevos_vagones_falla_apertura.jsp");
}

function iniciarEdicionDia(fecha,equipo,tren){
    document.getElementById("demorasEsperasDia").innerHTML = htmlCargando;
    Spry.Utils.updateContent("demorasEsperasDia", "editar_vagones_esperas_dia.jsp?fecha="+fecha+"&equipo="+equipo+"&tren=" + tren);
}

function nuevo(fecha,equipo,tren,codEvento){
    document.getElementById("demorasEsperasDia").innerHTML = htmlCargando;
    Spry.Utils.updateContent("demorasEsperasDia", "nuevos_vagones_esperas_dia.jsp?cod_evento="+codEvento+"&fecha="+fecha+"&equipo="+equipo+"&tren=" + tren);
    return false;
}

function agregar_vagon(){
    num_vagones++;
    $('#bd_vagones').append("<tr>" +
                                "<td id='val_nro_vagon_"+num_vagones+"' style='padding:5px'>" +
                                    "<input type='text' id='nro_vagon_"+num_vagones+"' name='nro_vagon_"+num_vagones+"' class='tabla_kpi_text_c' maxlength='4'\/>" + 
                                "<\/td>" +
                                "<td id='val_comentarios_"+num_vagones+"' align='center'>" + 
                                    "<input type='text' id='c_nro_vagon_"+num_vagones+"' name='c_nro_vagon_"+num_vagones+"' class='tabla_kpi_text_l' maxlength='200'\/>" +
                                "<\/td>"+
                                "<td>" +
                                    "<input type='hidden' id='causas_"+num_vagones+"' name='causas_"+num_vagones+"' value=''/>"+ 
                                    "<img src='img/causas_g.png' id='img_causas_"+num_vagones+"' onclick='edit_causas("+num_vagones+")'/>"+
                                "<\/td>" +
                                "<td><ol id='lista_"+num_vagones+"'><\/ol><\/td>"+
                            "<\/tr>");
    new Spry.Widget.ValidationTextField("val_nro_vagon_"+num_vagones, "integer", {isRequired:false});
    return false;
}

function eliminarVagon(fecha,equipo,nroVagon,index){
    if(confirm("Esta seguro de eliminar permanentemente el vagón " + nroVagon +" ?")){
        Spry.Utils.updateContent("msj_"+index, "set_eliminar_vagones_esperas_dia.jsp?fechaEvento="+fecha+"&codEquipo="+equipo+"&nroVagon=" + nroVagon);
    }
    return false;
}

function eliminarVagonFallaApertura(nroVagon,codVagon){
    if(confirm("Esta seguro de eliminar permanentemente el vagón " + nroVagon +" ?")){
        Spry.Utils.updateContent("msj_eliminar", "set_eliminar_vagones_falla_apertura.jsp?codVagon="+codVagon+"&nroVagon="+nroVagon);
    }
    return false;
}

function ocultarMsj(){
    document.getElementById("msj").style.display = "none";
}

function mostrar_detalles(id){
    var obj = document.getElementById("detalle_"+id);
    if(obj){
        if(obj.style.display =="none"){
            obj.style.display="block";
        }else{
            obj.style.display="none";
        }
    }
}

function validar_edicion(){
    var frmEdit = document.getElementById("frm_add");
    if(Spry.Widget.Form.validate(frmEdit)){
        Spry.Utils.submitForm(frmEdit,function(req){
            Spry.Utils.setInnerHTML("demorasEsperasDia",req.xhRequest.responseText);
        });
    }
    return false;
}

function validar_vagones_falla(){
    var frmEdit = document.getElementById("frm_add");
    
    $('input[id^="nro_vagon"]').each(function(){
        if(this.value != ""){
            var auxIndex = this.id.replace("nro_vagon_","");
            if(document.getElementById("fec_evento_"+auxIndex).value == ""){
                alert("Debe ingresar la fecha del evento para el vagón " + this.value);
                return false;
            }
            if(document.getElementById("hor_evento_"+auxIndex).value == ""){
                alert("Debe ingresar la hora del evento para el vagón " + this.value);
                return false;
            }
            if(document.getElementById("des_locomotora_"+auxIndex).value == ""){
                alert("Debe seleccionar la locomotora para el vagón " + this.value);
                return false;
            }
        }
    });
    
    if(Spry.Widget.Form.validate(frmEdit)){
        Spry.Utils.submitForm(frmEdit,function(req){
            Spry.Utils.setInnerHTML("vagonesFallaApertura",req.xhRequest.responseText);
        });
    }
    return false;
}

function edit_causas(index_vagon){
    index_vagon_ = index_vagon;
    $("#div_contenedor_pop").css({height:$(document).height(),visibility:'visible'});    
    //des_estandar = document.getElementById("des_est_" + cod_estandar).innerHTML;
    var causas = document.getElementById('causas_' + +index_vagon).value;
    $("#div_pop").fadeIn(300);
    document.getElementById("div_pop").innerHTML = htmlCargando;
    Spry.Utils.updateContent("div_pop","fallas_vagon_sel.jsp?&vagon=" + index_vagon + "&causas=" + causas);
}

function sel_locomotora(index_vagon){
    var fechaConsulta = document.getElementById('fec_evento_' + +index_vagon).value;
    
    if(fechaConsulta == ""){
        alert("Debe ingresar primero la fecha del evento");
    }else{
        index_vagon_ = index_vagon;
        $("#div_contenedor_pop").css({height:$(document).height(),visibility:'visible'});    
        $("#div_pop").fadeIn(300);
        document.getElementById("div_pop").innerHTML = htmlCargando;
        Spry.Utils.updateContent("div_pop","locomotoras_sel.jsp?&fechaConsulta=" + fechaConsulta);
    }
}

function cerrar_pop(){
    $(".pop").fadeOut(300);
    $(".contenedor_pop").css({visibility:'hidden'});    
}

function set_causas(){
    var causas = document.getElementById('causas_'+index_vagon_);
    var aux = "";
    var cod_falla = "";
    var n = 0;
    $('#lista_'+index_vagon_+' li').remove();
    $('[id^="ck_causa_"]:checked').each(function(){
        if(aux!="") aux += ",";
        cod_falla = this.id.replace("ck_causa_","");
        aux += cod_falla;
        n++;
        $('#lista_'+index_vagon_).append("<li>"+texto_corto(document.getElementById("des_falla_" + cod_falla).innerHTML)+"<\/li>");
    });
    causas.value = aux;
    if(aux!=""){
        $('#img_causas_'+index_vagon_).attr("src","img/causas.png");
        $('#img_causas_'+index_vagon_).attr("title",n + " fallas");
    }else{
        $('#img_causas_'+index_vagon_).attr("src","img/causas_g.png");
        $('#img_causas_'+index_vagon_).attr("title","Sin fallas");
    }
    cerrar_pop();
}

function set_locomotora(nro_tren,locomotoras){
    if(document.getElementById('des_locomotora_'+index_vagon_)){ //Registro de vagones que fallan en el descargue
        document.getElementById('des_locomotora_'+index_vagon_).value = locomotoras ;
        document.getElementById('nro_tren_'+index_vagon_).value = nro_tren;
        document.getElementById('locomotora_'+index_vagon_).value = locomotoras ;
    }else{//Consulto de pareto
        document.getElementById('locomotoras').value = locomotoras ;
    }
    cerrar_pop();
}
function texto_corto(texto){
    if(texto.length > 22){
        return texto.substring(0,22)+"...";
    }else{
        return texto;
    }
}

function consultar_loc(obj){
    alert(obj.id);
}

function sel_locomotora_pareto(){
    var diasAntes = document.getElementById('diasAntes').value;
    
    if(diasAntes == ""){
        alert("Debe ingresar primero la los días para consultar");
    }else{
        index_vagon_ = "pareto";
        $("#div_contenedor_pop").css({height:$(document).height(),visibility:'visible'});    
        $("#div_pop").fadeIn(300);
        document.getElementById("div_pop").innerHTML = htmlCargando;
        Spry.Utils.updateContent("div_pop","locomotoras_sel.jsp?&fechaConsulta=" + diasAntes);
    }
}

function mostrar_opc_consulta(mostrar){
    if(mostrar){
        document.getElementById("frm_consulta").style.visibility="visible"; 
    }else{
        document.getElementById("frm_consulta").style.visibility="hidden"; 
    }
}