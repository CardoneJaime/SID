package com.cerrejoncoal.sid.controladores.homogenizacionBuques;

import com.cerrejoncoal.sid.beans.homogenizacionBuques.HomogenizacionBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

public class ConsultarHomogenizacionBuques {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String fechaBusqueda;
    private Vector slatesHomegenizacion;
    private Vector slatesHomegenizacionMtk;
    private Vector slatesNoEncontradosMtk;
    private HomogenizacionBean slateHomegenizacion;
    private String slateBusqueda;
    private String numConsultados;
    
    public ConsultarHomogenizacionBuques() {
        setCondiciones("");
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
    }

    public void setFechaBusqueda(String fechaBusqueda) {
        this.fechaBusqueda = fechaBusqueda;
    }

    public String getFechaBusqueda() {
        return fechaBusqueda;
    }

    public Vector getSlatesHomegenizacion() {
        
        this.slatesHomegenizacion = new Vector();
        this.numConsultados = "0";
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaSlatesHomogenizacion");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones() );
                
                rs = prepStmt.executeQuery();
                
                HomogenizacionBean buque = null;
                
                while(rs.next()){
                    buque = new HomogenizacionBean();
                    buque.setSlate(rs.getString("SLATE"));
                    buque.setFecPlanLlegada(rs.getString("FEC_PLAN_LLEGADA"));
                    buque.setBuque(rs.getString("BUQUE"));
                    buque.setCliente(rs.getString("CLIENTE"));
                    buque.setCliente(rs.getString("PRODUCTO"));
                    buque.setIndSensible(rs.getString("IND_SENSIBLE"));
                    buque.setIndLimiteRechazo(rs.getString("IND_LIMITE_RECHAZO"));
                    buque.setUsrCreacion(rs.getString("USR_CREACION"));
                    buque.setFecCreacion(rs.getString("FEC_CREACION"));
                    
                    this.slatesHomegenizacion.add(buque);
                }
                
                this.numConsultados = slatesHomegenizacion.size() + "";
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return slatesHomegenizacion;
    }
    
    public Vector getSlatesHomegenizacionMtk() {
        
        this.slatesHomegenizacionMtk = new Vector();
        this.numConsultados = "";
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaSlatesHomogenizacionMtk");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones()+ " \nORDER BY FEC_PLAN.FEC_PLAN_LLEGADA");
                
                rs = prepStmt.executeQuery();
                
                HomogenizacionBean buque = null;
                
                while(rs.next()){
                    buque = new HomogenizacionBean();
                    buque.setSlate(rs.getString("SLATE"));
                    buque.setFecPlanLlegada(rs.getString("FEC_PLAN_LLEGADA"));
                    buque.setBuque(rs.getString("BUQUE"));
                    buque.setCliente(rs.getString("CLIENTE"));
                    buque.setProducto(rs.getString("PRODUCTO"));
                    buque.setIndSensible(rs.getString("IND_SENSIBLE"));
                    buque.setIndLimiteRechazo(rs.getString("IND_LIMITE_RECHAZO"));
                    if(this.slatesHomegenizacionMtk.size()<1000){
                        this.slatesHomegenizacionMtk.add(buque);
                    }else{
                        this.numConsultados = ">";
                    }
                }
                
                this.numConsultados += slatesHomegenizacionMtk.size() + "";
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return slatesHomegenizacionMtk;
    }

    public HomogenizacionBean getSlateHomegenizacion() {
        return slateHomegenizacion;
    }

    public void setSlateBusqueda(String slateBusqueda) {
        this.slateBusqueda = slateBusqueda;
    }

    public String getSlateBusqueda() {
        return slateBusqueda;
    }
    
    public void cerrarCursor() {
        try {
            if (rs != null) {
                rs.close();
                rs = null;
            }
            if (prepStmt != null) {
                prepStmt.close();
                prepStmt = null;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public String getNumConsultados() {
        return numConsultados;
    }

    public Vector getSlatesNoEncontradosMtk() {
        
        this.slatesNoEncontradosMtk = new Vector();
        this.numConsultados = "0";
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaSlatesNoEncontradosMtk");
                prepStmt = conexion.getPreparedStatement(consulta);
                
                rs = prepStmt.executeQuery();
                
                HomogenizacionBean buque = null;
                
                while(rs.next()){
                    buque = new HomogenizacionBean();
                    buque.setSlate(rs.getString("SLATE"));
                    buque.setFecPlanLlegada(rs.getString("FEC_PLAN_LLEGADA"));
                    buque.setBuque(rs.getString("BUQUE"));
                    buque.setCliente(rs.getString("CLIENTE"));
                    buque.setCliente(rs.getString("PRODUCTO"));
                    buque.setIndSensible(rs.getString("IND_SENSIBLE"));
                    buque.setUsrCreacion(rs.getString("USR_CREACION"));
                    buque.setFecCreacion(rs.getString("FEC_CREACION"));
                    
                    this.slatesNoEncontradosMtk.add(buque);
                }
                
                this.numConsultados = slatesNoEncontradosMtk.size() + "";
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return slatesNoEncontradosMtk;
    }
}
