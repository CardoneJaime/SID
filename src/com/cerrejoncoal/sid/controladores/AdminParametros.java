package com.cerrejoncoal.sid.controladores;

import java.util.Vector;

import javax.servlet.http.HttpServletRequest;
import java.util.Enumeration;


import com.cerrejoncoal.sid.beans.DetalleEndosoBean;
import com.cerrejoncoal.sid.beans.DetalleEntradaManualBean;
import com.cerrejoncoal.sid.beans.UsuarioActividadBean;
import com.cerrejoncoal.sid.beans.programacionBuques.CargueBuqueBean;

public class AdminParametros {
    private HttpServletRequest request;
    private Vector detallesEndoso;
    private Vector detallesEntradaManual;
    private Vector actividadesUsuario;
    private Vector cargueBuques;
    private int codEndoso;
    private int codEntradaManual;
    private String tipoEntradaManual;
    private int codActividad;
    private String usuario;
    private String usrRegistro;
    private String fechaMM_DD_YYYY;
    private String fechaYYYYMMDD;
    
    public AdminParametros() {
    }

    public void setRequest(HttpServletRequest request) {
        this.request = request;
    }

    public HttpServletRequest getRequest() {
        return request;
    }

    public Vector getDetallesEndoso() {
        this.detallesEndoso = new Vector();
        
        if(request != null){
            String parametro = "";
            Enumeration e;
            DetalleEndosoBean detalle = null;
            int idKpi = 0;
            
            for(e=request.getParameterNames();e.hasMoreElements();){
                parametro=(String)e.nextElement();
                
                if(parametro.startsWith("kpi_")){
                    try{
                        idKpi = Integer.parseInt(parametro.split("_")[1]);
                        detalle = new DetalleEndosoBean();
                        detalle.setIdKpi(idKpi);
                        if(parametro.split("_").length>2){
                            detalle.setIdKpi2(parametro.split("_")[2]);
                        }
                        detalle.setCodEndoso(getCodEndoso());
                        detalle.setDesKpi(request.getParameter("des_" + parametro));
                        detalle.setValorKpi(Double.parseDouble(request.getParameter(parametro)));
                        detalle.setValorMes(Double.parseDouble((request.getParameter("mes_" + parametro)!=null)?request.getParameter("mes_" + parametro):"0"));
                        detalle.setValorYear(Double.parseDouble((request.getParameter("year_" + parametro)!=null)?request.getParameter("year_" + parametro):"0"));
                        detallesEndoso.add(detalle);
                    }catch(Exception ex){
                        ex.printStackTrace();
                    }
                }
            }
        }
        return detallesEndoso;
    }

    public void setCodEndoso(int codEndoso) {
        this.codEndoso = codEndoso;
    }

    public int getCodEndoso() {
        return codEndoso;
    }

    public Vector getDetallesEntradaManual() {
        this.detallesEntradaManual = new Vector();
        
        if(request != null){
            String parametro = "";
            Enumeration e;
            DetalleEntradaManualBean detalle = null;
            int idKpi = 0;
            double nuevoValor = 0,  valorAnt = 0;
            
            for(e=request.getParameterNames();e.hasMoreElements();){
                parametro=(String)e.nextElement();
                
                if(parametro.startsWith("kpi_")){
                    try{
                        nuevoValor = Double.parseDouble(request.getParameter(parametro));
                        valorAnt = Double.parseDouble(request.getParameter("actual_"+parametro));
                        
                        if(("KPIS TRENES").equalsIgnoreCase(getTipoEntradaManual())){
                            nuevoValor = valorAnt + nuevoValor;
                        }
                        
                        if (nuevoValor != valorAnt){
                            idKpi = Integer.parseInt(parametro.replaceAll("kpi_",""));
                            detalle = new DetalleEntradaManualBean();
                            detalle.setCodEntradaManual(getCodEntradaManual());
                            detalle.setIdKpi(idKpi);
                            detalle.setDesKpi(request.getParameter("des_" + parametro));
                            
                            detalle.setNuevoValor(nuevoValor);
                            detalle.setValorAnt(valorAnt);
                            
                            detallesEntradaManual.add(detalle);
                        }
                    }catch(Exception ex){}
                }
            }
        }
            
    
        return detallesEntradaManual;
    }

