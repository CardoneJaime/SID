package com.cerrejoncoal.sid.controladores.planesMDC;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarPlanesMDC {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String fechaBusqueda;
    private String tipoPlanBusqueda;
    
    private SortedMap[] logPlanes;
    private SortedMap[] planesAjustados;
    
    public ConsultarPlanesMDC() {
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

    public void setFechaBusqueda(String fechaBusqueda) {
        this.fechaBusqueda = fechaBusqueda;
    }

    public String getFechaBusqueda() {
        return fechaBusqueda;
    }

    public SortedMap[] getLogPlanes() {
        try{
            if (!conexion.isCerrada()&&(this.getFechaBusqueda() != null)&&(this.getTipoPlanBusqueda() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaPlanesDiariosAjustadosMDCLog");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaBusqueda());
                prepStmt.setString(2, getTipoPlanBusqueda());
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                logPlanes = rsJstl.getRows();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return logPlanes;
    }

    public SortedMap[] getPlanesAjustados() {
        try{
            if (!conexion.isCerrada()&&(this.getFechaBusqueda() != null)&&(this.getTipoPlanBusqueda() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaPlanesAjustadosMDC");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaBusqueda());
                prepStmt.setString(2, getTipoPlanBusqueda());
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                planesAjustados = rsJstl.getRows();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return planesAjustados;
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

    public void setTipoPlanBusqueda(String tipoPlanBusqueda) {
        this.tipoPlanBusqueda = tipoPlanBusqueda;
    }

    public String getTipoPlanBusqueda() {
        return tipoPlanBusqueda;
    }
}
