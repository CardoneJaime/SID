package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarUrlReporte {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private String urlReporte;
    private String nomArchivoBusqueda;
    
    public ConsultarUrlReporte() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public String getUrlReporte() {
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaUrlReporte");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getNomArchivoBusqueda()); 
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    this.urlReporte = rs.getString("URL");
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return urlReporte;
    }

    public void setNomArchivoBusqueda(String nomArchivoBusqueda) {
        this.nomArchivoBusqueda = nomArchivoBusqueda;
    }

    public String getNomArchivoBusqueda() {
        return nomArchivoBusqueda;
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
