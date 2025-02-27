package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EditarKpi {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int idKpiEdicion;
    private String desKpiEdicion;
    private String undKpiEdicion;
    private String formatoKpiEdicion;
    private String valorMinEdicion;
    private String valorMaxEdicion;
    private int numKpisEditados;
    private String msjError;
    private boolean editar;
    
    public EditarKpi() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setIdKpiEdicion(int idKpiEdicion) {
        this.idKpiEdicion = idKpiEdicion;
    }

    public int getIdKpiEdicion() {
        return idKpiEdicion;
    }

    public void setDesKpiEdicion(String desKpiEdicion) {
        this.desKpiEdicion = desKpiEdicion;
    }

    public String getDesKpiEdicion() {
        return desKpiEdicion;
    }

    public void setUndKpiEdicion(String undKpiEdicion) {
        this.undKpiEdicion = undKpiEdicion;
    }

    public String getUndKpiEdicion() {
        return undKpiEdicion;
    }

    public void setFormatoKpiEdicion(String formatoKpiEdicion) {
        this.formatoKpiEdicion = formatoKpiEdicion;
    }

    public String getFormatoKpiEdicion() {
        return formatoKpiEdicion;
    }

    public int getNumKpisEditados() {
        return numKpisEditados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEditar(boolean editar) {
        this.editar = editar;
        
        this.numKpisEditados = 0;
        this.msjError = "";
        
        if(this.editar){
            try{
                rs = null;
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarKpi");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getDesKpiEdicion());
                    prepStmt.setString(2,getUndKpiEdicion());
                    prepStmt.setString(3,getFormatoKpiEdicion());
                    prepStmt.setString(4,getValorMinEdicion());
                    prepStmt.setString(5,getValorMaxEdicion());
                    prepStmt.setInt(6,getIdKpiEdicion());
                    
                    this.numKpisEditados = prepStmt.executeUpdate();
                }
            
            }catch(Exception e){
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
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

    public void setValorMinEdicion(String valorMinEdicion) {
        this.valorMinEdicion = valorMinEdicion;
    }

    public String getValorMinEdicion() {
        return valorMinEdicion;
    }

    public void setValorMaxEdicion(String valorMaxEdicion) {
        this.valorMaxEdicion = valorMaxEdicion;
    }

    public String getValorMaxEdicion() {
        return valorMaxEdicion;
    }
}
