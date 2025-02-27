var htmlCargando = "<div class='consultando_kpis'>Consultando Datos de Buques<\/div>";
        var htmlCargandoSlate = "<div class='consultando_kpis'>Consultando Slate<\/div>";
        var htmlCargandoDatos = "<div class='consultando_kpis' style='padding-top:5px !important'>Generando Datos<\/div>";
        var htmlInput = "<input type='button' value='Generar Datos del Reporte' class='boton2' onclick='generarDatosDescargue()'/>";
        var htmlCargandoInv = "<div class='consultando_kpis'>Consultando Datos Inventario<\/div>";
        var valTrenes;
        var valBalasto;
        var valOtros;
        var valDiesel;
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
        var valHoraFin;
        var datosRepDescargueDown;
        var datosRepDescargueUp;
        var generarInventarioDown;
        var generarInventarioUp;
        var valTonsReal;
        var valEstado;
        var valOrdenCargue;
        var datosEventoDown;
        var datosEventoUp;
        var valEventos;
        
        function consultarBuques(){
            var fechaReporte = document.getElementById("fechaReporte").value;
            
            if(fechaReporte==""){
                document.getElementById("msj").style.display = "block";
            }else{
                document.getElementById("buquesProg").innerHTML = htmlCargando;
                Spry.Utils.updateContent("buquesProg", "consultar_buques_programados.jsp?fechaReporte=" + fechaReporte);
            }
            return false;
        }
        
        function consultarInventario(){
            var fechaReporte = document.getElementById("fechaReporte").value;
            
            if(fechaReporte==""){
                document.getElementById("msj").style.display = "block";
            }else{
                document.getElementById("inventario").innerHTML = htmlCargandoInv;
                Spry.Utils.updateContent("inventario", "consultar_inventario_pbv.jsp?fechaReporte=" + fechaReporte);
            }
            return false;
        }
        
        function consultarCargueBuques(){
            var fechaReporte = document.getElementById("fechaReporte").value;
            
            if(fechaReporte==""){
                document.getElementById("msj").style.display = "block";
            }else{
                document.getElementById("cargueBuques").innerHTML=htmlCargando;
                Spry.Utils.updateContent("cargueBuques", "consultar_cargue_buques.jsp?fechaReporte=" + fechaReporte);
            }
            return false;
        }
        
        function consultarSlate(){
            var fechaReporte = document.getElementById("fechaReporte").value;
            
            if(fechaReporte==""){
                document.getElementById("msj").style.display = "block";
            }else{            
                var slate = document.getElementById("slate").value;
                
                if(valSlate.validate()){
                    document.getElementById("consultaSlate").innerHTML = htmlCargandoSlate;
                    Spry.Utils.updateContent("consultaSlate", "consultar_datos_slate.jsp?slate=" + slate
                                                              +"&fechaReporte=" + fechaReporte);
                }
            }
            return false;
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
        
        function confimarEliminar(codSlate,nombreBuque,fechaReporte){
            if(confirm("Está seguro eliminar la programación del buque "+codSlate+" - "+nombreBuque+" ?")){
                document.getElementById("buquesProg").innerHTML = htmlCargando;
                Spry.Utils.updateContent("buquesProg", "set_eliminar_buque_prog.jsp?fechaReporte=" + fechaReporte
                                                        + "&codSlate=" + codSlate);
            }
        }
        
        function abrirReporte(url){
        alert(url);
            window.open(url);
            
        }
        
        
        function mostrarNuevo(){
            document.getElementById("datosRepDescargue").style.visibility = "hidden";
            document.getElementById("datosRepDescargue").style.height = "0";
            document.getElementById("datosSlate").style.visibility = "visible";
            datosSlateDown.start();
            document.getElementById("imgNuevo").style.display = "none";
            document.getElementById("nuevoBuque").style.display = "none";            
            return false;
        }
        
        function mostrarFechasDescargue(){
            al_terminar();
            document.getElementById("datosSlate").style.height = "0";
            document.getElementById("datosRepDescargue").style.visibility = "visible";
            datosRepDescargueDown.start();
            return false;
        }
        
        
        function mostrarNuevoInv(){
            document.getElementById("confirmGenerarInventario").style.visibility = "hidden";
            document.getElementById("confirmGenerarInventario").style.height = "0";
            document.getElementById("nuevoInventario").style.visibility = "visible";
            nuevoInventarioDown.start();
            document.getElementById("imgNuevoInv").style.display = "none";
            document.getElementById("nuevoInv").style.display = "none";            
            return false;
        }        
        
        function mostrarGenerarInventario(){
            al_terminarInv();
            document.getElementById("nuevoInventario").style.height = "0";
            document.getElementById("confirmGenerarInventario").style.visibility = "visible";
            generarInventarioDown.start();
            return false;
        }
        
        var al_terminar = function(){
            document.getElementById("imgNuevo").style.display = "table-cell";
            document.getElementById("nuevoBuque").style.display = "table-cell";
            document.getElementById("datosSlate").style.visibility = "hidden";
            document.getElementById("datosRepDescargue").style.visibility = "hidden";
	}
        
        var al_terminarInv = function(){
            document.getElementById("imgNuevoInv").style.display = "table-cell";
            document.getElementById("nuevoInv").style.display = "table-cell";
            document.getElementById("nuevoInventario").style.visibility = "hidden";
            document.getElementById("confirmGenerarInventario").style.visibility = "hidden";
	}
        
        function consultarFechaFinSalida(){
            limpiarFechasFinSalida();
            
            var fechaIniCarguePlan = document.getElementById("fechaIniCarguePlan").value
                                    +" "+document.getElementById("horaIniCarguePlan").value;
            var tonsSolicitadas = document.getElementById("tonsSolicitadas").value;
            var rataCargue = document.getElementById("rataCargue").value;
            
            if(valRata.validate()&&valFechaIniCarguePlan.validate()&&valHora.validate()){
                Spry.Utils.updateContent("auxFechaFinSalida", "get_fecha_fin_salida.jsp?fechaIniCarguePlan=" 
                                        + fechaIniCarguePlan + "&tonsSolicitadas=" + tonsSolicitadas
                                        + "&rataCargue=" + rataCargue);                
            }
            return false;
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
        
        function generarDatosDescargue(){
            if(valFechaInicio.validate() && valHoraInicio.validate() && valFechaFin.validate() && valHoraFin.validate()){
                var fechaInicio = document.getElementById("fechaInicio").value;
                var horaInicio = document.getElementById("horaInicio").value;
                var fechaFin = document.getElementById("fechaFin").value + " " +document.getElementById("horaFin").value;
                
                document.getElementById("resulDatosDescargue").innerHTML = htmlCargandoDatos;
                
                Spry.Utils.updateContent("resulDatosDescargue", "set_reporte_descargue.jsp?fechaInicio=" 
                                        + fechaInicio + "&fechaFin=" + fechaFin
                                        +"&horaInicio=" + horaInicio);
            }
        }
        
        function generarInventario(){
            document.getElementById("confirmGenerarInventario").innerHTML = htmlCargandoDatos;
            Spry.Utils.updateContent("confirmGenerarInventario", "set_generar_inventario.jsp");
        }
        
        function habilitarDatosDescargue(){
            document.getElementById("resulDatosDescargue").innerHTML = htmlInput;
            document.getElementById("fechaInicio").value = "";
            document.getElementById("horaInicio").value = "";
            document.getElementById("fechaFin").value = "";
            document.getElementById("horaFin").value = "";
            valFechaInicio.reset();
            valHoraInicio.reset();
            valFechaFin.reset();
            valHoraFin.reset();
        }
        
        function guardarInventario(){
            if(valTonsReal.validate()){
                
                var fecha = document.getElementById("fecha").value;
                var calidad = document.getElementById("calidad").value;
                var auxSplit = calidad.split("|");
                var actToneladas = document.getElementById("actToneladas").value;
                var toneladas = document.getElementById("toneladas").value;
                
                document.getElementById("inventario").innerHTML = htmlCargandoDatos;
                
                Spry.Utils.updateContent("inventario", "set_nuevo_inventario_pbv.jsp?fecha="+fecha
                                                            +"&calidad="+auxSplit[1]
                                                            +"&actToneladas="+actToneladas
                                                            +"&toneladas="+toneladas);
            }
        }
        
        function getCalidad(){
            var rangoBtu = document.getElementById("rangoBtu");
            var auxSplit = rangoBtu.value.split("|");
            document.getElementById("calidad").selectedIndex = rangoBtu.selectedIndex;
            document.getElementById("actToneladas").value = auxSplit[2];
        }
        
         function getRangoBtu(){
            var calidad = document.getElementById("calidad");
            var auxSplit = calidad.value.split("|");
            document.getElementById("rangoBtu").selectedIndex = calidad.selectedIndex;
            document.getElementById("actToneladas").value = auxSplit[2];
        }
        
        function iniciarEdicionCargue(fechaReporte){
            document.getElementById("cargueBuques").innerHTML = htmlCargando;
            Spry.Utils.updateContent("cargueBuques", "editar_cargue_buques.jsp?fechaReporte=" + fechaReporte);
        }
        
        function obtenerInfodia(fechaReporte){
            document.getElementById("cargueBuques").innerHTML = htmlCargando;
            Spry.Utils.updateContent("cargueBuques", "set_nuevo_cargue_buques.jsp?fechaReporte=" + fechaReporte);
        }
        
        function confirmarEliminarCargue(fechaReporte){
            if(confirm("Está seguro de eliminar los datos de cargue de buques del dia "+fechaReporte+ " ?")){
                document.getElementById("cargueBuques").innerHTML = htmlCargando;
                Spry.Utils.updateContent("cargueBuques", "set_eliminar_cargue_buques.jsp?fechaReporte=" + fechaReporte);
            }
        }
        
        var al_iniciar_edicion_eventos = function (){
            document.getElementById("eventos").style.display = "none";
            document.getElementById("datosEventos").style.display = "block";
            document.getElementById("desEventos").value = document.getElementById("auxEventos").value;
        }
        
        var al_terminar_edicion_eventos = function (){
            document.getElementById("eventos").style.display = "block";
        };
        
        function editarEventos(){
            var fechaReporte = document.getElementById("fechaReporte").value;
            var eventos = document.getElementById("desEventos").value;
            eventos = eventos.replace("\n","[br]");
            document.getElementById("cargueBuques").innerHTML = htmlCargando;
            Spry.Utils.updateContent("cargueBuques", "set_editar_eventos_cargue.jsp?fechaReporte=" + fechaReporte
                                                     +"&eventos=" + eventos);
        }
        
        function confimarEliminarEventos(fechaReporte){
            if(document.getElementById("auxEventos").value!="") {
                if(confirm("Está seguro eliminar los eventos de cargue de buques ?")){
                    document.getElementById("cargueBuques").innerHTML = htmlCargando;
                    Spry.Utils.updateContent("cargueBuques", "set_eliminar_eventos_cargue.jsp?fechaReporte=" + fechaReporte);
                }
            }else{
                alert("No hay eventos que eliminar !");
            }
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
        
        
        function editarProgramacion(){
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
                var rataCargue = document.getElementById("rataCargue").value;
                var fechaIniCarguePlan = document.getElementById("fechaIniCarguePlan").value;
                var horaIniCarguePlan = document.getElementById("horaIniCarguePlan").value;
                var estado = document.getElementById("estado").value;
                var ordenCargue = document.getElementById("ordenCargue").value;
                var tipoCarbon = document.getElementById("tipoCarbon").value;
                var codSlate = document.getElementById("codSlate").value;
                var fechaIngreso = document.getElementById("fechaIngreso").value;
                
                var parametros = "nombreBuque=" + nombreBuque + "&rataCargue=" + rataCargue + 
                                "&fechaIniCarguePlan=" + fechaIniCarguePlan + "&horaIniCarguePlan=" + horaIniCarguePlan + 
                                "&estado=" + estado + "&ordenCargue=" + ordenCargue + 
                                "&tipoCarbon=" + tipoCarbon + "&codSlate=" + codSlate + 
                                "&fechaIngreso=" + fechaIngreso
            
                document.getElementById("consultaSlate").innerHTML = htmlCargandoDatos;
                    
                Spry.Utils.updateContent("consultaSlate", "set_editar_buque_prog.jsp?" + parametros); 
            }
        }
        