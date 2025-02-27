package com.cerrejoncoal.sid.controladores.planesMDC;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.http.HttpServletRequest;

public class EditarPlanesPilasAR {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numEditados;
    private String msjError;
    private HttpServletRequest editarPlanes;
    private String usrEdicion;
    
    public EditarPlanesPilasAR() {
        super();
    }
    
    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumEditados() {
        return numEditados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEditarPlanes(HttpServletRequest editarPlanes) {
        this.editarPlanes = editarPlanes;
        this.numEditados = 0;
        this.msjError = "";
        
        try{
            consulta = conexion.getVariableEntorno("sql/editarPlanesPilasAR");
            String consultaLog = conexion.getVariableEntorno("sql/insertarPlanesPilasARLog");
            prepStmt = conexion.getPreparedStatement(consulta);
            prepStmt.setString(1, vton(editarPlanes.getParameter("tons_plan")));
            prepStmt.setString(2, getUsrEdicion());
            prepStmt.setString(3, vton(editarPlanes.getParameter("pila")));
            prepStmt.setString(4, vton(editarPlanes.getParameter("fec_plan")));
            prepStmt.setString(5, vton(editarPlanes.getParameter("embarque")));
            this.numEditados = prepStmt.executeUpdate();
            prepStmt.close();
            
            if(this.numEditados > 0){
                prepStmt = conexion.getPreparedStatement(consultaLog);
                prepStmt.setString(1, vton(editarPlanes.getParameter("pila")));
                prepStmt.setString(2, vton(editarPlanes.getParameter("embarque")));
                prepStmt.setString(3, vton(editarPlanes.getParameter("fec_plan")));
                prepStmt.setString(4, "MODIFICO EL PLAN DE " + vton(editarPlanes.getParameter("tons_plan_actual")) +" A "+ vton(editarPlanes.getParameter("tons_plan")));
                prepStmt.setString(5, getUsrEdicion());
                prepStmt.executeUpdate();
                prepStmt.close();
            }
        }catch(Exception e){
            msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public HttpServletRequest getEditarPlanes() {
        return editarPlanes;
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

    public void setUsrEdicion(String usrEdicion) {
        this.usrEdicion = usrEdicion;
    }

    public String getUsrEdicion() {
        return usrEdicion;
    }
}
