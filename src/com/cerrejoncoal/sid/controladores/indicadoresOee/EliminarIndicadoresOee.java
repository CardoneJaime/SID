package com.cerrejoncoal.sid.controladores.indicadoresOee;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Enumeration;

import javax.servlet.ServletRequest;

public class EliminarIndicadoresOee {
    private Conexion conexion;
    private String consulta;
    private PreparedStatement prepStmt;
    private ServletRequest eliminarIndicadoresOee;
    private String msjError;
    private int numEditados;
    private String usrEdicion;
    
    public EliminarIndicadoresOee() {
        super();
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setEliminarIndicadoresOee(ServletRequest eliminarIndicadoresOee) {
        this.eliminarIndicadoresOee = eliminarIndicadoresOee;
        this.msjError = null;
        this.numEditados = 0;
        try{
            if ((eliminarIndicadoresOee != null)&&(!conexion.isCerrada())){
                consulta = conexion.getVariableEntorno("sql/eliminarIndicadoresOee");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,vton(eliminarIndicadoresOee.getParameter("fechaOee")));
                prepStmt.setString(2,vton(eliminarIndicadoresOee.getParameter("flota")));
                numEditados = prepStmt.executeUpdate();
            }
        }catch(Exception e){
            msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public ServletRequest getEliminarIndicadoresOee() {
        return eliminarIndicadoresOee;
    }

    public String getMsjError() {
        return msjError;
    }

    public int getNumEditados() {
        return numEditados;
    }

    public void setUsrEdicion(String usrEdicion) {
        this.usrEdicion = usrEdicion;
    }

    public String getUsrEdicion() {
        return usrEdicion;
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
    
    public void cerrarCursor() {
        try {
            if (prepStmt != null) {
                prepStmt.close();
                prepStmt = null;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
