var htmlCargando = "<div class='consultando_kpis'>Consultando Indicadores<\/div>";
var htmlGuardandoEvento = "<div class='consultando_kpis'>Guardando los Indicadores<\/div>";

function consultarIndicadores(){
    var fechaOee = document.getElementById("fechaBusqueda").value;
    
    if(fechaOee==""){
        document.getElementById("msj").style.display = "block";
    }else{
        document.getElementById("indicadoresOee").innerHTML=htmlCargando;
        Spry.Utils.updateContent("indicadoresOee", "consultar_indicadores_oee.jsp?"
                                     +"fechaOee=" + fechaOee);
    }
    
    return false;
}

function editar(flota,fechaOee){
    document.getElementById("indicadoresOee").innerHTML = htmlCargando;
    Spry.Utils.updateContent("indicadoresOee", "editar_indicadores_oee.jsp?"
                                     +"fechaOee=" + fechaOee+"&flota="+flota);
}

function nuevoIndicador(){
    var fechaOee = document.getElementById("fechaBusqueda").value;
    document.getElementById("indicadoresOee").innerHTML = htmlCargando;
    Spry.Utils.updateContent("indicadoresOee", "nuevo_indicadores_oee.jsp?" +"fechaOee=" + fechaOee);
}

function set_editar(){
    $.ajax({
        type:"POST",
        url:$("#frm_editar").attr("action"),
        data: $("#frm_editar").serialize(),
        beforeSend:function(data){
            $("#IndicadoresOee").html(htmlGuardandoEvento);
        },
        success:function(data){
            consultarIndicadores();
        },
        error:function(responseText, textStatus, errorThrown){
            $("#IndicadoresOee").html(responseText.responseText);
        }
    });
    return false;
}

function confimarEliminar(flota_,fechaOee_){
    if(confirm("Está seguro eliminar los indicadores ?.")){
        $.ajax({
            type:"POST",
            url:"set_eliminar_indicadores_oee.jsp",
            data: {fechaOee:fechaOee_,flota:flota_},
            beforeSend:function(data){
                
            },
            success:function(data){
                consultarIndicadores();
            },
            error:function(responseText, textStatus, errorThrown){
                $("#IndicadoresOee").html(responseText.responseText);
            }
        });
    }
}

function cancelarEdicion(){
    if(confirm("Está seguro de cancelar la edición de los indicadores ?.")){
        consultarIndicadores();
    }
}
function ocultarMsj(){
    //document.getElementById("msj").style.display = "none";
}

function set_nuevo(){
    $.ajax({
        type:"POST",
        url:$("#frm_nuevo").attr("action"),
        data: $("#frm_nuevo").serialize(),
        beforeSend:function(data){
            $("#IndicadoresOee").html(htmlGuardandoEvento);
        },
        success:function(data){
            consultarIndicadores();
        },
        error:function(responseText, textStatus, errorThrown){
            $("#IndicadoresOee").html(responseText.responseText);
        }
    });
    return false;
}