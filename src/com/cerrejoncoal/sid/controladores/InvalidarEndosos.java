package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class InvalidarEndosos {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int codEndosoInvalidar;
    private int numEndososInvalidados;
    private String msjError;
    
    public InvalidarEndosos() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setCodEndosoInvalidar(int codEndosoInvalidar) {
        this.codEndosoInvalidar = codEndosoInvalidar;
        
        this.numEndososInvalidados = 0;
        this.msjError = "";
        
        try{
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/invalidarEndoso");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setInt(1,this.codEndosoInvalidar);
                
                this.numEndososInvalidados = prepStmt.executeUpdate();
            }
        }catch(Exception e){
            this.msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public int getNumEndososInvalidados() {
        return numEndososInvalidados;
    }

    public String getMsjError() {
        return msjError;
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
