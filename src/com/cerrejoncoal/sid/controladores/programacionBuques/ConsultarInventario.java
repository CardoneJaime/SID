package com.cerrejoncoal.sid.controladores.programacionBuques;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.programacionBuques.CalidadBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarInventario {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private String fechaBusqueda;
    private Vector calidades;
    private Vector rangosBtu;
    
    public ConsultarInventario() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setFechaBusqueda(String fechaBusqueda) {
        this.fechaBusqueda = fechaBusqueda;
    }

    public String getFechaBusqueda() {
        return fechaBusqueda;
    }

    public Vector getCalidades() {
        this.calidades = new Vector();
        
        try{
            rs = null;
            if(!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaInventarioCalidad");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                CalidadBean calidad = null;
                
                while(rs.next()){
                    calidad = new CalidadBean();
                    calidad.setCalidad(rs.getString("CALIDAD"));
                    calidad.setRangoBtu(rs.getString("RANGO_BTU"));
                    calidad.setToneladas(rs.getLong("TONELADAS"));
                    this.calidades.add(calidad);
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    
        return calidades;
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

    public Vector getRangosBtu() {
        this.rangosBtu = new Vector();
        
        try{
            rs = null;
            if(!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaRangosBtu");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                CalidadBean calidad = null;
                
                while(rs.next()){
                    calidad = new CalidadBean();
                    calidad.setRangoBtu(rs.getString("RANGO_BTU"));
                    calidad.setTipo(rs.getString("TIPO"));
                    calidad.setToneladas(rs.getLong("TONELADAS"));
                    this.rangosBtu.add(calidad);
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return rangosBtu;
    }
}
