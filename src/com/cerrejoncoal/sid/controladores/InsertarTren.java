package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.beans.TrenBean;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarTren {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private TrenBean nuevoTren;
    private int numTrenesInsertados;
    private String msjError;
    
    public InsertarTren() {
    }


    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setNuevoTren(TrenBean nuevoTren) {
        this.nuevoTren = nuevoTren;
        this.numTrenesInsertados = 0;
        this.msjError = "";
        
        if(this.nuevoTren != null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/consultaTren");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,this.nuevoTren.getCodTren());
                    
                    rs = prepStmt.executeQuery();
                    
                    if(rs.next()){
                        this.msjError = "Ya existe un tren con el mismo código";   
                    }
                    else{
                        cerrarCursor();
                        consulta = conexion.getVariableEntorno("sql/insertarTren");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        prepStmt.setString(1,this.nuevoTren.getCodTren());
                        prepStmt.setString(2,this.nuevoTren.getCodTren());
                        prepStmt.setInt(3,this.nuevoTren.getVagones());
                        prepStmt.setFloat(4,this.nuevoTren.getToneladas());    
                        this.numTrenesInsertados = prepStmt.executeUpdate(); 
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

    public TrenBean getNuevoTren() {
        return nuevoTren;
    }

    public int getNumTrenesInsertados() {
        return numTrenesInsertados;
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
