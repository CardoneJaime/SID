package com.cerrejoncoal.sid.controladores;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.http.HttpServletRequest;

public class EditarEnvioMailIndicadores {
    private Conexion conexion;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numEditados;
    private String msjError;
    private String usrEdicion;
    private HttpServletRequest editarParametrosMail;
    
    public EditarEnvioMailIndicadores() {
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

    public void setUsrEdicion(String usrEdicion) {
        this.usrEdicion = usrEdicion;
    }

    public String getUsrEdicion() {
        return usrEdicion;
    }

    public void setEditarParametrosMail(HttpServletRequest editarParametrosMail) {
        this.editarParametrosMail = editarParametrosMail;
        this.numEditados = 0;
        this.msjError = "";
        
        try{
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/editarEnvioMail");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,editarParametrosMail.getParameter("remitente"));
                prepStmt.setString(2,editarParametrosMail.getParameter("asunto"));
                prepStmt.setString(3,editarParametrosMail.getParameter("destinatarios"));
                prepStmt.setString(4,editarParametrosMail.getParameter("importancia"));
                prepStmt.setString(5,editarParametrosMail.getParameter("mimetype_adj"));
                prepStmt.setString(6,editarParametrosMail.getParameter("nom_adjunto"));
                prepStmt.setString(7,editarParametrosMail.getParameter("ubicacion_adj"));
                prepStmt.setString(8,editarParametrosMail.getParameter("ubicacion_html"));
                prepStmt.setString(9,editarParametrosMail.getParameter("id"));
                this.numEditados = prepStmt.executeUpdate();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public HttpServletRequest getEditarParametrosMail() {
        return editarParametrosMail;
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
