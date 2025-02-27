package com.cerrejoncoal.sid.controladores;

import com.cerrejoncoal.sid.beans.CausaExtEndosoBean;
import com.cerrejoncoal.sid.beans.UsuarioBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

public class ConsultarCausasExtEndosos {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private String codCausaBusqueda;
    private PreparedStatement prepStmt;
    private Vector causasExtEndoso;
    private int numCausasConsultadas;
    
    public ConsultarCausasExtEndosos() {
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

    public void setCodCausaBusqueda(String codCausaBusqueda) {
        this.codCausaBusqueda = codCausaBusqueda;
    }

    public String getCodCausaBusqueda() {
        return codCausaBusqueda;
    }

    public Vector getCausasExtEndoso() {
        
        this.causasExtEndoso = new Vector();
        this.numCausasConsultadas = 0;
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaCausasExtEndosos");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones()+ " ORDER BY DES_CAUSA");
                
                rs = prepStmt.executeQuery();
                
                CausaExtEndosoBean causa = null;
                
                while(rs.next()){
                    causa = new CausaExtEndosoBean();
                    causa.setCodCausa(rs.getInt("COD_CAUSA"));
                    causa.setDesCausa(rs.getString("DES_CAUSA"));
                    causa.setIndRespEndosador(rs.getString("IND_RESP_ENDOSADOR"));
                    this.causasExtEndoso.add(causa);
                }
                this.numCausasConsultadas = this.causasExtEndoso.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return causasExtEndoso;
    }

    public int getNumCausasConsultadas() {
        return numCausasConsultadas;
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
