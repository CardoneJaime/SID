package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.beans.InfoAdminBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarInfoAdmin {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private String codInfoBusqueda;
    private PreparedStatement prepStmt;
    private InfoAdminBean infoAdmin;
    
    public ConsultarInfoAdmin() {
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

    public void setCodInfoBusqueda(String codInfoBusqueda) {
        this.codInfoBusqueda = codInfoBusqueda;
    }

    public String getCodInfoBusqueda() {
        return codInfoBusqueda;
    }

    public InfoAdminBean getInfoAdmin() {
        this.infoAdmin = new InfoAdminBean();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaInfoAdmin");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                prepStmt.setString(1,getCodInfoBusqueda());
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    infoAdmin.setCodInfo(rs.getString("COD_INFO"));
                    infoAdmin.setDesInfo1(rs.getString("DES_INFO1"));
                    infoAdmin.setDesInfo2(rs.getString("DES_INFO2"));
                    infoAdmin.setDesInfo3(rs.getString("DES_INFO3"));
                    infoAdmin.setIndActivo(rs.getString("IND_ACTIVO"));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return infoAdmin;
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
