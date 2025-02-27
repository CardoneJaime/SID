package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EditarKpisPbv {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numKpisEditados;
    private String msjError;
    private boolean editarKpis;
    
    private String nuevoVagonesRecibidos;
    private String nuevoCarbonRecibido;
    private String nuevoRataCargueDia;
    private String nuevoRataCargueMes;
    private String nuevoRataCargueAnio;
    private String nuevoTonsCargadas;
    private String nuevoExpDia;
    private String nuevoExpMes;
    private String nuevoExpAnio;
    private String nuevoRataDesDia;
    private String nuevoRataDesMes;
    private String nuevoRataDesAnio;
    private String nuevoInventario;
    
    public EditarKpisPbv() {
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
        
        this.numKpisEditados = 0;
        this.msjError = "";
        
        if(this.editarKpis){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarKpisPbv");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,this.getNuevoVagonesRecibidos());
                    prepStmt.setString(2,this.getNuevoCarbonRecibido());
                    prepStmt.setString(3,this.getNuevoRataCargueDia());
                    prepStmt.setString(4,this.getNuevoRataCargueMes());
                    prepStmt.setString(5,this.getNuevoRataCargueAnio());
                    prepStmt.setString(6,this.getNuevoTonsCargadas());
                    prepStmt.setString(7,this.getNuevoExpDia());
                    prepStmt.setString(8,this.getNuevoExpMes());
                    prepStmt.setString(9,this.getNuevoExpAnio());
                    prepStmt.setString(10,this.getNuevoRataDesDia());
                    prepStmt.setString(11,this.getNuevoRataDesMes());
                    prepStmt.setString(12,this.getNuevoRataDesAnio());
                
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

    public void setNuevoVagonesRecibidos(String nuevoVagonesRecibidos) {
        this.nuevoVagonesRecibidos = nuevoVagonesRecibidos;
    }

    public String getNuevoVagonesRecibidos() {
        return nuevoVagonesRecibidos;
    }

    public void setNuevoCarbonRecibido(String nuevoCarbonRecibido) {
        this.nuevoCarbonRecibido = nuevoCarbonRecibido;
    }

    public String getNuevoCarbonRecibido() {
        return nuevoCarbonRecibido;
    }

    public void setNuevoRataCargueDia(String nuevoRataCargueDia) {
        this.nuevoRataCargueDia = nuevoRataCargueDia;
    }

    public String getNuevoRataCargueDia() {
        return nuevoRataCargueDia;
    }

    public void setNuevoRataCargueMes(String nuevoRataCargueMes) {
        this.nuevoRataCargueMes = nuevoRataCargueMes;
    }

    public String getNuevoRataCargueMes() {
        return nuevoRataCargueMes;
    }

    public void setNuevoRataCargueAnio(String nuevoRataCargueAnio) {
        this.nuevoRataCargueAnio = nuevoRataCargueAnio;
    }

    public String getNuevoRataCargueAnio() {
        return nuevoRataCargueAnio;
    }

    public void setNuevoTonsCargadas(String nuevoTonsCargadas) {
        this.nuevoTonsCargadas = nuevoTonsCargadas;
    }

    public String getNuevoTonsCargadas() {
        return nuevoTonsCargadas;
    }

    public void setNuevoExpDia(String nuevoExpDia) {
        this.nuevoExpDia = nuevoExpDia;
    }

    public String getNuevoExpDia() {
        return nuevoExpDia;
    }

    public void setNuevoExpMes(String nuevoExpMes) {
        this.nuevoExpMes = nuevoExpMes;
    }

    public String getNuevoExpMes() {
        return nuevoExpMes;
    }

    public void setNuevoExpAnio(String nuevoExpAnio) {
        this.nuevoExpAnio = nuevoExpAnio;
    }

    public String getNuevoExpAnio() {
        return nuevoExpAnio;
    }

    public void setNuevoRataDesDia(String nuevoRataDesDia) {
        this.nuevoRataDesDia = nuevoRataDesDia;
    }

    public String getNuevoRataDesDia() {
        return nuevoRataDesDia;
    }

    public void setNuevoRataDesMes(String nuevoRataDesMes) {
        this.nuevoRataDesMes = nuevoRataDesMes;
    }

    public String getNuevoRataDesMes() {
        return nuevoRataDesMes;
    }

    public void setNuevoRataDesAnio(String nuevoRataDesAnio) {
        this.nuevoRataDesAnio = nuevoRataDesAnio;
    }

    public String getNuevoRataDesAnio() {
        return nuevoRataDesAnio;
    }

    public void setNuevoInventario(String nuevoInventario) {
        this.nuevoInventario = nuevoInventario;
    }

    public String getNuevoInventario() {
        return nuevoInventario;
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
