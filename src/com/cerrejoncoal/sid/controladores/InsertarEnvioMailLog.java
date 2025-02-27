package com.cerrejoncoal.sid.controladores;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class InsertarEnvioMailLog {
    private Conexion conexion;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numInsertados;
    private String msjError;
    private boolean insertar;
    
    private String destinatarios;
    private String desLog;
    private String usrLog;
    private String idEnvio;
    
    public InsertarEnvioMailLog() {
        super();
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumInsertados() {
        return numInsertados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setInsertar(boolean insertar) {
        this.insertar = insertar;
        if(this.insertar){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarEnvioMailLog");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getUsrLog());
                    prepStmt.setString(2,getDesLog());
                    prepStmt.setString(3,getDestinatarios());    
                    prepStmt.setString(4,getIdEnvio());    
                    this.numInsertados = prepStmt.executeUpdate(); 
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public boolean isInsertar() {
        return insertar;
    }

    public void setDestinatarios(String destinatarios) {
        this.destinatarios = destinatarios;
    }

    public String getDestinatarios() {
        return destinatarios;
    }

    public void setDesLog(String desLog) {
        this.desLog = desLog;
    }

    public String getDesLog() {
        return desLog;
    }

    public void setUsrLog(String usrLog) {
        this.usrLog = usrLog;
    }

    public String getUsrLog() {
        return usrLog;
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

    public void setIdEnvio(String idEnvio) {
        this.idEnvio = idEnvio;
    }

    public String getIdEnvio() {
        return idEnvio;
    }
}
