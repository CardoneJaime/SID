package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarAjustesInventario {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private float ajusteNorte;
    private float ajusteSur;
    private int numAjustesInsertados;
    private String msjError;
    private boolean insertar;
    
    public InsertarAjustesInventario() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setAjusteNorte(float ajusteNorte) {
        this.ajusteNorte = ajusteNorte;
    }

    public float getAjusteNorte() {
        return ajusteNorte;
    }

    public void setAjusteSur(float ajusteSur) {
        this.ajusteSur = ajusteSur;
    }

    public float getAjusteSur() {
        return ajusteSur;
    }

    public int getNumAjustesInsertados() {
        return numAjustesInsertados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setInsertar(boolean insertar) {
        this.insertar = insertar;
        
        this.numAjustesInsertados = 0;
        this.msjError = "";
        
        if(this.insertar){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarAjusteInventario");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,"TRANSITO-NORTE");
                    prepStmt.setString(2,"TRANSITO-SUR");
                    prepStmt.executeUpdate(); 
                    cerrarCursor();
                    
                    consulta = conexion.getVariableEntorno("sql/insertarAjusteInventario");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,"TRANSITO-NORTE");
                    prepStmt.setFloat(2,getAjusteNorte());
                    prepStmt.setFloat(3,getAjusteNorte());
                    prepStmt.setString(4,"NORTE");
                    prepStmt.setString(5,"NORTE");
                    
                    this.numAjustesInsertados= prepStmt.executeUpdate(); 
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
            
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarAjusteInventario");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,"TRANSITO-SUR");
                    prepStmt.setFloat(2,getAjusteSur());
                    prepStmt.setFloat(3,getAjusteSur());
                    prepStmt.setString(4,"SUR");
                    prepStmt.setString(5,"SUR");
                    
                    this.numAjustesInsertados += prepStmt.executeUpdate(); 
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
