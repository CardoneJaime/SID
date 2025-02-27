var ocultarMsj = function (){
    document.getElementById("msjX").style.display = "none";
    document.getElementById("msjY").style.display = "none";
}

var consultarPlanes =function(tipoPlan){
    ocultarMsj();
    var fechaPlan = document.getElementById("fechaBusqueda" + tipoPlan).value;
    
    if(fechaPlan==""){
        document.getElementById("msj" + tipoPlan).style.display = "block";
    }else{
        document.getElementById("planesAjustados" + tipoPlan).innerHTML=htmlCargando;
        Spry.Utils.updateContent("planesAjustados" + tipoPlan, "consultar_planes_diarios_mdc.jsp?tipoPlan="+tipoPlan+"&fechaPlan=" + fechaPlan);
    }
    
    return false;
}

$("#fechaBusquedaX").Zebra_DatePicker({
    format:'m/d/Y',
    first_day_of_week:0,
    lang_clear_date:'Borrar',
    show_icon:false,
    onSelect: consultarPlanes('X')
    });

$("#fechaBusquedaY").Zebra_DatePicker({
    format:'m/d/Y',
    show_week_number:'Wk',
    disabled_dates:['* * * 0,1,2,3,5,6'],
    first_day_of_week:0,
    lang_clear_date:'Borrar',
    show_icon:false,
    onSelect: consultarPlanes('Y')
    });

var htmlCargando = "<div class='consultando_kpis'>Consultando Planes Diarios<\/div>";
var valPlantaPrincipal;
var valPlantaSecundaria;
var valCarbonAlimentado;
var valCarbonRecuperado;
var valPorcRecuperacion;
var valNotasTrituracion;
var valNotasLavado;
var valInvSilos;
var valTrenes;
var valCapacidadPlantas;
var valCapacidadProduccion;
var valCarbonTransportado;
var valDuracion;
var valRataCargueTren;

function consultarLogPlanes(tipoPlan){
    var fechaPlan = document.getElementById("fechaBusqueda" + tipoPlan).value;
    
    if(fechaPlan==""){
        document.getElementById("msj" + tipoPlan).style.display = "block";
    }else{
        document.getElementById("planesAjustados" + tipoPlan).innerHTML=htmlCargando;
        Spry.Utils.updateContent("planesAjustados" + tipoPlan, "consultar_planes_diarios_mdc_log.jsp?"
                                     +"tipoPlan="+tipoPlan+"&fechaPlan=" + fechaPlan);
    }
    return false;
}

function iniciarEdicion(id_kpi,fechaPlan,tipoPlan){
    document.getElementById("planesAjustados" + tipoPlan).innerHTML = htmlCargando;
    Spry.Utils.updateContent("planesAjustados" + tipoPlan, "editar_planes_diarios_mdc.jsp?"
                                     +"tipoPlan=" + tipoPlan+"&fechaPlan=" + fechaPlan+"&id_kpi="+id_kpi);
}

function confimarEliminar(idKpi,desTipo,fechaPlan,tipoPlan){
    if(confirm("Está seguro eliminar "+desTipo+" ?.")){
        document.getElementById("planesAjustados" + tipoPlan).innerHTML = htmlCargando;
        Spry.Utils.updateContent("planesAjustados" + tipoPlan, "set_eliminar_planes_diarios_mdc.jsp?"
                                     +"fechaPlan=" + fechaPlan
                                     +"&tipoPlan=" + tipoPlan
                                     +"&id_kpi=" + idKpi);
    }
}

function cancelarEdicion(tipoPlan){
    if(confirm("Está seguro de cancelar la edición de planes ?.")){
        consultarPlanes(tipoPlan);
    }
}