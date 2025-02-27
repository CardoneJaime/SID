package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EditarKpisTrenes {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numKpisEditados;
    private String msjError;
    private boolean editarKpis;
    private int nuevoNumTrenes;
    private int nuevoVagones;
    private int nuevoCarbonTrans;
    
    public EditarKpisTrenes() {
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

    public void setNuevoNumTrenes(int nuevoNumTrenes) {
        this.nuevoNumTrenes = nuevoNumTrenes;
    }

    public int getNuevoNumTrenes() {
        return nuevoNumTrenes;
    }

    public void setNuevoVagones(int nuevoVagones) {
        this.nuevoVagones = nuevoVagones;
    }

    public int getNuevoVagones() {
        return nuevoVagones;
    }

    public void setNuevoCarbonTrans(int nuevoCarbonTrans) {
        this.nuevoCarbonTrans = nuevoCarbonTrans;
    }

    public int getNuevoCarbonTrans() {
        return nuevoCarbonTrans;
    }

    public void setEditarKpis(boolean editarKpis) {
        this.editarKpis = editarKpis;
        this.numKpisEditados = 0 ;
        
        if(this.editarKpis){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarKpisTrenes");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setInt(1,this.getNuevoNumTrenes());
                    prepStmt.setInt(2,this.getNuevoNumTrenes());
                    prepStmt.setInt(3,this.getNuevoNumTrenes());
                    
                    prepStmt.setInt(4,this.getNuevoVagones());
                    prepStmt.setInt(5,this.getNuevoVagones());
                    prepStmt.setInt(6,this.getNuevoVagones());
                    
                    prepStmt.setInt(7,this.getNuevoCarbonTrans());
                    prepStmt.setInt(8,this.getNuevoCarbonTrans());
                    prepStmt.setInt(9,this.getNuevoCarbonTrans());
                    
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
