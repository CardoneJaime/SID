package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.EntradaManualBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarEntradasManules {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private EntradaManualBean entradaManual;
    private Vector entradasManuales;
    private int numEntradasConsultadas;
    
    
    public ConsultarEntradasManules() {
        setCondiciones("");
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
    }

    public EntradaManualBean getEntradaManual() {
        return entradaManual;
    }

    public Vector getEntradasManuales() {
        this.entradasManuales = new Vector();
        this.numEntradasConsultadas = 0;        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaEntradasManuales");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                 
                rs = prepStmt.executeQuery();

                EntradaManualBean entrada = null;
                
                while(rs.next()){
                   entrada = new EntradaManualBean();
                   entrada.setCodEntradaManual(rs.getInt("COD_ENTRADA_MANUAL"));
                   entrada.setTipo(rs.getString("TIPO"));
                   entrada.setJustificacion(rs.getString("JUSTIDICACION"));
                   entrada.setFecRegistro(rs.getString("FEC_REGISTRO"));
                   entrada.setUsrRegistro(rs.getString("USR_REGISTRO"));
                   entradasManuales.add(entrada);
                }
                this.numEntradasConsultadas = entradasManuales.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return entradasManuales;
    }

    public int getNumEntradasConsultadas() {
        return numEntradasConsultadas;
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
