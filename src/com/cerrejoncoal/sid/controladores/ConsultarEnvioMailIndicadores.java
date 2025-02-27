package com.cerrejoncoal.sid.controladores;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarEnvioMailIndicadores {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private SortedMap[] datosEnvioMail;
    private String idBusqueda;
    private int numConsultados;
    
    public ConsultarEnvioMailIndicadores() {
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
  
    public SortedMap[] getDatosEnvioMail() {
        datosEnvioMail = null;
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaEnvioMail");
                if(getIdBusqueda()!= null){
                    consulta += " AND ID = " + getIdBusqueda();
                }
                prepStmt = conexion.getPreparedStatement(consulta);
                
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                datosEnvioMail = rsJstl.getRows();
                if(datosEnvioMail != null){
                    numConsultados = datosEnvioMail.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return datosEnvioMail;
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

    public void setIdBusqueda(String idBusqueda) {
        this.idBusqueda = idBusqueda;
    }

    public String getIdBusqueda() {
        return idBusqueda;
    }

    public int getNumConsultados() {
        return numConsultados;
    }
}
