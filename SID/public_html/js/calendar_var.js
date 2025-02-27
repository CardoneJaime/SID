
Calendar._DN = new Array
("Domingo",
 "Lunes",
 "Martes",
 "Miercoles",
 "Jueves",
 "Viernes",
 "Sabado",
 "Domingo");
Calendar._MN = new Array
("Enero",
 "Febrero",
 "Marzo",
 "Abril",
 "Mayo",
 "Junio",
 "Julio",
 "Agosto",
 "Septiembre",
 "Octubre",
 "Noviembre",
 "Diciembre");

Calendar._TT = {};
Calendar._TT["TOGGLE"] = "Cambiar dom-sab lun-dom";
Calendar._TT["PREV_YEAR"] = "Año Anterior (presionado)";
Calendar._TT["PREV_MONTH"] = "Mes Anterior (presionado)";
Calendar._TT["GO_TODAY"] = "Hoy";
Calendar._TT["NEXT_MONTH"] = "Prox. Mes (presionado)";
Calendar._TT["NEXT_YEAR"] = "Prox. Año (presionado)";
Calendar._TT["SEL_DATE"] = "Doble Click para Seleccionar";
Calendar._TT["DRAG_TO_MOVE"] = "Arrastrar y Soltar";
Calendar._TT["PART_TODAY"] = " (Hoy)";
Calendar._TT["MON_FIRST"] = "Lunes como primero";
Calendar._TT["SUN_FIRST"] = "Domingo Como Primero";
Calendar._TT["CLOSE"] = "Cerrar";
Calendar._TT["TODAY"] = "Hoy";



var calendar = null;  
function setActiveStyleSheet(title) {
  var i, a, main;
  for(i=0; (a = document.getElementsByTagName("link")[i]); i++) {
    if(a.getAttribute("rel").indexOf("style") != -1 && a.getAttribute("title")) {
      a.disabled = true;
      if(a.getAttribute("title") == title) a.disabled = false;
    }
  }
  document.getElementById("style").innerHTML = title;
  return false;
}

 
function selected(cal, date) {
  cal.sel.value = date;  
  if (cal.sel.id == "sel1" || cal.sel.id == "sel3" || cal.sel.id == "sel5" || cal.sel.id == "sel7")
     
    cal.callCloseHandler();
}
 
function closeHandler(cal) {
  cal.hide();                   
  Calendar.removeEvent(document, "mousedown", checkCalendar);
}
 
function checkCalendar(ev) {
  var el = Calendar.is_ie ? Calendar.getElement(ev) : Calendar.getTargetElement(ev);
  for (; el != null; el = el.parentNode)
  
    if (el == calendar.element || el.tagName == "A") break;
  if (el == null) {
     calendar.callCloseHandler();
    Calendar.stopEvent(ev);
  }
}
 function showCalendar(id, format) {
	
  var el = document.getElementById(id);
  if (calendar != null) {
     calendar.hide();            
  } else {
     var cal = new Calendar(true, null, selected, closeHandler);
    calendar = cal;                  
    cal.setRange(1900, 2070);       
    cal.create();
  }
  calendar.setDateFormat(format);     
  calendar.parseDate(el.value);      
  calendar.sel = el;                 
  calendar.showAtElement(el);       
  Calendar.addEvent(document, "mousedown", checkCalendar);
  return false;
}

var MINUTE = 60 * 1000;
var HOUR = 60 * MINUTE;
var DAY = 24 * HOUR;
var WEEK = 7 * DAY;

 function isDisabled(date) {
  var today = new Date();
  return (Math.abs(date.getTime() - today.getTime()) / DAY) > 10;
}

function flatSelected(cal, date) {
  var el = document.getElementById("preview");
  el.innerHTML = date;
}

function showFlatCalendar() {
  var parent = document.getElementById("display");

   var cal = new Calendar(true, null, flatSelected);

   cal.setDisabledHandler(isDisabled);
  cal.setDateFormat("DD, M d");
   cal.create(parent);

   cal.show();
}
