package com.cerrejoncoal.sid.controladores.indicadoresOee;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarIndicadoresOee {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String fechaBusqueda;
    private String flotaBusqueda;
    private SortedMap[] indicadoresOee;
    
    public ConsultarIndicadoresOee() {
        super();
    }
    
    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }
    
    public SortedMap[] getIndicadoresOee() {
        this.indicadoresOee = null;
        
        try{
            rs = null;
            if (!conexion.isCerrada()&&(this.getFechaBusqueda() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaIndicadoresOee");
                if(vton(getFlotaBusqueda())!=null){
                    consulta += " AND FLOTA = '" + vton(getFlotaBusqueda())+"'";
                }
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaBusqueda());
                
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                indicadoresOee = rsJstl.getRows();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return indicadoresOee;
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


    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
    }

    public void setFechaBusqueda(String fechaBusqueda) {
        this.fechaBusqueda = fechaBusqueda;
    }

    public String getFechaBusqueda() {
        return fechaBusqueda;
    }

    public void setFlotaBusqueda(String flotaBusqueda) {
        this.flotaBusqueda = flotaBusqueda;
    }

    public String getFlotaBusqueda() {
        return flotaBusqueda;
    }
    
    private String vton(String str){
        if(str!=null){
            if(str.equalsIgnoreCase("null")||str.trim().length()==0){
                str = null;
            }else{
                str = (str.trim().replace('\'',' '));
            }
        }
        return str; 
    }
}
