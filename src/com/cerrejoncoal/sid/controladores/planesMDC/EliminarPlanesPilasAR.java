package com.cerrejoncoal.sid.controladores.planesMDC;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.http.HttpServletRequest;

public class EliminarPlanesPilasAR {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numEliminados;
    private String msjError;
    private HttpServletRequest eliminarPlanes;
    private String usrElimina;
    
    public EliminarPlanesPilasAR() {
        super();
    }
    
    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumEliminados() {
        return numEliminados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEliminarPlanes(HttpServletRequest eliminarPlanes) {
        this.eliminarPlanes = eliminarPlanes;
        this.numEliminados = 0;
        this.msjError = "";
        
        try{
            consulta = conexion.getVariableEntorno("sql/eliminarPlanesPilasAR");
            String consultaLog = conexion.getVariableEntorno("sql/insertarPlanesPilasARLog");
            prepStmt = conexion.getPreparedStatement(consulta);
            prepStmt.setString(1, vton(eliminarPlanes.getParameter("pila")));
            prepStmt.setString(2, vton(eliminarPlanes.getParameter("fec_plan")));
            prepStmt.setString(3, vton(eliminarPlanes.getParameter("embarque")));
            this.numEliminados = prepStmt.executeUpdate();
            prepStmt.close();
            
            if(this.numEliminados > 0){
                prepStmt = conexion.getPreparedStatement(consultaLog);
                prepStmt.setString(1, vton(eliminarPlanes.getParameter("pila")));
                prepStmt.setString(2, vton(eliminarPlanes.getParameter("embarque")));
                prepStmt.setString(3, vton(eliminarPlanes.getParameter("fec_plan")));
                prepStmt.setString(4, "ELIMINO EL PLAN " + vton(eliminarPlanes.getParameter("tons_plan")));
                prepStmt.setString(5, getUsrElimina());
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

    public HttpServletRequest getEliminarPlanes() {
        return eliminarPlanes;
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

    public void setUsrElimina(String usrElimina) {
        this.usrElimina = usrElimina;
    }

    public String getUsrElimina() {
        return usrElimina;
    }
}
