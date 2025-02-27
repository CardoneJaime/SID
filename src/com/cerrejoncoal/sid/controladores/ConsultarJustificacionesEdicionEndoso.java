package com.cerrejoncoal.sid.controladores;

import com.cerrejoncoal.sid.beans.CausaExtEndosoBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

public class ConsultarJustificacionesEdicionEndoso {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private String codJustificacionBusqueda;
    private PreparedStatement prepStmt;
    private Vector justificacionesEdicionEndoso;
    private int numJustificacionesConsultadas;
    
    public ConsultarJustificacionesEdicionEndoso() {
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

    public void setCodJustificacionBusqueda(String codJustificacionBusqueda) {
        this.codJustificacionBusqueda = codJustificacionBusqueda;
    }

    public String getCodJustificacionBusqueda() {
        return codJustificacionBusqueda;
    }

    public Vector getJustificacionesEdicionEndoso() {
        
        this.justificacionesEdicionEndoso = new Vector();
        this.numJustificacionesConsultadas = 0;
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaJustificacionesEdicionEndosos");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones()+ " ORDER BY DES_JUSTIFICACION");
                
                rs = prepStmt.executeQuery();
                
                CausaExtEndosoBean causa = null;
                
                while(rs.next()){
                    causa = new CausaExtEndosoBean();
                    causa.setCodCausa(rs.getInt("COD_JUSTIFICACION"));
                    causa.setDesCausa(rs.getString("DES_JUSTIFICACION"));
                    causa.setIndRespEndosador(rs.getString("IND_RESP_ENDOSADOR"));
                    this.justificacionesEdicionEndoso.add(causa);
                }
                this.numJustificacionesConsultadas = this.justificacionesEdicionEndoso.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return justificacionesEdicionEndoso;
    }

    public int getNumJustificacionesConsultadas() {
        return numJustificacionesConsultadas;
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
