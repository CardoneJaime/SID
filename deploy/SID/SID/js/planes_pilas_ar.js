var htmlCargando = "<div class='consultando_kpis'>Consultando Datos de Pilas<\/div>";
    var htmlCargandoMtk = "<div class='consultando_kpis' style='padding-top: 20px !important;'>Consultando Datos de Minetrak<\/div>";
    var htmlRegistrando = "<div class='consultando_kpis'>Registrando Datos<\/div>";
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
    
    function consultarPlanesPilasAr(){
        var parametros = "";
        var fechaDesde = document.getElementById("fechaConsulta").value;
        var fechaHasta = document.getElementById("fechaConsultaH").value;
        
        if((fechaDesde != "")&&(fechaHasta != "")){parametros += "fechaDesde=" + fechaDesde+"&fechaHasta=" + fechaHasta;}
        
        if((parametros == "")){
            alert("Debe ingresar el rango de consulta");
        }else{
            document.getElementById("planesPilasAr").innerHTML = htmlCargando;
            Spry.Utils.updateContent("planesPilasAr", "consultar_planes_pilas_ar.jsp?" + parametros);
        }
        return false;
    }
    
    function consultarPlanesPilasArLog(){
        var parametros = "";
        var fechaDesde = document.getElementById("fechaConsulta").value;
        var fechaHasta = document.getElementById("fechaConsultaH").value;
        
        if((fechaDesde != "")&&(fechaHasta != "")){parametros += "fechaDesde=" + fechaDesde+"&fechaHasta=" + fechaHasta;}
        
        if((parametros == "")){
            alert("Debe ingresar el rango de consulta");
        }else{
            document.getElementById("planesPilasAr").innerHTML = htmlCargando;
            Spry.Utils.updateContent("planesPilasAr", "consultar_planes_pilas_ar_log.jsp?" + parametros);
        }
        return false;
    }
    
    function nuevoPlan(){
        $("#consultaSlate").html(htmlCargandoMtk);
        $("#nuevo_plan").slideDown(300,function(){consultarSlateMtk();});
        //document.getElementById("contenido_pop").innerHTML = "";
    }
    
    function cerrarNuevo(){
        $("#nuevo_plan").slideUp(300);
        //document.getElementById("contenido_pop").innerHTML = "";
    }
    
    function editarPlan(){
        var parametros = "";
        var fechaConsulta = document.getElementById("fechaConsulta").value;
        
        if(fechaConsulta != ""){parametros += "fechaConsulta=" + fechaConsulta;}
        
        if((fechaConsulta=="")){
            alert("Debe ingresar la fecha de consulta");
        }else{
            document.getElementById("planesPilasAr").innerHTML = htmlCargandoMtk;
            Spry.Utils.updateContent("planesPilasAr", "editar_planes_pilas_ar.jsp?" + parametros);
        }
        return false;
    }
     
    function confimarEliminar(nro_tren){
        if(confirm("Está seguro eliminar el tren con excepcion ["+nro_tren+"] ?")){
            document.getElementById("trenesExcepcion").innerHTML = htmlCargando;
            Spry.Utils.updateContent("trenesExcepcion", "set_eliminar_tren_excepcion.jsp?nro_tren=" + nro_tren);
        }
    }
        
    function validar(){
        var i;
        $("#tbl_planes tr").each(function(){
            $(this).find('input[type="text"]').each(function(){
                if(this.value == ""){
                    this.name = "";
                    this.disabled = true;
                }
            });
        });
        $.ajax({
            type:"POST",
            url:"set_nuevo_planes_pilas_ar.jsp",
            data:$("#frm_planes").serialize(),
            beforeSend:function(data){
                $("#consultaSlate").html(htmlCargandoMtk);
            },
            success:function(data){
                $("#nuevo_plan").slideUp(300,function(){consultarPlanesPilasAr();$("#consultaSlate").html("");});
                
            },
            error:function(responseText, textStatus, errorThrown){
                document.getElementById("planesPilasAr").innerHTML = responseText.responseText;
            }
        });
        
        return false;
    }
    
    
    function mostrarConfirmacion(req){
        Spry.Utils.setInnerHTML("consultaTren",req.xhRequest.responseText);
    }
    
    
    function agregar_buque(slate,nom_buque, agregar){
            
        //var index_buque = obj_ck.id.replace("embarque_","");
         if(agregar){
            var i = 0;
            var pila;
            if($("#th_"+slate+"_buque").size()>0){
                alert("El buque ya se encuentra incluido.\n\n "+nom_buque+" ("+slate+") ");
            }else{
                $("#tbl_planes tr").each(function(){
                    if(i == 0){
                        $(this).append('<th id="th_'+slate+'_buque">'+nom_buque+
                        '<div class="cab_buque_ar">'+
                            '<img src="img/mover_izq.png" onclick="mover_buque(this,1);"\/>'+
                            ' &nbsp; | <a href="javascript:agregar_buque(\''+slate+'\',\''+nom_buque+'\',false)">Eliminar<\/a> | &nbsp; '+
                            '<img src="img/mover_der.png" onclick="mover_buque(this,2);"\/>'+
                        '<\/div>'+
                        '<input type="hidden" name="embarque_'+slate+'" value="'+slate+'"\/>' +
                        '<input type="hidden" name="nom_embarque_'+slate+'" value="'+nom_buque+'"\/>'+
                        '<\/th>');
                    }else{
                        index_pila = this.id.replace("pila_","");
                        $(this).append("<td id='td_"+slate+"_"+index_pila+"' align='center'><input type='text' class='caja_texto_tbl' id='plan_"+slate+"_"+index_pila+"' name='plan_"+slate+"_"+index_pila+"'\/><\/td>");
                    }
                    i++;
                }); 
                $("#slate").val("");
            }            
        }else{
            if(confirm("Esta seguro de remover el buque "+ nom_buque + "?  \n\nPerderá los datos actualmente ingresados para este buque." )){
                $('#th_'+slate+'_buque').remove();
                
                $('#tbl_planes td[id^="td_'+slate+'_"]').remove();
            }else{
                //obj_ck.checked = true;
                return;
            }
        }
    }
    
    function mover_buque(obj,izq_der){
        var index = $(obj).parent().parent().index();
        if((index > 4)||(izq_der == 2)){//Si es el primer buque solo se permite a la derecha
            if(izq_der == 2){
                $("#tbl_planes tr").each(function(){
                    $(this).children(":eq("+(index + 1)+")").after($(this).children(":eq("+(index)+")"));
                });
            }else{
                $("#tbl_planes tr").each(function(){
                    $(this).children(":eq("+(index - 1)+")").before($(this).children(":eq("+(index)+")"));
                });
            }
        }
    }
    
    function consultarSlateMtk(){
        if($("#slate").val()!=""){
            $.ajax({
                type:"POST",
                url:"validar_slate_mtk_planes_pilas_ar.jsp",
                data:{fechaDesde:$("#fechaConsulta").val()},
                beforeSend:function(data){
                    $("#buscarSlate,#slate").attr("disabled","disabled");
                    //document.getElementById("planesPilasAr").innerHTML = htmlCargando;
                },
                success:function(data){
                    $("#consultaSlate").html(data);
                    $("#buscarSlate,#slate").removeAttr("disabled");
                },
                error:function(responseText, textStatus, errorThrown){
                    //document.getElementById("planesPilasAr").innerHTML = responseText.responseText;
                }
            });
        }else{
            alert("Debe ingresar primero un slate");
        }
        return false;
    }
    
    function eliminar_plan(fec_plan_,embarque_,pila_,tons_plan_,obj){
        if(confirm("Está seguro de eliminar este plan ?\n\nEmbarque: "+embarque_+"\n\nPila: "+pila_)){
            var $fila = $(obj).parent().parent();
            $.ajax({
                type:"POST",
                url:"set_eliminar_planes_pilas_ar.jsp",
                data:{fec_plan:fec_plan_,embarque:embarque_,pila:pila_,tons_plan:tons_plan_},
                beforeSend:function(data){
                    $(obj).parent().html("<img src='img/cargando2.gif'/>");
                },
                success:function(data){
                    $fila.remove();
                },
                error:function(responseText, textStatus, errorThrown){
                    alert(errorThrown);
                }
            });
        }
        return false;
    }
    
    function editar_plan(fec_plan_,embarque_,pila_,tons_plan_,obj){
        $("#div_contenedor_pop").css({height:$(document).height(),visibility:'visible'});    
        $("#div_pop").fadeIn(300);
        $.ajax({
            type:"POST",
            url:"editar_planes_pilas_ar.jsp",
            data:{fec_plan:fec_plan_,embarque:embarque_,pila:pila_,tons_plan:tons_plan_},
            beforeSend:function(data){
                document.getElementById("div_pop").innerHTML = htmlCargando;
            },
            success:function(data){
                document.getElementById("div_pop").innerHTML = data;
            },
            error:function(responseText, textStatus, errorThrown){
                alert(responseText.responseText);
            }
        });
    }
    
    function cerrar_pop(){
        $(".pop").fadeOut(300);
        $(".contenedor_pop").css({visibility:'hidden'});    
    }
    
    function set_editar_plan(){
        $("#div_contenedor_pop").css({height:$(document).height(),visibility:'visible'});    
        $("#div_pop").fadeIn(300);
        $.ajax({
            type:"POST",
            url:"set_editar_planes_pilas_ar.jsp",
            data:$("#frm_editar").serialize(),
            beforeSend:function(data){
                document.getElementById("div_pop").innerHTML = htmlCargando;
            },
            success:function(data){
                cerrar_pop();
                consultarPlanesPilasAr();
            },
            error:function(responseText, textStatus, errorThrown){
                alert(responseText.responseText);
            }
        });
        return false;
    }
    
