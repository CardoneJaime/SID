package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EditarLimiteEndoso {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int codLimiteEdicion;
    private String horaLimiteEdicion;
    private int numLimitesEditados;
    private String msjError;
    private boolean editar;
    
    public EditarLimiteEndoso() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setCodLimiteEdicion(int codLimiteEdicion) {
        this.codLimiteEdicion = codLimiteEdicion;
    }

    public int getCodLimiteEdicion() {
        return codLimiteEdicion;
    }

    public void setHoraLimiteEdicion(String horaLimiteEndicion) {
        this.horaLimiteEdicion = horaLimiteEndicion;
    }

    public String getHoraLimiteEdicion() {
        return horaLimiteEdicion;
    }

    public int getNumLimitesEditados() {
        return numLimitesEditados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEditar(boolean editar) {
        this.editar = editar;
        this.numLimitesEditados = 0;
        this.msjError = "";
        
        if(this.editar){
            try{
                rs = null;
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarLimiteEndoso");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getHoraLimiteEdicion());
                    prepStmt.setInt(2,getCodLimiteEdicion());
                    
                    this.numLimitesEditados = prepStmt.executeUpdate();
                }
            
            }catch(Exception e){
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
