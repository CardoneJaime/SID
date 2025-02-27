package com.cerrejoncoal.sid.controladores.planesMDC;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.http.HttpServletRequest;

public class EliminarPlanesMDC {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numEliminados;
    private String msjError;
    private HttpServletRequest eliminarPlanesDiarios;
    private String usrElimina;
    
    public EliminarPlanesMDC() {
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

    public void setEliminarPlanesDiarios(HttpServletRequest eliminarPlanesDiarios) {
        this.eliminarPlanesDiarios = eliminarPlanesDiarios;
        this.numEliminados = 0;
        this.msjError = "";
        
        try{
            consulta = conexion.getVariableEntorno("sql/eliminarPlanesDiariosAjustadosMDC");
            String consultaLog = conexion.getVariableEntorno("sql/insertarPlanesDiariosAjustadosMDCLog");
            prepStmt = conexion.getPreparedStatement(consulta);
            prepStmt.setString(1,vton(eliminarPlanesDiarios.getParameter("fechaPlan")));
            prepStmt.setString(2,vton(eliminarPlanesDiarios.getParameter("tipoPlan")));
            prepStmt.setString(3,vton(eliminarPlanesDiarios.getParameter("id_kpi")));
            prepStmt.setString(4,vton(eliminarPlanesDiarios.getParameter("id_kpi")));
            this.numEliminados = prepStmt.executeUpdate();
            
            if(this.numEliminados > 0){
                //Insertar log de eliminacion
                try{
                    cerrarCursor();
                    prepStmt = conexion.getPreparedStatement(consultaLog);
                    prepStmt.setString(1, getUsrElimina());
                    if(vton(eliminarPlanesDiarios.getParameter("id_kpi")) != null){
                        prepStmt.setString(2, "Elimino el plan " + eliminarPlanesDiarios.getParameter("id_kpi"));
                    }else{
                        prepStmt.setString(2, "Elimino todos los planes");
                    }
                    prepStmt.setString(3, "ELIMINACION");
                    prepStmt.setString(4, vton(eliminarPlanesDiarios.getParameter("fechaPlan")));
                    prepStmt.setString(5, vton(eliminarPlanesDiarios.getParameter("tipoPlan")));
                    prepStmt.setString(6, eliminarPlanesDiarios.getParameter("id_kpi"));
                    prepStmt.executeUpdate();
                }catch(Exception ex){
                    ex.printStackTrace();
                }finally{
                    cerrarCursor();
                }
            }
        }catch(Exception e){
            msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public HttpServletRequest getEliminarPlanesDiarios() {
        return eliminarPlanesDiarios;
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
