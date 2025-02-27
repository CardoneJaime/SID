package com.cerrejoncoal.sid.controladores;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.http.HttpServletRequest;

public class InsertarEnvioMailIndicadores {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private HttpServletRequest nuevoEnvioMail;
    private int numInsertados;
    private String msjError;
    private String usrRegistro;
    
    public InsertarEnvioMailIndicadores() {
        super();
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setNuevoEnvioMail(HttpServletRequest nuevoEnvioMail) {
        this.nuevoEnvioMail = nuevoEnvioMail;
        this.numInsertados = 0;
        this.msjError = "";
        
        try{
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/insertarEnvioMail");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,nuevoEnvioMail.getParameter("remitente"));
                prepStmt.setString(2,nuevoEnvioMail.getParameter("asunto"));
                prepStmt.setString(3,nuevoEnvioMail.getParameter("destinatarios"));
                prepStmt.setString(4,nuevoEnvioMail.getParameter("ubicacion_adj"));
                prepStmt.setString(5,nuevoEnvioMail.getParameter("ubicacion_html"));
                prepStmt.setString(6,nuevoEnvioMail.getParameter("importancia"));
                prepStmt.setString(7,nuevoEnvioMail.getParameter("mimetype_adj"));
                prepStmt.setString(8,nuevoEnvioMail.getParameter("nom_adjunto"));
                prepStmt.setString(9,getUsrRegistro());
                this.numInsertados = prepStmt.executeUpdate();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public HttpServletRequest getNuevoEnvioMail() {
        return nuevoEnvioMail;
    }

    public int getNumInsertados() {
        return numInsertados;
    }

    public String getMsjError() {
        return msjError;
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

    public void setUsrRegistro(String usrRegistro) {
        this.usrRegistro = usrRegistro;
    }

    public String getUsrRegistro() {
        return usrRegistro;
    }
}
