package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.IncidentesSeguridadBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarIncidentesSeguridad {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private Vector incidentes;
    private int numIncidentesConsultados;
    
    public ConsultarIncidentesSeguridad() {
    }


    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public Vector getIncidentes() {
    
        this.incidentes = new Vector();
                
        this.numIncidentesConsultados = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaIncidentesSeguridad");
                prepStmt = conexion.getPreparedStatement(consulta);
                
                rs = prepStmt.executeQuery();
                
                IncidentesSeguridadBean incidente = null;
                
                while (rs.next()){
                    incidente = new IncidentesSeguridadBean();
                    incidente.setCodAccidente(rs.getLong("COD_ACCIDENTE"));
                    incidente.setFecCaso(rs.getString("FEC_CASO"));
                    incidente.setDesAccidente(rs.getString("DES_ACCIDENTE"));
                    incidente.setTipoLesion(rs.getString("TIPO_LESION"));
                    incidente.setDeptoLesionado(rs.getString("DEPTO_LESIONADO"));
                    incidente.setSuperintLesionado(rs.getString("SUPERINT_LESIONADO"));
                    incidente.setEmpresa(rs.getString("EMPRESA"));
                    incidente.setNroLesionados(rs.getInt("NRO_LESIONADOS"));
                    this.incidentes.add(incidente);            
                }
                
                this.numIncidentesConsultados = this.incidentes.size();
            }
        }catch(Exception e ){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    
        return incidentes;
    }

    public int getNumIncidentesConsultados() {
        return numIncidentesConsultados;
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
