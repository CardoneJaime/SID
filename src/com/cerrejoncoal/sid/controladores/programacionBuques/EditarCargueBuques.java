package com.cerrejoncoal.sid.controladores.programacionBuques;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.programacionBuques.CargueBuqueBean;

import com.cerrejoncoal.sid.db.Conexion;

public class EditarCargueBuques {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private Vector BuquesCargueEdicion;
    private String msjError;
    private int numBuquesEditados;
    private String fechaEdicion;
    private String eventosEdicion;
    private String usrEdicion;
    
    public EditarCargueBuques() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setBuquesCargueEdicion(Vector buquesCargueEdicion) {
        this.BuquesCargueEdicion = buquesCargueEdicion;
        this.msjError = "";
        this.numBuquesEditados = 0;
        
        if(this.BuquesCargueEdicion != null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarCargueBuques");
                    
                    
                    int i,n=this.BuquesCargueEdicion.size();
                    CargueBuqueBean buqueEdicion = null;
                    
                    for(i=0;i<n;i++){
                        buqueEdicion = (CargueBuqueBean)this.BuquesCargueEdicion.get(i);
                        prepStmt = conexion.getPreparedStatement(consulta);
                                               
                        prepStmt.setString(1,buqueEdicion.getTipoCarbon());
                        prepStmt.setString(2,buqueEdicion.getCvObjetivo());
                        prepStmt.setString(3,buqueEdicion.getCvReal());
                        prepStmt.setString(4,buqueEdicion.getEstado());
                        prepStmt.setString(5,buqueEdicion.getCodSlate());
                        prepStmt.setString(6,buqueEdicion.getFechaIngreso());
                        this.numBuquesEditados += prepStmt.executeUpdate();
                        prepStmt.close();
                        prepStmt = null;
                        
                        if(this.numBuquesEditados > 0){
                            String consultaLog = conexion.getVariableEntorno("sql/insertarLogProgramacionBuque");
                            prepStmt = conexion.getPreparedStatement(consultaLog);
                            String auxDes = "Slate: " + buqueEdicion.getCodSlate() + ", "; 
                            auxDes += "Cv Objetivo: " + buqueEdicion.getCvObjetivo() + ", "; 
                            auxDes += "Cv Real: " + buqueEdicion.getCvReal() + ", "; 
                            auxDes += "Estado: " + buqueEdicion.getEstado() + ", "; 
                            auxDes += "Fec. Ingreso: " + buqueEdicion.getFechaIngreso(); 
                            
                            prepStmt.setString(1,getUsrEdicion());
                            prepStmt.setString(2,auxDes);
                            prepStmt.setString(3,"EDICION");
                            prepStmt.setString(4,buqueEdicion.getCodSlate());
                            prepStmt.setString(5,"CARGUE BUQUES");
                            prepStmt.executeUpdate();
                            prepStmt.close();
                            prepStmt = null;
                        }
                    }
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public Vector getBuquesCargueEdicion() {
        return BuquesCargueEdicion;
    }

    public String getMsjError() {
        return msjError;
    }

    public int getNumBuquesEditados() {
        return numBuquesEditados;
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

    public void setFechaEdicion(String fechaEdicion) {
        this.fechaEdicion = fechaEdicion;
    }

    public String getFechaEdicion() {
        return fechaEdicion;
    }

    public void setEventosEdicion(String eventosEdicion) {
        this.eventosEdicion = eventosEdicion;
        
        this.msjError = "";
        this.numBuquesEditados = 0;
        
        try{
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/editarEventosCargueBuques");
                
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,this.eventosEdicion);
                prepStmt.setString(2,getFechaEdicion());
                
                this.numBuquesEditados = prepStmt.executeUpdate();
            }
        }catch(Exception e){
            this.msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public String getEventosEdicion() {
        return eventosEdicion;
    }

    public void setUsrEdicion(String usrEdicion) {
        this.usrEdicion = usrEdicion;
    }

    public String getUsrEdicion() {
        return usrEdicion;
    }
}
