package com.cerrejoncoal.sid.controladores;

import com.cerrejoncoal.sid.db.Conexion;

import java
.sql.PreparedStatement;

import javax.servlet.http.HttpServletRequest;

public class EliminarEnvioMailIndicadores {
    
    private Conexion conexion;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numEliminados;
    private String msjError;
    private String usrElimina;
    private HttpServletRequest eliminarParametrosMail;
    
    public EliminarEnvioMailIndicadores() {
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

    public void setUsrElimina(String usrElimina) {
        this.usrElimina = usrElimina;
    }

    public String getUsrElimina() {
        return usrElimina;
    }

    public void setEliminarParametrosMail(HttpServletRequest eliminarParametrosMail) {
        this.eliminarParametrosMail = eliminarParametrosMail;
        this.numEliminados = 0;
        this.msjError = "";
        
        try{
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/eliminarEnvioMail");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,eliminarParametrosMail.getParameter("id"));
                this.numEliminados = prepStmt.executeUpdate();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public HttpServletRequest getEliminarParametrosMail() {
        return eliminarParametrosMail;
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
