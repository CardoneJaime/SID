package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.KpiBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarAjustesInventario {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private Vector ajustes;
    private int numAjustesConsultados;
    
    public ConsultarAjustesInventario() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public Vector getAjustes() {
        ajustes = new Vector();
        this.numAjustesConsultados = 0;
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaAjustesInv");
                prepStmt = conexion.getPreparedStatement(consulta);
                 
                rs = prepStmt.executeQuery();
                
                KpiBean ajuste = null;
                
                while(rs.next()){
                    ajuste = new KpiBean();
                    ajuste.setDesKpi(rs.getString("PILA"));
                    ajuste.setValor(rs.getDouble("INV_REAL"));
                    ajuste.setValorMin(rs.getDouble("INV_INI"));
                    ajuste.setValorMax(rs.getDouble("INV_FIN"));
                    
                    this.ajustes.add(ajuste);
                }
                this.numAjustesConsultados = this.ajustes.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    
        return ajustes;
    }

    public int getNumAjustesConsultados() {
        return numAjustesConsultados;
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
