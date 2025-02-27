package com.cerrejoncoal.sid.controladores.programacionBuques;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.beans.programacionBuques.CalidadBean;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarInventarioCalidad {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private CalidadBean nuevaCalidad;
    private String msjError;
    private int numCalidadesInsertadas;
    
    public InsertarInventarioCalidad() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setNuevaCalidad(CalidadBean nuevaCalidad) {
        this.nuevaCalidad = nuevaCalidad;
        
        if(this.nuevaCalidad != null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarInventarioCalidad");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,nuevaCalidad.getFecha());
                    prepStmt.setString(2,nuevaCalidad.getCalidad());
                    prepStmt.setLong(3,nuevaCalidad.getToneladas());
                    
                    this.numCalidadesInsertadas = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public String getMsjError() {
        return msjError;
    }

    public int getNumCalidadesInsertadas() {
        return numCalidadesInsertadas;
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
