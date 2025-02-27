package com.cerrejoncoal.sid.controladores.planesMDC;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.http.HttpServletRequest;

public class InsertarPlanesMDC {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numInsertados;
    private String msjError;
    private HttpServletRequest nuevoPlanesDiarios;
    private String usrDigitador;
    private String desLog;
    
    public InsertarPlanesMDC() {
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

    public void setNuevoPlanesDiarios(HttpServletRequest nuevoPlanesDiarios) {
        this.nuevoPlanesDiarios = nuevoPlanesDiarios;
    }

    public HttpServletRequest getNuevoPlanesDiarios() {
        return nuevoPlanesDiarios;
    }

    public void setUsrDigitador(String usrDigitador) {
        this.usrDigitador = usrDigitador;
    }

    public String getUsrDigitador() {
        return usrDigitador;
    }

    public void setDesLog(String desLog) {
        this.desLog = desLog;
    }

    public String getDesLog() {
        return desLog;
    }
}
