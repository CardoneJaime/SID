var htmlCargando = "<div class='consultando_kpis'>Consultando Planes Diarios<\/div>";
var htmlGuardandoEvento = "<div class='consultando_kpis'>Guardando Evento<\/div>";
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

function consultarPlanes(){
    var fechaPlan = document.getElementById("fechaBusqueda").value;
    
    if(fechaPlan==""){
        document.getElementById("msj").style.display = "block";
    }else{
        document.getElementById("planesPlantas").innerHTML=htmlCargando;
        Spry.Utils.updateContent("planesPlantas", "consultar_planes_plantas.jsp?"
                                     +"fechaPlan=" + fechaPlan);
    }
    
    return false;
}

function consultarEventos(){
    var fechaPlan = document.getElementById("fechaBusqueda").value;
    
    if(fechaPlan==""){
        document.getElementById("msj").style.display = "block";
    }else{
        document.getElementById("planesEventos").innerHTML=htmlCargando;
        Spry.Utils.updateContent("planesEventos", "planes_eventos_plantas.jsp?"
                                     +"fechaPlan=" + fechaPlan);
    }
    return false;
}

function consultarLogEventos(){
    var fechaPlan = document.getElementById("fechaBusqueda").value;
    
    if(fechaPlan==""){
        document.getElementById("msj").style.display = "block";
    }else{
        document.getElementById("planesEventos").innerHTML=htmlCargando;
        Spry.Utils.updateContent("planesEventos", "consultar_eventos_plantas_log.jsp?"
                                     +"fechaPlan=" + fechaPlan);
    }
    return false;
}

function consultarLogPlanes(){
    var fechaPlan = document.getElementById("fechaBusqueda").value;
    
    if(fechaPlan==""){
        document.getElementById("msj").style.display = "block";
    }else{
        document.getElementById("planesPlantas").innerHTML=htmlCargando;
        Spry.Utils.updateContent("planesPlantas", "consultar_planes_plantas_log.jsp?"
                                     +"fechaPlan=" + fechaPlan);
    }
    return false;
}

function iniciarEdicion(tipo,fechaPlan){
    document.getElementById("planesPlantas").innerHTML = htmlCargando;
    Spry.Utils.updateContent("planesPlantas", "editar_planes_plantas.jsp?"
                                     +"fechaPlan=" + fechaPlan+"&tipo="+tipo);
                                     
    
}

function confimarEliminarEvento(codEvento,equipo,fechaPlan,codTipoEvento){
    if(confirm("Está seguro eliminar los planes del evento "+codEvento+" (Equipo = " + equipo + ") ?.")){
        
        document.getElementById("planesEventos").innerHTML = htmlCargando;
        Spry.Utils.updateContent("planesEventos", "set_eliminar_evento_plantas.jsp?"
                                     +"fechaPlan=" + fechaPlan
                                     +"&codEvento=" + codEvento
                                     +"&equipo=" + equipo
                                     +"&codTipoEvento=" + codTipoEvento);
    }
}

function confimarEliminar(tipo,desTipo,fechaPlan){
    if(confirm("Está seguro eliminar los planes de "+desTipo+" ?.")){
        document.getElementById("planesPlantas").innerHTML=htmlCargando;
        Spry.Utils.updateContent("planesPlantas", "set_eliminar_planes_plantas.jsp?"
                                     +"fechaPlan=" + fechaPlan
                                     +"&tipo=" + tipo);
    }
}

function cancelarEdicion(){
    if(confirm("Está seguro de cancelar la edición de planes ?.")){
        consultarPlanes();
    }
}
function ocultarMsj(){
    document.getElementById("msj").style.display = "none";
}

function recuperacion(){
    var alimentadas = document.getElementById("carbonAlimentado").value;
    var porc = document.getElementById("porcRecuperacion").value;
    document.getElementById("carbonRecuperado").value = alimentadas * porc/100;
}

function verificarInfoReporte(fechaPlan){
    document.getElementById("planesPlantas").innerHTML = htmlCargando;
    Spry.Utils.updateContent("planesPlantas", "verificar_datos_rep_plantas.jsp?"
                                     +"fechaPlan=" + fechaPlan);
}

function iniciarEdicionEvento(codEvento,equipo,fechaPlan,codTipoEvento){
    
    document.getElementById("planesEventos").innerHTML=htmlCargando;
    Spry.Utils.updateContent("planesEventos", "editar_eventos_plantas.jsp?"
                                 +"fechaPlan=" + fechaPlan+"&codEvento="+codEvento
                                 +"&equipo="+equipo+"&codTipoEvento="+codTipoEvento);
}

function editarEvento(codEvento,equipo,fechaPlan,codTipoEvento){
    var duracion = document.getElementById("duracion").value;
    document.getElementById("planesEventos").innerHTML = htmlCargando;
    Spry.Utils.updateContent("planesEventos", "set_editar_evento_plantas.jsp?"
                                 +"fechaPlan=" + fechaPlan+"&codEvento="+codEvento
                                 +"&equipo="+equipo+"&codTipoEvento="+codTipoEvento
                                 +"&duracion="+duracion);
}

function nuevoEvento(fechaPlan){
    Spry.Utils.updateContent("planesEventos", "nuevo_evento_plantas.jsp?"
                                 +"fechaPlan=" + fechaPlan);
}

function listarEventos(){
    var codTipoEvento = document.getElementById("codTipoEvento").value;
    document.getElementById("nuevoEventos").innerHTML = "Consultando eventos...";
    var equipo = document.getElementById("equipo").value;
    
    Spry.Utils.updateContent("nuevoEventos", "lista_eventos_plantas.jsp?"
                                 +"codTipoEvento="+codTipoEvento
                                 +"&equipo="+equipo);
}

function consultarPlantasMims(){
    var fechaInicio = document.getElementById("fechaInicio").value;
    var fechaFin = document.getElementById("fechaFin").value;
    
    if((fechaInicio=="")||(fechaFin=="")){
        document.getElementById("msjMims").style.display = "block";
    }else{
        document.getElementById("datosMims").innerHTML=htmlCargando;
        Spry.Utils.updateContent("datosMims", "datos_plantas_mims.jsp?"
                                     +"fechaInicio=" + fechaInicio
                                     +"&fechaFin=" + fechaFin);
    }
    return false;

}

function ocultarMsjMims(){
    document.getElementById("msjMims").style.display = "none";
}

function mostrarFechaPlan(mostrar){
    if(mostrar){
        document.getElementById("frm_consulta").style.visibility= "visible";
    }
    else{
        document.getElementById("frm_consulta").style.visibility= "hidden";
    }
    
}

function guardarEvento(fechaPlan){
    if(valDuracion.validate()){
        var codTipoEvento = document.getElementById("codTipoEvento").value;
        var equipo = document.getElementById("equipo").value;
        var codEvento = document.getElementById("codEvento").value;
        var duracion = document.getElementById("duracion").value;
        
        document.getElementById("planesEventos").innerHTML = htmlGuardandoEvento;
        Spry.Utils.updateContent("planesEventos", "set_nuevo_evento_plantas.jsp?"
                                     +"fechaPlan=" + fechaPlan
                                     +"&codTipoEvento=" + codTipoEvento
                                     +"&equipo=" + equipo
                                     +"&codEvento=" + codEvento
                                     +"&duracion=" + duracion);
    }
}