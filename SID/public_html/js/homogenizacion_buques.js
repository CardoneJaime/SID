var htmlCargando = "<div class='consultando_kpis'>Consultando Datos de Buques<\/div>";
    var htmlCargandoSlate = "<div class='consultando_kpis'>Consultando Slate<\/div>";
    var htmlCargandoDatos = "<div class='consultando_kpis' style='padding-top:5px !important'>Generando Datos<\/div>";
    var htmlInput = "<input type='button' value='Generar Datos del Reporte' class='boton2' onclick='generarDatosDescargue()'/>";
    var htmlRegistrando = "<div class='consultando_kpis'>Registrando Buques<\/div>";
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
    var valFechaFin;
    var valSlateConsulta;
    
    function consultarHomogenizacionBuques(){
        var fechaConsulta = document.getElementById("fechaConsulta").value;
        var fechaConsultaH = document.getElementById("fechaConsultaH").value;
        var slateConsulta = document.getElementById("slateConsulta").value;
        
        if((fechaConsulta=="")&&(fechaConsultaH=="")&&(slateConsulta=="")){
            document.getElementById("msj").style.display = "block";
        }else{
            document.getElementById("homogenizacionBuques").innerHTML = htmlCargando;
            Spry.Utils.updateContent("homogenizacionBuques", "consultar_homogenizacion_buques.jsp?fechaConsulta=" + fechaConsulta+"&fechaConsultaH=" + fechaConsultaH+"&slateConsulta=" + slateConsulta);
        }
        return false;
    }
    
    function consultarBuquesNoEncontradosMtk(){
        document.getElementById("buquesNoEncontradosMtk").innerHTML = htmlCargando;
        Spry.Utils.updateContent("buquesNoEncontradosMtk", "consultar_homogenizacion_buques_no_mtk.jsp");
        return false;
    }
    
    function consultarSlate(){
        var fechaConsulta = document.getElementById("fechaConsultaSlate").value;
        var fechaConsultaH = document.getElementById("fechaConsultaSlateH").value;
        
        if((fechaConsulta=="")&&(fechaConsultaH=="")&&(!valSlate.validate())){
            document.getElementById("msjSlate").style.display = "block";
        }else{            
            var slate = document.getElementById("slate").value;
            
            document.getElementById("consultaSlate").innerHTML = htmlCargandoSlate;
            Spry.Utils.updateContent("consultaSlate", "consultar_datos_slate_hom.jsp?slate=" + slate + "&fecPlanLlegada=" + fechaConsulta+ "&fecPlanLlegadaH=" + fechaConsultaH);
        }
        return false;
    }
    
    function ocultarMsjSlate(){
        document.getElementById("msjSlate").style.display = "none";
    }
    function ocultarMsj(){
        document.getElementById("msj").style.display = "none";
    }
    
    
    function iniciarEdicion(fechaReporte,slate){
        mostrarNuevo();
        document.getElementById("slate").value = slate;
        document.getElementById("consultaSlate").innerHTML = htmlCargando;
        Spry.Utils.updateContent("consultaSlate", "editar_programacion_buque.jsp?fechaReporte=" + fechaReporte
                                                  +"&slate=" + slate  );
    }
    
    function confimarEliminar(slate,buque){
        if(confirm("Está seguro eliminar el registro de sensibilidad del buque \n\n ["+slate+"] - "+buque+" ?")){
            document.getElementById("homogenizacionBuques").innerHTML = htmlCargando;
            Spry.Utils.updateContent("homogenizacionBuques", "set_eliminar_homogenizacion_buques.jsp?slate=" + slate
                                                    + "&buque=" + buque);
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
        document.getElementById("datosSlate").style.visibility = "visible";
        datosSlateDown.start();
        document.getElementById("imgNuevo").style.display = "none";
        document.getElementById("nuevoBuque").style.display = "none";            
        return false;
    }

    var al_terminar = function(){
        document.getElementById("imgNuevo").style.display = "inline";
        document.getElementById("nuevoBuque").style.display = "inline";
        document.getElementById("datosSlate").style.visibility = "hidden";
    }
    
    function limpiarConsultaSlate(){
        document.getElementById("slate").disabled = false;
        document.getElementById("buscarSlate").disabled = false;
        document.getElementById("slate").value = "";
        document.getElementById("fechaConsultaSlate").value = "";
        document.getElementById("fechaConsultaSlateH").value = "";
        document.getElementById("consultaSlate").innerHTML = "";
    }
    
    
    function iniciarEdicionCargue(fechaReporte){
        document.getElementById("cargueBuques").innerHTML = htmlCargando;
        Spry.Utils.updateContent("cargueBuques", "editar_cargue_buques.jsp?fechaReporte=" + fechaReporte);
    }
    
    
    function insertarProgramacion(){
        var v1 = valFechaIniCarguePlan.validate();
        var v2 = valHora.validate();
        var v3 = valFechaFin.validate();
        var v4 = valFechaSalida.validate();
        var v5 = valTipoCarbon.validate();
        var v6 = valRata.validate();
        var v7 = valEstado.validate();
        var v8 = valOrdenCargue.validate();
                    
        if(v1&&v2&&v3&&v4&&v5&&v6&&v7&&v8){
            var nombreBuque = document.getElementById("nombreBuque").value;
            var tonsSolicitadas = document.getElementById("tonsSolicitadas").value;
            var rataCargue = document.getElementById("rataCargue").value;
            var fechaIniCarguePlan = document.getElementById("fechaIniCarguePlan").value;
            var horaIniCarguePlan = document.getElementById("horaIniCarguePlan").value;
            var fechaFin = document.getElementById("fechaFin").value;
            var fechaSalida = document.getElementById("fechaSalida").value;
            var estado = document.getElementById("estado").value;
            var ordenCargue = document.getElementById("ordenCargue").value;
            var tipoCarbon = document.getElementById("tipoCarbon").value;
            var tipoCarbon = document.getElementById("tipoCarbon").value;
            var codSlate = document.getElementById("codSlate").value;
            var anoSlate = document.getElementById("anoSlate").value;
            var fechaLlegada = document.getElementById("fechaLlegada").value;
            var fechaIngreso = document.getElementById("fechaIngreso").value;
            
            var parametros = "nombreBuque=" + nombreBuque + "&tonsSolicitadas=" + tonsSolicitadas + "&rataCargue=" + rataCargue + 
                            "&fechaIniCarguePlan=" + fechaIniCarguePlan + "&horaIniCarguePlan=" + horaIniCarguePlan + 
                            "&fechaFin=" + fechaFin + "&fechaSalida=" + fechaSalida + "&estado=" + estado + "&ordenCargue=" + ordenCargue + 
                            "&tipoCarbon=" + tipoCarbon + "&codSlate=" + codSlate + "&anoSlate=" + anoSlate + "&fechaLlegada=" + fechaLlegada + 
                            "&fechaIngreso=" + fechaIngreso
        
            document.getElementById("consultaSlate").innerHTML = htmlCargandoDatos;
                
            Spry.Utils.updateContent("consultaSlate", "set_nuevo_buque_prog.jsp?" + parametros); 
        }
        
        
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
        var frmAdd = document.getElementById("frm_add_buques");
               
        if(Spry.Widget.Form.validate(frmAdd)){
            var aux = "";
            $(":checked").each(function (){
                aux += this.value;
            });
            
            if(aux!=""){
                if(confirm("Está seguro de registrar la sensibilidad de estos buques ?" )){
                    Spry.Utils.submitForm(frmAdd,mostrarConfirmacion);
                    document.getElementById("consultaSlate").innerHTML = htmlRegistrando;
                }
            }else{
                alert("No ha asignado ninguna sensibilidad o límite de rechazo");
            }
        }else{
            alert("Faltan datos requeridos");
        }
        return false;
    }
    
    
    function mostrarConfirmacion(req){
        Spry.Utils.setInnerHTML("consultaSlate",req.xhRequest.responseText);
    }