    public void setCodEntradaManual(int codEntradaManual) {
        this.codEntradaManual = codEntradaManual;
    }

    public int getCodEntradaManual() {
        return codEntradaManual;
    }

    public void setUsuario(String usuario) {
        this.usuario = usuario;
    }

    public String getUsuario() {
        return usuario;
    }

    public void setUsrRegistro(String usuarioRegistro) {
        this.usrRegistro = usuarioRegistro;
    }

    public String getUsrRegistro() {
        return usrRegistro;
    }

    public Vector getActividadesUsuario() {
        this.actividadesUsuario = new Vector();
        
        if(request != null){
            String parametro = "";
            Enumeration e;
            UsuarioActividadBean usrAct = null;
            int codActividad = 0;
            String usuario="";
            
            for(e=request.getParameterNames();e.hasMoreElements();){
                parametro=(String)e.nextElement();
                
                if(parametro.startsWith("act_")){
                    try{
                        usrAct = new UsuarioActividadBean();
                        if(getUsuario()!=null){
                            codActividad = Integer.parseInt(parametro.replaceAll("act_",""));
                            usrAct.setCodActividad(codActividad);
                            usrAct.setUsuario(getUsuario());
                        }else{
                            usuario = parametro.replaceAll("act_","");
                            usrAct.setCodActividad(getCodActividad());
                            usrAct.setUsuario(usuario);
                        }
                        usrAct.setIndActivo("S");
                        usrAct.setUsrRegistro(getUsrRegistro());
                        
                        actividadesUsuario.add(usrAct);
                    }catch(Exception ex){}
                }
            }
        }
        return actividadesUsuario;
    }

    public void setFechaMM_DD_YYYY(String fechaMM_DD_YYYY) {
        this.fechaMM_DD_YYYY = fechaMM_DD_YYYY;
    }

    public String getFechaMM_DD_YYYY() {
        return fechaMM_DD_YYYY;
    }

    public String getFechaYYYYMMDD() {
        if(fechaMM_DD_YYYY!=null){
            fechaYYYYMMDD = fechaMM_DD_YYYY.substring(6,10) + 
                            fechaMM_DD_YYYY.substring(0,2) + 
                            fechaMM_DD_YYYY.substring(3,5);
            fechaYYYYMMDD = fechaYYYYMMDD.trim();
        }
        return fechaYYYYMMDD;
    }

    public void setCodActividad(int codActividad) {
        this.codActividad = codActividad;
    }

    public int getCodActividad() {
        return codActividad;
    }

    public Vector getCargueBuques() {
    
        this.cargueBuques = new Vector();
        
        if(request != null){
            String parametro = "";
            Enumeration e;
            CargueBuqueBean buque = null;
            String codSlate = "";
            for(e=request.getParameterNames();e.hasMoreElements();){
                parametro=(String)e.nextElement();
                
                if(parametro.startsWith("codSlate_")){
                    try{
                        codSlate = request.getParameter(parametro);
                        
                        buque = new CargueBuqueBean();
                        buque.setCodSlate(codSlate);
                        buque.setTipoCarbon(request.getParameter("tipoCarbon_"+codSlate));
                        buque.setCvObjetivo(request.getParameter("cvObjetivo_"+codSlate));
                        buque.setCvReal(request.getParameter("cvReal_"+codSlate));
                        buque.setEstado(request.getParameter("estado_"+codSlate));
                        buque.setFechaIngreso(getFechaMM_DD_YYYY());
                        
                        this.cargueBuques.add(buque);
                    }catch(Exception ex){}
                }
            }
        }
        
        return cargueBuques;
    }

    public void setTipoEntradaManual(String tipoEntradaManual) {
        this.tipoEntradaManual = tipoEntradaManual;
    }

    public String getTipoEntradaManual() {
        return tipoEntradaManual;
    }
}
