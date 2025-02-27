package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EliminarAjustesInventario {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numAjustesEliminados;
    private String msjError;
    private boolean eliminar;
    
    public EliminarAjustesInventario() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumAjustesEliminados() {
        return numAjustesEliminados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEliminar(boolean eliminar) {
        this.eliminar = eliminar;
        this.numAjustesEliminados = 0;
        this.msjError = "";
        
        if(this.eliminar){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarAjusteInventario");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,"TRANSITO-NORTE");
                    prepStmt.setString(2,"TRANSITO-SUR");
                    
                    this.numAjustesEliminados = prepStmt.executeUpdate(); 
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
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
