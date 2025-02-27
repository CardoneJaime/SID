package com.cerrejoncoal.sid.controladores.trenesExcepcion;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class EliminarTrenExcepcion {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private String trenEliminar;
    private String msjError;
    private int numTrenesEliminados;
    private boolean eliminarTren;
    
    public EliminarTrenExcepcion() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setTrenEliminar(String trenEliminar) {
        this.trenEliminar = trenEliminar;
    }

    public String getTrenEliminar() {
        return trenEliminar;
    }

    public String getMsjError() {
        return msjError;
    }

    public int getNumTrenesEliminados() {
        return numTrenesEliminados;
    }

    public void setEliminarTren(boolean eliminarTren) {
        this.eliminarTren = eliminarTren;
        
        if(this.eliminarTren){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarTrenExcepcion");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getTrenEliminar());
                    this.numTrenesEliminados = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public boolean isEliminarTren() {
        return eliminarTren;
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