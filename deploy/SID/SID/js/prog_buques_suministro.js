        var htmlCargando = "<div class='consultando_kpis'>Consultando Datos de Buques<\/div>";
        var htmlCargandoSlate = "<div class='consultando_kpis'>Consultando Slate<\/div>";
        var htmlCargandoDatos = "<div class='consultando_kpis' style='padding-top:5px !important'>Generando Datos<\/div>";
        var valSlate;
        var datosSlateDown;
        var datosSlateUp;
        var valTipo;
        var valFecIniDescargue;
        var valFecFinDescargue;
        var valHorIniDescargue;
        var valHorFinDescargue;
        var valFecSalida;
        var valHorSalida;
        var valEstado;
        var datosOtrosDown;
        var datosOtrosUp;
        var valFecLlegadaOtros;
        var valHorLlegadaOtros;
        var valFecSalidaOtros;
        var valHorSalidaOtros;
        var valEstadoOtros;
        var valTipoOtros;
        var valNomBuqueOtros;
        
        function consultarBuques(){
            var fechaReporte = document.getElementById("fechaConsulta").value;
            var fechaReporteH = document.getElementById("fechaConsultaH").value;
            if(fechaReporte==""){
                document.getElementById("msj").style.display = "block";
            }else{
                document.getElementById("buquesProg").innerHTML = htmlCargando;
                Spry.Utils.updateContent("buquesProg", "consultar_buques_suministro_prog.jsp?fechaReporte=" + fechaReporte+"&fechaReporteH=" + fechaReporteH);
                
                consultarOtrosBuques();
            }
            return false;
        }
        
        function consultarOtrosBuques(){
            var fechaReporte = document.getElementById("fechaConsulta").value;
            var fechaReporteH = document.getElementById("fechaConsultaH").value;
            if(fechaReporte==""){
                document.getElementById("msj").style.display = "block";
            }else{
                document.getElementById("buquesProgOtros").innerHTML = htmlCargando;
                Spry.Utils.updateContent("buquesProgOtros", "consultar_buques_suministro_prog.jsp?otros=S&fechaReporte=" + fechaReporte+"&fechaReporteH=" + fechaReporteH);
            }
            return false;
        }
        
        function consultarSlate(){
            var fechaReporte = document.getElementById("fechaConsulta").value;
            
            if(fechaReporte==""){
                document.getElementById("msj").style.display = "block";
            }else{            
                var slate = document.getElementById("slate").value;
                
                if(valSlate.validate()){
                    document.getElementById("consultaSlate").innerHTML = htmlCargandoSlate;
                    Spry.Utils.updateContent("consultaSlate", "consultar_datos_slate_suministro.jsp?slate=" + slate
                                                              +"&fechaReporte=" + fechaReporte);
                }
            }
            return false;
        }
        
        function ocultarMsj(){
            document.getElementById("msj").style.display = "none";
        }
        
        function iniciarEdicion(fechaReporte,fechaReporteH,slate){
            mostrarNuevo();
            document.getElementById("slate").value = slate;
            document.getElementById("consultaSlate").innerHTML = htmlCargando;
            Spry.Utils.updateContent("consultaSlate", "editar_prog_buque_suministro.jsp?fechaReporte=" + fechaReporte + "&fechaReporteH=" + fechaReporteH
                                                      +"&slate=" + slate  );
        }
        
        function iniciarEdicionOtros(fechaReporte,fechaReporteH,slate){
            mostrarNuevoOtros();
            //document.getElementById("slate").value = slate;
            document.getElementById("datosOtros").innerHTML = htmlCargando;
            Spry.Utils.updateContent("datosOtros", "editar_prog_buque_suministro_otros.jsp?fechaReporte=" + fechaReporte + "&fechaReporteH=" + fechaReporteH
                                                      +"&slate=" + slate);
        }
        
        function confimarEliminar(slate,nombreBuque,fechaReporte){
            if(confirm("Está seguro eliminar la programación del buque " + slate + " - " + nombreBuque + " ?")){
                document.getElementById("buquesProg").innerHTML = htmlCargando;
                Spry.Utils.updateContent("buquesProg", "set_eliminar_buque_suministro_prog.jsp?fechaReporte=" + fechaReporte
                                                        + "&slate=" + slate);
            }
        }
        
        
        function confimarEliminarOtros(slate,nombreBuque,fechaReporte){
            if(confirm("Está seguro eliminar la programación del buque " + slate + " - " + nombreBuque + " ?")){
                document.getElementById("buquesProgOtros").innerHTML = htmlCargando;
                Spry.Utils.updateContent("buquesProgOtros", "set_eliminar_buque_suministro_prog.jsp?otros=S&fechaReporte=" + fechaReporte
                                                        + "&slate=" + slate);
            }
        }
        
        function mostrarNuevo(){
            document.getElementById("datosSlate").style.visibility = "visible";
            datosSlateDown.start();
            document.getElementById("imgNuevo").style.display = "none";
            document.getElementById("nuevoBuque").style.display = "none";            
            return false;
        }
        
        function mostrarNuevoOtros(){
            document.getElementById("datosOtros").style.visibility = "visible";
            datosOtrosDown.start();
            document.getElementById("imgNuevoOtros").style.display = "none";
            document.getElementById("nuevoBuqueOtros").style.display = "none";            
            cargarNuevoBuqueOtro();
            return false;
        }
        
        var al_terminar = function(){
            document.getElementById("imgNuevo").style.display = "inline";
            document.getElementById("nuevoBuque").style.display = "inline";
            document.getElementById("datosSlate").style.visibility = "hidden";
	}
        
        var al_terminar_otros = function(){
            document.getElementById("imgNuevoOtros").style.display = "inline";
            document.getElementById("nuevoBuqueOtros").style.display = "inline";
            document.getElementById("datosOtros").style.visibility = "hidden";
	}
        
        function limpiarFechasFinSalida(){
            document.getElementById("fechaFin").value = "";
            document.getElementById("fechaSalida").value = "";
        }
        
        function limpiarConsultaSlate(){
            document.getElementById("slate").disabled = false;
            document.getElementById("buscarSlate").disabled = false;
            document.getElementById("consultaSlate").innerHTML = "";
        }
        
        function insertarProgramacion(){
            
           var frmAdd = document.getElementById("frm_add");
           
           if(Spry.Widget.Form.validate(frmAdd)){
               Spry.Utils.submitForm(frmAdd,mostrarConfirmacion);
               document.getElementById("consultaSlate").innerHTML = htmlCargandoDatos;
           }
           
           return false;
        }
        
        function mostrarConfirmacion(req){
            Spry.Utils.setInnerHTML("consultaSlate",req.xhRequest.responseText);
        }
        
        function insertarProgramacionOtros(){
            
           var frmAdd = document.getElementById("frm_add_otros");
           
           if(Spry.Widget.Form.validate(frmAdd)){
               Spry.Utils.submitForm(frmAdd,mostrarConfirmacionOtros);
               document.getElementById("datosOtros").innerHTML = htmlCargandoDatos;
           }
           
           return false;
        }
        
        function mostrarConfirmacionOtros(req){
            Spry.Utils.setInnerHTML("datosOtros",req.xhRequest.responseText);
        }
        
        function editarProgramacion(){
           var frmEdit = document.getElementById("frm_edit");
           
           if(Spry.Widget.Form.validate(frmEdit)){
               Spry.Utils.submitForm(frmEdit,mostrarConfirmacion);
               document.getElementById("consultaSlate").innerHTML = htmlCargandoDatos;
           }
        }
        
        function editarProgramacionOtros(){
           var frmEdit = document.getElementById("frm_edit_otros");
           
           if(Spry.Widget.Form.validate(frmEdit)){
               Spry.Utils.submitForm(frmEdit,mostrarConfirmacionOtros);
               document.getElementById("datosOtros").innerHTML = htmlCargandoDatos;
           }
        }
        
        function cargarNuevoBuqueOtro(){
            Spry.Utils.updateContent("datosOtros", "nuevo_buque_otros_prog.jsp");   
        }