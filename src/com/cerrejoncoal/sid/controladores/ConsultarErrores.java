package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.ErrorBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarErrores {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private Vector errores;
    private ErrorBean error;
    private int diasBusqueda;
    
    public ConsultarErrores() {
        this.diasBusqueda = 0;
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
    }

    public Vector getErrores() {
        return errores;
    }

    public ErrorBean getError() {
        return error;
    }

    public void setDiasBusqueda(int diasBusqueda) {
        this.diasBusqueda = diasBusqueda;
    }

    public int getDiasBusqueda() {
        return diasBusqueda;
    }
}
