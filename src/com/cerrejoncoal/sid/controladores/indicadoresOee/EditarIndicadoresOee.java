package com.cerrejoncoal.sid.controladores.indicadoresOee;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Enumeration;

import javax.servlet.ServletRequest;

public class EditarIndicadoresOee {
    private Conexion conexion;
    private String consulta;
    private PreparedStatement prepStmt;
    private ServletRequest editarIndicadoresOee;
    private String msjError;
    private int numEditados;
    private String usrEdicion;
    
    public EditarIndicadoresOee() {
        super();
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setEditarIndicadoresOee(ServletRequest editarIndicadoresOee) {
        this.editarIndicadoresOee = editarIndicadoresOee;
        this.msjError = null;
        this.numEditados = 0;
        try{
            if ((editarIndicadoresOee != null)&&(!conexion.isCerrada())){
                
                consulta = conexion.getVariableEntorno("sql/editarIndicadoresOee");
                
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,vton(editarIndicadoresOee.getParameter("realDia")));
                prepStmt.setString(2,vton(editarIndicadoresOee.getParameter("realPeriodo")));
                prepStmt.setString(3,vton(editarIndicadoresOee.getParameter("realYtd")));
                prepStmt.setString(4,vton(editarIndicadoresOee.getParameter("oeeDia")));
                prepStmt.setString(5,vton(editarIndicadoresOee.getParameter("oeePeriodo")));
                prepStmt.setString(6,vton(editarIndicadoresOee.getParameter("oeeYtd")));
                prepStmt.setString(7,getUsrEdicion());
                prepStmt.setString(8,vton(editarIndicadoresOee.getParameter("fechaOee")));
                prepStmt.setString(9,vton(editarIndicadoresOee.getParameter("flota")));
                numEditados = prepStmt.executeUpdate();
            }
        }catch(Exception e){
            msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public ServletRequest getEditarIndicadoresOee() {
        return editarIndicadoresOee;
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
