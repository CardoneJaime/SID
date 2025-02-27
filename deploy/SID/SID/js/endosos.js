var t;
var validador;

function Trim(s){
    return s.replace(/^\s*/,"").replace(/\s*$/,"");            
}

function actMinutos(){
   var obj = document.getElementById("minFaltantes");
   if(obj){
       var min = parseInt(Trim(obj.innerHTML)) - 1;
       
       if(min>0) {
          obj.innerHTML = min;
          t = setTimeout('actMinutos()',60000);
          
          if (min<=10){
            document.getElementById("infoKpi").className="msj_alert";
          }
       }
       else{
            clearTimeout(t);
            document.getElementById("msjTiempoFaltante").innerHTML = "(tiempo excedido)";
            document.getElementById("endosar").style.display = "none";
       }
   }

   var objExt = document.getElementById("minExtFaltantes");
   
   if(objExt){
        
        var minExt = parseInt(Trim(objExt.innerHTML)) - 1;
        if(minExt>0) {
        
          document.getElementById("endosar").style.display = "block";
          objExt.innerHTML = minExt;
          t = setTimeout('actMinutos()',60000);
       }
       else{
            clearTimeout(t);
            document.getElementById("msjTiempoExtFaltante").innerHTML = "(tiempo ext. excedido)";
            document.getElementById("endosar").style.display = "none";
       }
   }
}

function iniciarConteo(){
   var obj = document.getElementById("minFaltantes");
   var objExt = document.getElementById("minExtFaltantes");
   if(obj||objExt){
        t = setTimeout('actMinutos()',60000);
    }
}

function confirmar(){
    if (validador.validate()){
        return confirm("Está seguro de endosar estos indicadores?  \n\n No es posible desahacer esta operación.");
    }
    return false;
}

function ocultarMsj(){
    if(validador){
        validador.reset();
    }
}