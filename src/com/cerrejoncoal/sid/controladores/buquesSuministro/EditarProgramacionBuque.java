package com.cerrejoncoal.sid.controladores.buquesSuministro;

import com.cerrejoncoal.sid.beans.buquesSuministro.SlateProgramadoBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class EditarProgramacionBuque {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private SlateProgramadoBean buqueProgramadoEdicion;
    private String msjError;
    private int numBuquesEditados;
    
    
    public EditarProgramacionBuque() {
        super();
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
                    consulta = conexion.getVariableEntorno("sql/editarProgramacionBuqueSuministro");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,this.buqueProgramadoEdicion.getTipo());
                    prepStmt.setString(2,this.buqueProgramadoEdicion.getEstado());
                    prepStmt.setString(3,this.buqueProgramadoEdicion.getFecLlegada());
                    prepStmt.setString(4,this.buqueProgramadoEdicion.getFecIniDescargue());
                    prepStmt.setString(5,this.buqueProgramadoEdicion.getFecFinDescargue());
                    prepStmt.setString(6,this.buqueProgramadoEdicion.getFecSalidaBuque());
                    prepStmt.setString(7,this.buqueProgramadoEdicion.getUsrUltEdicion());
                    prepStmt.setString(8,this.buqueProgramadoEdicion.getSlate());
                    
                    this.numBuquesEditados = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public SlateProgramadoBean getBuqueProgramadoEdicion() {
        return buqueProgramadoEdicion;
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
