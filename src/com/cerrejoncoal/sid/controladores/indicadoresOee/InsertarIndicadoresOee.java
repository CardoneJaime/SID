package com.cerrejoncoal.sid.controladores.indicadoresOee;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Enumeration;

import javax.servlet.ServletRequest;

public class InsertarIndicadoresOee {
    private Conexion conexion;
    private String consulta;
    private PreparedStatement prepStmt;
    private ServletRequest insertarIndicadoresOee;
    private String msjError;
    private int numEditados;
    private String usrEdicion;
    
    public InsertarIndicadoresOee() {
        super();
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setInsertarIndicadoresOee(ServletRequest insertarIndicadoresOee) {
        this.insertarIndicadoresOee = insertarIndicadoresOee;
        this.msjError = null;
        this.numEditados = 0;
        try{
            if ((insertarIndicadoresOee != null)&&(!conexion.isCerrada())){
                
                consulta = conexion.getVariableEntorno("sql/insertarIndicadoresOee");
                
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,vton(insertarIndicadoresOee.getParameter("fechaOee")));
                prepStmt.setString(2,vton(insertarIndicadoresOee.getParameter("flota")));
                prepStmt.setString(3,vton(insertarIndicadoresOee.getParameter("depto")));
                prepStmt.setString(4,vton(insertarIndicadoresOee.getParameter("realDia")));
                prepStmt.setString(5,vton(insertarIndicadoresOee.getParameter("realPeriodo")));
                prepStmt.setString(6,vton(insertarIndicadoresOee.getParameter("realYtd")));
                prepStmt.setString(7,vton(insertarIndicadoresOee.getParameter("oeeDia")));
                prepStmt.setString(8,vton(insertarIndicadoresOee.getParameter("oeePeriodo")));
                prepStmt.setString(9,vton(insertarIndicadoresOee.getParameter("oeeYtd")));
                prepStmt.setString(10,getUsrEdicion());
                numEditados = prepStmt.executeUpdate();
            }
        }catch(Exception e){
            msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public ServletRequest getInsertarIndicadoresOee() {
        return insertarIndicadoresOee;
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
