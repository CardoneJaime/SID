var htmlCargando = "<div class='consultando_kpis'>Consultando Datos de Trenes<\/div>";
    var htmlCargandoSlate = "<div class='consultando_kpis'>Consultando Trenes<\/div>";
    var htmlRegistrando = "<div class='consultando_kpis'>Registrando Trenes<\/div>";
    var valTrenes;
    var valSlate;
    var datosSlateDown;
    var datosSlateUp;
    var valHora;
    var valTipoCarbon;
    var valRata;
    var valFechaIniCarguePlan;
    var valFechaFin;
    var valFechaSalida;
    var valFechaInicio;
    var valHoraInicio;
    var valSlateConsulta;
    
    function consultarTrenes(){
        var parametros = "";
        var fechaConsulta = document.getElementById("fechaConsulta").value;
        var fechaConsultaH = document.getElementById("fechaConsultaH").value;
        var trenConsulta = document.getElementById("trenConsulta").value;
        
        if(fechaConsulta != ""){parametros += "fechaConsulta=" + fechaConsulta + "&";}
        if(fechaConsultaH != ""){parametros += "fechaConsultaH=" + fechaConsultaH + "&";}
        if(trenConsulta != ""){parametros += "trenConsulta=" + trenConsulta}
        
        if((fechaConsulta=="")&&(fechaConsultaH=="")&&(trenConsulta=="")){
            alert("Debe ingresar al menos un parámetro de consulta");
        }else{
            document.getElementById("trenesExcepcion").innerHTML = htmlCargando;
            Spry.Utils.updateContent("trenesExcepcion", "consultar_trenes_excepcion.jsp?" + parametros);
        }
        return false;
    }
     
    function consultarTren(){
        var parametros = "";
        var fechaConsulta = document.getElementById("fechaConsultaTren").value;
        var fechaConsultaH = document.getElementById("fechaConsultaTrenH").value;
        var nro_tren = document.getElementById("nro_tren").value;
        
        if(fechaConsulta != ""){parametros += "fecSalida=" + fechaConsulta + "&";}
        if(fechaConsultaH != ""){parametros += "fecSalidaH=" + fechaConsultaH + "&";}
        if(nro_tren != ""){parametros += "nro_tren=" + nro_tren}
        
        if((parametros=="")){
            alert("Debe ingresar al menos un parámetro para la consulta en Minetrak");
        }else{            
            document.getElementById("consultaTren").innerHTML = htmlCargandoSlate;
            Spry.Utils.updateContent("consultaTren", "consultar_trenes_mtk.jsp?" + parametros);
        }
        return false;
    }
    
       
    function iniciarEdicion(fechaReporte,slate){
        mostrarNuevo();
        document.getElementById("slate").value = slate;
        document.getElementById("consultaSlate").innerHTML = htmlCargando;
        Spry.Utils.updateContent("consultaSlate", "editar_programacion_buque.jsp?fechaReporte=" + fechaReporte
                                                  +"&slate=" + slate  );
    }
    
    function confimarEliminar(nro_tren){
        if(confirm("Está seguro eliminar el tren con excepcion ["+nro_tren+"] ?")){
            document.getElementById("trenesExcepcion").innerHTML = htmlCargando;
            Spry.Utils.updateContent("trenesExcepcion", "set_eliminar_tren_excepcion.jsp?nro_tren=" + nro_tren);
        }
    }
    
    function confimarEliminar2(slate,buque){
        if(confirm("Está seguro eliminar el registro de sensibilidad del buque \n\n ["+slate+"] - "+buque+" ?")){
            document.getElementById("buquesNoEncontradosMtk").innerHTML = htmlCargando;
            Spry.Utils.updateContent("buquesNoEncontradosMtk", "set_eliminar_homogenizacion_buques.jsp?noMtk=S&slate=" + slate
                                                    + "&buque=" + buque);
        }
    }
    
    function mostrarNuevo(){
        /*document.getElementById("datosSlate").style.visibility = "visible";
        datosSlateDown.start();*/
        $("#datosTren").slideDown(500);
        document.getElementById("imgNuevo").style.display = "none";
        document.getElementById("nuevoTren").style.display = "none";            
        return false;
    }
    
    function ocultarNuevo(){
        document.getElementById("imgNuevo").style.display = "inline";
        document.getElementById("nuevoTren").style.display = "inline";
        //document.getElementById("datosSlate").style.visibility = "hidden";
        $("#datosTren").slideUp(500);
    }
    
     function limpiarConsulta(){
        document.getElementById("trenConsulta").value = "";
        document.getElementById("fechaConsulta").value = "";
        document.getElementById("fechaConsultaH").value = "";
        document.getElementById("trenesExcepcion").innerHTML = "";
    }
    
    function limpiarConsultaTren(){
        document.getElementById("nro_tren").disabled = false;
        document.getElementById("buscarTren").disabled = false;
        document.getElementById("nro_tren").value = "";
        document.getElementById("fechaConsultaTren").value = "";
        document.getElementById("fechaConsultaTrenH").value = "";
        document.getElementById("consultaTren").innerHTML = "";
    }
    
    
    function iniciarEdicionCargue(fechaReporte){
        document.getElementById("cargueBuques").innerHTML = htmlCargando;
        Spry.Utils.updateContent("cargueBuques", "editar_cargue_buques.jsp?fechaReporte=" + fechaReporte);
    }
        
    function marcar(slate,marcar){
        if(marcar){
            document.getElementById("ind_sensible_" + slate).disabled = false;
            document.getElementById("ind_sensible_" + slate).style.display = "inline";
            document.getElementById("fila_" + slate).className = "marca_fila";                
        }else{
            document.getElementById("ind_sensible_" + slate).disabled = true;
            document.getElementById("ind_sensible_" + slate).checked = false;
            document.getElementById("ind_sensible_" + slate).style.display = "none";
            document.getElementById("fila_" + slate).className = "";
        }
    }
    
    function validar(){
        var frmAdd = document.getElementById("frm_add_trenes");
               
        if(Spry.Widget.Form.validate(frmAdd)){
            var aux = "";
            $(":checked").each(function (){
                aux += this.value;
            });
            
            if(aux!=""){
                if(confirm("Está seguro de registrar estos trenes con excepción ?" )){
                    Spry.Utils.submitForm(frmAdd,mostrarConfirmacion);
                    document.getElementById("consultaTren").innerHTML = htmlRegistrando;
                }
            }else{
                alert("Debe seleccionar al menos un tren");
            }
        }else{
            alert("Faltan datos requeridos");
        }
        return false;
    }
    
    
    function mostrarConfirmacion(req){
        Spry.Utils.setInnerHTML("consultaTren",req.xhRequest.responseText);
    }