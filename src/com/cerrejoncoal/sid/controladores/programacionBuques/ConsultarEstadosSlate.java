package com.cerrejoncoal.sid.controladores.programacionBuques;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarEstadosSlate {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private Vector estados;
    
    public ConsultarEstadosSlate() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public Vector getEstados() {
        this.estados = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaEstadosSlate");
                prepStmt = conexion.getPreparedStatement(consulta);
                
                rs = prepStmt.executeQuery();
                
                while(rs.next()){
                    this.estados.add(rs.getString("DES_ESTADO"));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return estados;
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
