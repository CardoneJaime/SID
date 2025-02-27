package com.cerrejoncoal.sid.controladores;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class EditarKpisPlantas {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numKpisEditados;
    private String msjError;
    private boolean editarKpis;
    private String nuevoValor1;
    private String nuevoValor2;
    private String nuevoHrsEfectivas;
    private String nuevoHrsLp;
    private String nuevoHrsDt;
    private String equipo;
    private String turno;
    private String tipo;
    
    public EditarKpisPlantas() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumKpisEditados() {
        return numKpisEditados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEditarKpis(boolean editarKpis) {
        this.editarKpis = editarKpis;
        
        if(this.editarKpis){
            try{
                if (!conexion.isCerrada()) {
                    
                    consulta = conexion.getVariableEntorno("sql/editarKpisPlantas");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getNuevoValor1());
                    prepStmt.setString(2,(getNuevoValor2()!=null)?getNuevoValor2():getNuevoValor1());
                    prepStmt.setString(3,getNuevoHrsEfectivas());
                    prepStmt.setString(4,getNuevoHrsLp());
                    prepStmt.setString(5,getNuevoHrsDt());
                    
                    prepStmt.setString(6,getEquipo());
                    prepStmt.setString(7,getTurno());
                    
                    this.numKpisEditados = prepStmt.executeUpdate(); 
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public boolean isEditarKpis() {
        return editarKpis;
    }

    public void setNuevoValor1(String nuevoValor1) {
        this.nuevoValor1 = nuevoValor1;
    }

    public String getNuevoValor1() {
        return nuevoValor1;
    }

    public void setNuevoValor2(String nuevoValor2) {
        this.nuevoValor2 = nuevoValor2;
    }

    public String getNuevoValor2() {
        return nuevoValor2;
    }

    public void setNuevoHrsEfectivas(String nuevoHrsEfectivas) {
        this.nuevoHrsEfectivas = nuevoHrsEfectivas;
    }

    public String getNuevoHrsEfectivas() {
        return nuevoHrsEfectivas;
    }

    public void setNuevoHrsLp(String nuevoHrsLp) {
        this.nuevoHrsLp = nuevoHrsLp;
    }

    public String getNuevoHrsLp() {
        return nuevoHrsLp;
    }

    public void setNuevoHrsDt(String nuevoHrsDt) {
        this.nuevoHrsDt = nuevoHrsDt;
    }

    public String getNuevoHrsDt() {
        return nuevoHrsDt;
    }

    public void setEquipo(String equipo) {
        this.equipo = equipo;
    }

    public String getEquipo() {
        return equipo;
    }

    public void setTurno(String turno) {
        this.turno = turno;
    }

    public String getTurno() {
        return turno;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public String getTipo() {
        return tipo;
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
}
