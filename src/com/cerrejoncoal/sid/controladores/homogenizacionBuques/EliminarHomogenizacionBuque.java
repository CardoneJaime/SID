package com.cerrejoncoal.sid.controladores.homogenizacionBuques;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class EliminarHomogenizacionBuque {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private String slateEliminar;
    private String msjError;
    private int numBuquesEliminados;
    private boolean eliminarBuque;
    
    public EliminarHomogenizacionBuque() {
    }


    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setSlateEliminar(String slateEliminar) {
        this.slateEliminar = slateEliminar;
    }

    public String getSlateEliminar() {
        return slateEliminar;
    }

    public String getMsjError() {
        return msjError;
    }

    public int getNumBuquesEliminados() {
        return numBuquesEliminados;
    }

    public void setEliminarBuque(boolean eliminarBuque) {
        this.eliminarBuque = eliminarBuque;
        
        if(this.eliminarBuque){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarHomogenizacionBuque");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,getSlateEliminar());
                    
                    this.numBuquesEliminados = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public boolean isEliminarBuque() {
        return eliminarBuque;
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
