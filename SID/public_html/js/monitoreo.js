var t;
function actMinutos(codActividad){
   var obj = document.getElementById("minFaltantes" + codActividad);
   if(obj){
       var min = parseInt(Trim(obj.innerHTML)) - 1;
       
       if(min>0) {
          obj.innerHTML = min;
          t = setTimeout('actMinutos()',60000);
          
          if (min<=10){
            document.getElementById("infoKpi" + codActividad).className="msj_alert";
          }
       }
       else{
            clearTimeout(t);
            document.getElementById("msjTiempoFaltante" + codActividad).innerHTML = "(tiempo excedido)";
       }
   }

   var objExt = document.getElementById("minExtFaltantes" + codActividad);
   
   if(objExt){
        
        var minExt = parseInt(Trim(objExt.innerHTML)) - 1;
        if(minExt>0) {
        
          objExt.innerHTML = minExt;
          t = setTimeout("actMinutos("+codActividad+")",60000);
       }
       else{
            clearTimeout(t);
            document.getElementById("msjTiempoExtFaltante" + codActividad).innerHTML = "(tiempo ext. excedido)";
       }
   }
}

function iniciarConteo(codActividad){
   var obj = document.getElementById("minFaltantes" + codActividad);
   var objExt = document.getElementById("minExtFaltantes" + codActividad);
   if(obj||objExt){
        t = setTimeout('actMinutos()',60000);
    }
}