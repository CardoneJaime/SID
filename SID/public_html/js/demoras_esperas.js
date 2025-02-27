var htmlCargando = "<div class='consultando_kpis'>Consultando demoras y esperas<\/div>";
        
        var valFechaInicial;
        var valHoraInicial;
        var valFechaFinal;
        var valHoraFinal; 
        var datosDemorasDiaDown;
        var datosDemorasDiaUp;
        var valMinCargue;
        var valMinDescargue;
        var valMinPredescargue;
        var valMinMto;
        var valEquipo;
        var valCodigo;
        var valDescripcion;
        var valCodEquipo;
        var actionFrm = "set_nuevo_demora_espera_dia.jsp";
        var auxSetTime;
        
        function consultarDemoras(){
            var auxFiltro = "";
            
            if(document.getElementById("tipoDemoras").checked){
                auxFiltro = "?tipo=D";
            }else{
                if(document.getElementById("tipoEsperas").checked){
                    auxFiltro = "?tipo=E";
                }
            }
            document.getElementById("demorasEsperas").innerHTML = htmlCargando;
            Spry.Utils.updateContent("demorasEsperas", "consultar_demoras_esperas.jsp" + auxFiltro);
            return false;
        }
        
        function consultarDemorasLog(){
           var fechaReporte = document.getElementById("fechaBusqueda").value;
            if(fechaReporte==""){
                document.getElementById("msj").style.display = "block";
            }else{
                document.getElementById("demorasEsperasLog").innerHTML = htmlCargando;
                Spry.Utils.updateContent("demorasEsperasLog", "consultar_demoras_esperas_log.jsp?fechaReporte="+fechaReporte);
                return false;
            }
            return false;
        }
        
        function consultarCabDemoras(){            
            document.getElementById("cabDemorasEsperas").innerHTML = "";
            Spry.Utils.updateContent("cabDemorasEsperas", "encabezado_demoras_esperas.jsp");
            return false;
        }
        
        function consultarDemorasDia(){
            var fechaReporte = document.getElementById("fechaBusqueda").value;
            var auxFiltro = "";
            
            if(document.getElementById("tipoDemorasDia").checked){
                auxFiltro = "&tipo=D";
                if(document.getElementById("tipo")){
                    document.getElementById("tipo").value = "D";
                }
            }else{
                if(document.getElementById("tipoEsperasDia").checked){
                    auxFiltro = "&tipo=E";
                    if(document.getElementById("tipo")){
                        document.getElementById("tipo").value = "E";
                    }
                }else{
                    if(document.getElementById("tipoMtoDia").checked){
                        auxFiltro = "&tipo=M";
                        if(document.getElementById("tipo")){
                            document.getElementById("tipo").value = "M";
                        }
                    }else{
                        if(document.getElementById("tipo")){
                            document.getElementById("tipo").value = "D";
                        }
                    }
                }
            }
            
            if(fechaReporte==""){
                document.getElementById("msj").style.display = "block";
            }else{
                document.getElementById("demorasEsperasDia").innerHTML = htmlCargando;
                Spry.Utils.updateContent("demorasEsperasDia", "consultar_demoras_esperas_dia.jsp?fechaReporte="+fechaReporte+auxFiltro);
                
                consultarDemorasLog();
                return false;
            }
        }
        
        function consultarCabDemorasDia(){
            var fechaReporte = document.getElementById("fechaBusqueda").value;
            var auxFiltro = "";
            
            if(fechaReporte==""){
                document.getElementById("msj").style.display = "block";
            }else{
                
                if(document.getElementById("tipoDemorasDia").checked){
                    auxFiltro = "&tipo=D";
                    if(document.getElementById("tipo")){
                        document.getElementById("tipo").value = "D";
                    }
                }else{
                    if(document.getElementById("tipoEsperasDia").checked){
                        auxFiltro = "&tipo=E";
                        if(document.getElementById("tipo")){
                            document.getElementById("tipo").value = "E";
                        }
                    }else{
                        if(document.getElementById("tipo")){
                            document.getElementById("tipo").value = "D";
                        }
                    }
                }
                
                
                document.getElementById("datosDemorasDia").innerHTML = "";
                Spry.Utils.updateContent("datosDemorasDia", "encabezado_demoras_esperas_dia.jsp?fechaReporte="+fechaReporte+"&tipo="+auxFiltro);
                return false;
            }
        }
        
        function ocultarMsj(){
            document.getElementById("msj").style.display = "none";
        }
        
        function mostrar_detalles(id){
            var obj = document.getElementById("detalle_"+id);
            if(obj){
                if(obj.style.display =="none"){
                    obj.style.display="table-row";
                }else{
                    obj.style.display="none";
                }
            }
        }
        
        function mostrarNuevoDia(){
            document.getElementById("datosDemorasDia").style.visibility = "visible";
            document.getElementById("datosDemorasDia").style.display = "block";
            datosDemorasDiaDown.start();
            document.getElementById("imgNuevoDia").style.display = "none";
            document.getElementById("nuevaDemoraDia").style.display = "none";            
            return false;
        }
        
        var al_terminar_dia = function(){
            document.getElementById("imgNuevoDia").style.display = "inline";
            document.getElementById("nuevaDemoraDia").style.display = "inline";
            $("#datosDemorasDia").css("height","0px");
            document.getElementById("datosDemorasDia").style.visibility = "hidden";
            if(!(document.getElementById("fechaInicial"))){
                consultarCabDemorasDia();
            }
	}
        
        var al_iniciar_dia = function(){
            actionFrm = "set_nuevo_demora_espera_dia.jsp";
            document.getElementById("frmDemorasDia").reset();
            document.getElementById("registrar_dia").value = "Registrar";
            document.getElementById("titulo_cab_dia").innerHTML = "REGISTRO DE NUEVA ESPERA/DEMORA";
                        
            document.getElementById("tipo").style.display = "inline";
            document.getElementById("hdTipo").style.display = "none";
            
            document.getElementById("fechaInicial").style.display = "inline";
            //document.getElementById("hdFechaInicial").style.display = "none";
            
            document.getElementById("horaInicial").style.display = "inline";
            
            document.getElementById("seleccionEventos").style.display = "inline";
            document.getElementById("hdCodEvento").style.display = "none";
            
            document.getElementById("codEquipo").style.display = "inline";
            //document.getElementById("hdCodEquipo").style.display = "none";
            
            
            if(document.getElementById("tipoDemorasDia").checked){
                
                if(document.getElementById("tipo")){
                    document.getElementById("tipo").value = "D";
                }
            }else{
                if(document.getElementById("tipoEsperasDia").checked){
                    
                    if(document.getElementById("tipo")){
                        document.getElementById("tipo").value = "E";
                    }
                }else{
                    if(document.getElementById("tipo")){
                        document.getElementById("tipo").value = "D";
                    }
                }
            }
	}
        
        var al_iniciar = function(){
            
            document.getElementById("frmDemoras").action = "set_nuevo_demora_espera.jsp";
            document.getElementById("frmDemoras").reset();
            document.getElementById("registrar").value = "Registrar";
            document.getElementById("titulo_cab").innerHTML = "REGISTRO DE NUEVA ESPERA O DEMORA";
            
            document.getElementById("codigo").style.display = "inline";
            document.getElementById("hdCodigo").style.display = "none";
	}
        
        function mostrarNuevo(){
            document.getElementById("imgNuevo").style.display = "none";
            document.getElementById("nuevaDemora").style.display = "none";
            document.getElementById("frmDemoras").style.width = "100%";
            document.getElementById("frmDemoras").style.height = "100%";
            
            $("#cabDemorasEsperas").slideDown(500);
            return false;
        }
        
        function al_terminar(){
            $("#cabDemorasEsperas").slideUp(500);
            document.getElementById("imgNuevo").style.display = "inline";
            document.getElementById("nuevaDemora").style.display = "inline";
	}
        
        function listarDemoras(){
            var tipo = document.getElementById("tipo").value;
            document.getElementById("seleccionEventos").innerHTML = "Consultando " + (tipo=="D")?"Demoras":"Esperas" + "...";
            Spry.Utils.updateContent("seleccionEventos", "lista_demoras_esperas.jsp?tipo=" + tipo);
        }
        
        function registrarDemoraDia(fecha){
            if(valFechaInicial.validate() && valHoraInicial.validate() &&
               valFechaFinal.validate() && valHoraFinal.validate() &&
               valMinCargue.validate() && valMinDescargue.validate()&& valMinPredescargue.validate()&& valMinMto.validate()){
               
               var tipo = document.getElementById("tipo").value;
               var fechaInicial = document.getElementById("fechaInicial").value + " " + document.getElementById("horaInicial").value;
               var fechaFinal = document.getElementById("fechaFinal").value + " " + document.getElementById("horaFinal").value;
               var comentario = document.getElementById("comentario").value;
               var codEvento = document.getElementById("codEvento").value;
               var embarque = document.getElementById("embarque").value;
               var minAfectaCargue = document.getElementById("minAfectaCargue").value;
               var minAfectaDescargue = document.getElementById("minAfectaDescargue").value;
               var minAfectaPredescargue = document.getElementById("minAfectaPredescargue").value;
               var minAfectaMto = document.getElementById("minAfectaMto").value;
               var nroTren = document.getElementById("nroTren").value;
               var codEquipo = document.getElementById("codEquipo").value;
            }
        }
        
        function setDescripcionSelect(objSelect,objHidden){
            var obj = document.getElementById(objSelect);
            if(obj){
                document.getElementById(objHidden).value = obj.options[obj.selectedIndex].text;
            }
        }
        
        function validarMinutos(){
            var valFecInicial = valFechaInicial.validate();
            var valFecFinal = valFechaFinal.validate();
            var valHrInicial = valHoraInicial.validate();
            var valHrFinal = valHoraFinal.validate();
            var valMCargue = valMinCargue.validate();
            var valMDescargue = valMinDescargue.validate();
            var valMPredescargue = valMinPredescargue.validate();
            var valMMto = valMinMto.validate();
            var valEq = valCodEquipo.validate();
            
            if(valFecInicial&&valFecFinal&&valHrInicial&&valHrFinal&&valMCargue&&valMDescargue&&valMPredescargue&&valMMto){
                var fechaInicial = document.getElementById("fechaInicial").value;
                var horaInicial = document.getElementById("horaInicial").value;
                
                var mesInicial = (String(fechaInicial).substring(0,2));
                var diaInicial = (String(fechaInicial).substring(3,5));            
                var anoInicial = (String(fechaInicial).substring(6,10));
                var hhInicial = parseInt(String(horaInicial).substring(0,2),10);
                var mmInicial = parseInt(String(horaInicial).substring(3,5),10);
                
                var dateInicial = new Date(anoInicial,mesInicial-1,diaInicial,hhInicial,mmInicial,0);
                
                var fechaFinal = document.getElementById("fechaFinal").value;
                var horaFinal = document.getElementById("horaFinal").value;
                
                var mesFinal = (String(fechaFinal).substring(0,2));
                var diaFinal = (String(fechaFinal).substring(3,5));            
                var anoFinal = (String(fechaFinal).substring(6,10));
                var hhFinal = parseInt(String(horaFinal).substring(0,2),10);
                var mmFinal = parseInt(String(horaFinal).substring(3,5),10);
                
                var dateFinal = new Date(anoFinal,mesFinal-1,diaFinal,hhFinal,mmFinal,0);
                
                if(dateFinal>dateInicial){
                    var minDif = (dateFinal - dateInicial)/60000;
                    
                    var minCargue = document.getElementById("minAfectaCargue").value;
                    
                    if(minCargue > minDif){
                        alert("Los minutos que afectan el cargue no pueden ser mayor a " + minDif + " minutos.");
                    }else{
                        var minDescargue = document.getElementById("minAfectaDescargue").value;
                        if(minDescargue > minDif){
                            alert("Los minutos que afectan el descargue no pueden ser mayor a " + minDif + " minutos.");
                        }else{
                            var minPredescargue = document.getElementById("minAfectaPredescargue").value;
                            if(minPredescargue > minDif){
                                alert("Los minutos que afectan el predescargue no pueden ser mayor a " + minDif + " minutos.");
                            }else{
                                var minMto = document.getElementById("minAfectaMto").value;
                                if(minPredescargue > minDif){
                                    alert("Los minutos que afectan el mantenimiento no pueden ser mayor a " + minDif + " minutos.");
                                }else{
                                    return valEq;
                                }
                            }
                        }
                    }
                }else{
                    alert("La fecha/hora final debe ser mayor a la fecha/hora inicial");
                }
            }
            return false;
        }
        
        function setMinutos(tipo){
            var valFecInicial = valFechaInicial.validate();
            var valFecFinal = valFechaFinal.validate();
            var valHrInicial = valHoraInicial.validate();
            var valHrFinal = valHoraFinal.validate();
            
            if(valFecInicial&&valFecFinal&&valHrInicial&&valHrFinal){
                var fechaInicial = document.getElementById("fechaInicial").value;
                var horaInicial = document.getElementById("horaInicial").value;
                
                var mesInicial = (String(fechaInicial).substring(0,2));
                var diaInicial = (String(fechaInicial).substring(3,5));            
                var anoInicial = (String(fechaInicial).substring(6,10));
                var hhInicial = parseInt(String(horaInicial).substring(0,2),10);
                var mmInicial = parseInt(String(horaInicial).substring(3,5),10);
                
                var dateInicial = new Date(anoInicial,mesInicial-1,diaInicial,hhInicial,mmInicial,0);
                
                var fechaFinal = document.getElementById("fechaFinal").value;
                var horaFinal = document.getElementById("horaFinal").value;
                
                var mesFinal = (String(fechaFinal).substring(0,2));
                var diaFinal = (String(fechaFinal).substring(3,5));            
                var anoFinal = (String(fechaFinal).substring(6,10));
                var hhFinal = parseInt(String(horaFinal).substring(0,2),10);
                var mmFinal = parseInt(String(horaFinal).substring(3,5),10);
                
                var dateFinal = new Date(anoFinal,mesFinal-1,diaFinal,hhFinal,mmFinal,0);
                
                if(dateFinal>dateInicial){
                    var minDif = (dateFinal - dateInicial)/60000;
                    if(tipo=="cargue"){
                        document.getElementById("minAfectaCargue").value = minDif;
                    }else{
                        if(tipo=="descargue"){
                            document.getElementById("minAfectaDescargue").value = minDif;
                        }else{
                            if(tipo=="predescargue"){
                            document.getElementById("minAfectaPredescargue").value = minDif;
                            }else{
                                document.getElementById("minAfectaMto").value = minDif;
                            }
                        }
                    }
                    
                }else{
                    
                    document.getElementById("minAfectaCargue").value = "";
                    document.getElementById("minAfectaDescargue").value = "";
                    document.getElementById("minAfectaPredescargue").value = "";
                    document.getElementById("minAfectaMto").value = "";
                    alert("La fecha/hora final debe ser mayor a la fecha/hora inicial");
                }
            }
            return false;
        }
                
        function confirmarEliminarDia(codEvento,fechaInicial,tipo,codEquipo){
            if(confirm("Está seguro eliminar la demora "+codEvento+" del día "+fechaInicial+" ?")){
                mostrarTablaFiltro(false,"datosDemorasDia");
                mostrarTablaFiltro(false,"tabla_filtro_dia");
                document.getElementById("demorasEsperasDia").innerHTML = htmlCargando;
                Spry.Utils.updateContent("demorasEsperasDia", "set_eliminar_demora_espera_dia.jsp?codEvento=" + codEvento
                                                        + "&fechaInicial=" + fechaInicial
                                                        + "&tipo="+tipo
                                                        + "&codEquipo="+codEquipo);
            }
        }
        
        function confirmarEliminar(codigo,descripcion){
            if(confirm("Está seguro eliminar la demora "+codigo + " - " + descripcion +" ?")){
                
                mostrarTablaFiltro(false,"cabDemorasEsperas"); 
                mostrarTablaFiltro(false,"tabla_filtro");
                
                document.getElementById("demorasEsperas").innerHTML = htmlCargando;
                Spry.Utils.updateContent("demorasEsperas", "set_eliminar_demora_espera.jsp?codigo=" + codigo 
                                                            +"&descripcion=" +descripcion );
            }
        }
        
        function mostrarTablaFiltro(mostrar,tabla){
           document.getElementById(tabla).style.display = (mostrar)?"block":"none";
        }
        
        function iniciarEdicionDia(codEvento,descripcion,fechaInicial,tipo,codEquipo,desEquipo,fechaFinal,comentario,embarque,nroTren,minAfectaCargue,minAfectaDescargue,minAfectaPredescargue,nroMuelle,minAfectaMto,grupo){
            
            if(!(document.getElementById("frmDemorasDia"))){
                al_terminar_dia();
                alert("Cerrado el panel de confirmación....");
            }
            
            actionFrm = "set_editar_demora_espera_dia.jsp";            
            document.getElementById("frmDemorasDia").reset();
            document.getElementById("registrar_dia").value = "Editar";
            
            document.getElementById("tipo").value = tipo;
            document.getElementById("tipo").style.display = "none";
            document.getElementById("hdTipo").style.display = "inline";
            document.getElementById("hdTipo").innerHTML = (tipo=="D")?"DEMORA":"ESPERA";
            
            var auxSplit = fechaInicial.split(" ");
            document.getElementById("titulo_cab_dia").innerHTML = "EDICION DE ESPERA/DEMORA DEL DIA : " + auxSplit[0];
            document.getElementById("fechaInicial").value = auxSplit[0];
            document.getElementById("hdFechaInicial").value = fechaInicial;
            
            document.getElementById("horaInicial").value = auxSplit[1];
               
            document.getElementById("codEventoEdicion").value = codEvento;
            document.getElementById("seleccionEventos").style.display = "none";
            document.getElementById("hdCodEvento").style.display = "inline";
            document.getElementById("hdCodEvento").innerHTML = descripcion;
            
            document.getElementById("codEquipo").value = codEquipo;
            document.getElementById("hdCodEquipo").value = codEquipo;
            
            auxSplit = fechaFinal.split(" ");
            document.getElementById("fechaFinal").value = auxSplit[0];
            document.getElementById("horaFinal").value = auxSplit[1];
            document.getElementById("grupo").value = grupo;
            
            if(comentario != "--"){
                document.getElementById("comentario").value = comentario;
            }
            
            document.getElementById("embarque").value = embarque;
            
            if(document.getElementById("embarque").value == ""){
                auxSplit = embarque.split(" - ");
                
                document.getElementById("embarqueManual1").style.display = "inline";
                document.getElementById("embarqueManual2").style.display = "inline";
                document.getElementById("sepEmabarqueManual").style.display = "inline";
                
                document.getElementById("embarque").style.display = "none";
                document.getElementById("embarqueManual1").value = auxSplit[0];
                document.getElementById("embarqueManual2").value = auxSplit[1];
            }
            document.getElementById("nroTren").value = nroTren;
            
            if((nroTren!="")&&(document.getElementById("nroTren").value=="")){
                document.getElementById("nroTrenManual").style.display = "inline";
                document.getElementById("nroTren").style.display = "none";
                document.getElementById("nroTrenManual").value = nroTren;
            }
            document.getElementById("minAfectaCargue").value = minAfectaCargue;
            document.getElementById("minAfectaDescargue").value = minAfectaDescargue;
            document.getElementById("minAfectaPredescargue").value = minAfectaPredescargue;
            document.getElementById("minAfectaMto").value = minAfectaMto;
            document.getElementById("nroMuelle").value = nroMuelle;
            datosDemorasDiaDown.start();
        }
        
        function iniciarEdicion(codEvento,descripcion,tipo,indAfectaCargue,indAfectaDescargue,equipo,indActivo){
            
            document.getElementById("titulo_cab").innerHTML = "EDICION DE ESPERA/DEMORA : " + codEvento;
            document.getElementById("frmDemoras").action = "set_editar_demora_espera.jsp";            
            document.getElementById("frmDemoras").reset();
            document.getElementById("registrar").value = "Editar";
            
            document.getElementById("codigo").value = codEvento;
            document.getElementById("codigo").style.display = "none";
            document.getElementById("hdCodigo").style.display = "inline";
            document.getElementById("hdCodigo").innerHTML = codEvento;
            document.getElementById("tipo").value = tipo;
            document.getElementById("descripcion").value = descripcion;
            document.getElementById("equipo").value = equipo;
            
            if(indAfectaCargue == "S"){
                document.getElementById("indAfectaCargue").checked =  true;
            }
            
            if(indAfectaDescargue == "S"){
                document.getElementById("indAfectaDescargue").checked =  true;
            }
             if(indActivo == "S"){
                document.getElementById("getIndActivo").checked =  true;
            }
            document.getElementById("frmDemoras").style.width = "100%";
            document.getElementById("frmDemoras").style.height = "100%";
            $("#cabDemorasEsperas").slideDown(500);
           
        }
        
        function insertarDemoraEsperaDia(){
            var v1 = valFechaInicial.validate();
            var v2 = valHoraInicial.validate();
            var v3 = valFechaFinal.validate();
            var v4 = valHoraFinal.validate();
            var v5 = valMinCargue.validate();
            var v6 = valMinDescargue.validate();
            var v7 = valCodEquipo.validate();
            
            if(v1&&v2&&v3&&v4&&v5&&v6&&v7&&validarMinutos()){
                
                var tipo = document.getElementById("tipo").value;
                var codEvento = document.getElementById("codEvento").value;
                var fechaInicial = document.getElementById("fechaInicial").value;
                var horaInicial = document.getElementById("horaInicial").value;
                var comentario = document.getElementById("comentario").value;
                var fechaFinal = document.getElementById("fechaFinal").value;
                var horaFinal = document.getElementById("horaFinal").value;
                var minAfectaCargue = document.getElementById("minAfectaCargue").value;
                                
                var embarque = "";
                
                if(document.getElementById("embarqueManual1").style.display == "none"){
                    embarque = document.getElementById("embarque").value;
                }else{
                    embarque = document.getElementById("embarqueManual1").value + " - " + document.getElementById("embarqueManual2").value;
                }
                
                var nroTren ="";
                
                if(document.getElementById("nroTrenManual").style.display == "none"){
                    nroTren = document.getElementById("nroTren").value;
                }else{
                    nroTren = document.getElementById("nroTrenManual").value;
                }
                
                var minAfectaDescargue = document.getElementById("minAfectaDescargue").value;
                var minAfectaPredescargue = document.getElementById("minAfectaPredescargue").value;
                var minAfectaMto = document.getElementById("minAfectaMto").value;
                var codEquipo = document.getElementById("codEquipo").value;
                var codEventoEdicion = document.getElementById("codEventoEdicion").value;//Aplica solo al editar
                var desEvento = document.getElementById("desEvento").value;
                var hdFechaInicial = document.getElementById("hdFechaInicial").value;
                var hdCodEquipo = document.getElementById("hdCodEquipo").value;
                var nroMuelle = document.getElementById("nroMuelle").value;
                var grupo = document.getElementById("grupo").value;
                
                var parametros ="tipo=" +tipo+ "&codEvento=" + codEvento+ "&fechaInicial=" +fechaInicial+"&horaInicial=" + horaInicial + 
                                "&comentario=" + comentario + "&fechaFinal=" + fechaFinal + "&horaFinal=" + horaFinal + 
                                "&embarque=" + embarque + "&minAfectaCargue=" + minAfectaCargue + "&nroTren=" + nroTren + 
                                "&minAfectaDescargue=" + minAfectaDescargue + "&minAfectaPredescargue=" + minAfectaPredescargue + "&codEquipo=" + codEquipo + "&desEvento=" + desEvento+
                                "&hdFechaInicial=" + hdFechaInicial + "&hdCodEquipo=" + hdCodEquipo+"&codEventoEdicion="+codEventoEdicion +
                                "&nroMuelle="+nroMuelle+"&minAfectaMto="+minAfectaMto+"&grupo="+grupo;
                
                document.getElementById("datosDemorasDia").innerHTML = htmlCargando;
                Spry.Utils.updateContent("datosDemorasDia", actionFrm + "?" + parametros);
            }
        }
        
        function cambiarTrenManual(){
            if(document.getElementById("nroTrenManual").style.display == "none"){
                document.getElementById("nroTrenManual").style.display = "inline";
                document.getElementById("nroTren").style.display = "none";
                document.getElementById("nroTrenManual").value = document.getElementById("nroTren").value;
                document.getElementById("nroTrenManual").focus();
            }else{
                document.getElementById("nroTrenManual").style.display = "none";
                document.getElementById("nroTren").style.display = "inline";
            }
        }
        
        function cambiarEmbarqueManual(){
            if(document.getElementById("embarqueManual1").style.display == "none"){
                document.getElementById("embarqueManual1").style.display = "inline";
                document.getElementById("embarqueManual2").style.display = "inline";
                document.getElementById("sepEmabarqueManual").style.display = "inline";
                
                document.getElementById("embarque").style.display = "none";
                document.getElementById("embarqueManual1").value = "";
                document.getElementById("embarqueManual2").value = "";
                document.getElementById("embarqueManual1").focus();
            }else{
                document.getElementById("embarqueManual1").style.display = "none";
                document.getElementById("embarqueManual2").style.display = "none";
                document.getElementById("sepEmabarqueManual").style.display = "none";
                document.getElementById("embarque").style.display = "inline";
            }
        }