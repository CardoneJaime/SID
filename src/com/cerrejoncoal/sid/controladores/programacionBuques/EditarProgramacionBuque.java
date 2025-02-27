package com.cerrejoncoal.sid.controladores.programacionBuques;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.beans.programacionBuques.SlateProgramadoBean;

import com.cerrejoncoal.sid.db.Conexion;

public class EditarProgramacionBuque {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private SlateProgramadoBean buqueProgramadoEdicion;
    private String msjError;
    private int numBuquesEditados;
    
    public EditarProgramacionBuque() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setBuqueProgramadoEdicion(SlateProgramadoBean buqueProgramadoEdicion) {
        this.buqueProgramadoEdicion = buqueProgramadoEdicion;
        
        if(this.buqueProgramadoEdicion != null){
            
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarProgramacionBuque");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setInt(1,this.buqueProgramadoEdicion.getRataCargue());
                    prepStmt.setString(2,this.buqueProgramadoEdicion.getFechaIniCarguePlan());
                    prepStmt.setString(3,this.buqueProgramadoEdicion.getEstado());
                    prepStmt.setInt(4,this.buqueProgramadoEdicion.getOrdenCargue());
                    prepStmt.setString(5,this.buqueProgramadoEdicion.getTipoCarbon());
                    
                    prepStmt.setString(6,this.buqueProgramadoEdicion.getCodSlate());
                    prepStmt.setString(7,this.buqueProgramadoEdicion.getFechaIngreso());
                    
                    this.numBuquesEditados = prepStmt.executeUpdate();
                    
                    if(this.numBuquesEditados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogProgramacionBuque");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        String auxDes = "Slate: " + this.buqueProgramadoEdicion.getCodSlate() + ", "; 
                        auxDes += "Rata Cargue: " + this.buqueProgramadoEdicion.getRataCargue() + ", "; 
                        auxDes += "Fec. Inicio Cargue: " + this.buqueProgramadoEdicion.getFechaIniCarguePlan() + ", "; 
                        auxDes += "Estado: " + this.buqueProgramadoEdicion.getEstado() + ", "; 
                        auxDes += "Orden Cargue: " + this.buqueProgramadoEdicion.getOrdenCargue() + ", "; 
                        auxDes += "Tipo Carbon: " + this.buqueProgramadoEdicion.getTipoCarbon() + ", "; 
                        auxDes += "Año Slate: " + this.buqueProgramadoEdicion.getAnoSlate(); 
                        
                        prepStmt.setString(1,this.buqueProgramadoEdicion.getUsrDigitador());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"EDICION");
                        prepStmt.setString(4,this.buqueProgramadoEdicion.getCodSlate());
                        prepStmt.setString(5,"PROGRAMACION BUQUES");
                        prepStmt.executeUpdate();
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
}
