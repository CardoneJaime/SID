package com.cerrejoncoal.sid.controladores;

import com.cerrejoncoal.sid.beans.CausaExtEndosoBean;
import com.cerrejoncoal.sid.beans.EdicionEndosoBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

public class ConsultarEdicionesEndoso {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private String codEndosoBusqueda;
    private PreparedStatement prepStmt;
    private Vector edicionesEndoso;
    private int numEdicionesConsultadas;
    
    public ConsultarEdicionesEndoso() {
        super();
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

    public void setCodEndosoBusqueda(String codEndosoBusqueda) {
        this.codEndosoBusqueda = codEndosoBusqueda;
    }

    public String getCodEndosoBusqueda() {
        return codEndosoBusqueda;
    }

    public Vector getEdicionesEndoso() {
        
        this.edicionesEndoso = new Vector();
        this.numEdicionesConsultadas = 0;
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaEdicionesEndosos");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones()+ " ORDER BY FEC_EDICION");
                
                rs = prepStmt.executeQuery();
                
                EdicionEndosoBean edicion = null;
                
                while(rs.next()){
                    edicion = new EdicionEndosoBean();
                    edicion.setCodEndoso(rs.getInt("COD_ENDOSO"));
                    edicion.setFecEndosoAnt(rs.getString("FEC_ENDOSO_ANT"));
                    edicion.setHoraEndosoAnt(rs.getString("HORA_ENDOSO_ANT"));
                    edicion.setFecEndoso(rs.getString("FEC_ENDOSO"));
                    edicion.setHoraEndoso(rs.getString("HORA_ENDOSO"));
                    edicion.setCodJustificacion(rs.getInt("COD_JUSTIFICACION"));
                    edicion.setDesJustificacion(rs.getString("DES_JUSTIFICACION"));
                    edicion.setUsrEdicion(rs.getString("USR_EDICION"));
                    edicion.setFecEdicion(rs.getString("FEC_EDICION"));
                    this.edicionesEndoso.add(edicion);
                }
                this.numEdicionesConsultadas = this.edicionesEndoso.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return edicionesEndoso;
    }

    public int getNumEdicionesConsultadas() {
        return numEdicionesConsultadas;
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
