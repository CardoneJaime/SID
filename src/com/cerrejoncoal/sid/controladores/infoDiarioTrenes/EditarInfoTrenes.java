package com.cerrejoncoal.sid.controladores.infoDiarioTrenes;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EditarInfoTrenes {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numEditados;
    private String msjError;
    private boolean editarTrenesTrabajo;
    private boolean editarTrenesAgua;
    
    private String fechaEdicion;
    private int codCargaEdicion;
    private int numTrenes;
    private String nuevoValor;
    private String usrEdicion;
    
    public EditarInfoTrenes() {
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

    public void setEditarTrenesTrabajo(boolean editarTrenesTrabajo) {
        this.editarTrenesTrabajo = editarTrenesTrabajo;
        
        this.numEditados = 0;
        this.msjError = "";
        
        if(this.editarTrenesTrabajo){
            try{
                if (!conexion.isCerrada()) {
                    if(getCodCargaEdicion()==0){
                        consulta = conexion.getVariableEntorno("sql/editarTrenesTrabajoDespachados");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        prepStmt.setInt(1,Integer.parseInt(getNuevoValor()));
                        prepStmt.setString(2,getFechaEdicion());
                    }else{
                        consulta = conexion.getVariableEntorno("sql/editarTrenesTrabajo");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        prepStmt.setFloat(1,Float.parseFloat(getNuevoValor()));
                        prepStmt.setInt(2,getCodCargaEdicion());
                        prepStmt.setString(3,getFechaEdicion());
                    }
                    this.numEditados = prepStmt.executeUpdate();
                    
                    if((this.numEditados > 0)){
                        cerrarCursor();
                        String auxDes = "";                        
                        auxDes += "Fecha: " + getFechaEdicion() + ",";
                        if(getCodCargaEdicion()==0){
                            auxDes += "Trenes: " + getNuevoValor();
                        }else{
                            if(getCodCargaEdicion()==10){
                                auxDes += "Diesel: " + getNuevoValor();
                            }else{
                                auxDes += "Cod. Carga: " + getCodCargaEdicion() + ",";
                                auxDes += "Valor: " + getNuevoValor();
                            }
                        }
                        consulta = conexion.getVariableEntorno("sql/insertarLogReporteTrenes");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrEdicion());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"EDICION");
                        prepStmt.setString(4,getFechaEdicion());
                        prepStmt.setInt(5,getCodCargaEdicion());
                        prepStmt.executeUpdate();
                    }
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public void setFechaEdicion(String fechaEdicion) {
        this.fechaEdicion = fechaEdicion;
    }

    public String getFechaEdicion() {
        return fechaEdicion;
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

    public void setCodCargaEdicion(int codCargaEdicion) {
        this.codCargaEdicion = codCargaEdicion;
    }

    public int getCodCargaEdicion() {
        return codCargaEdicion;
    }

    public void setNuevoValor(String nuevoValor) {
        this.nuevoValor = nuevoValor;
    }

    public String getNuevoValor() {
        return nuevoValor;
    }

    public void setUsrEdicion(String usrEdicion) {
        this.usrEdicion = usrEdicion;
    }

    public String getUsrEdicion() {
        return usrEdicion;
    }
    
    public void setEditarTrenesAgua(boolean editarTrenesAgua) {
        this.editarTrenesAgua = editarTrenesAgua;
        
        this.numEditados = 0;
        this.msjError = "";
        
        if(this.editarTrenesAgua){
            try{
                if (!conexion.isCerrada()) {
                    
                    consulta = conexion.getVariableEntorno("sql/editarTrenesAgua");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setInt(1,getNumTrenes());
                    prepStmt.setFloat(2,Float.parseFloat(getNuevoValor()));
                    prepStmt.setString(3,getFechaEdicion());                    
                    this.numEditados = prepStmt.executeUpdate();
                    
                    if((this.numEditados > 0)){
                        cerrarCursor();
                        String auxDes = "";                        
                        auxDes += "Fecha: " + getFechaEdicion() + ",";
                        
                        auxDes += "Trenes: " + getNumTrenes()+ ",";                    
                        auxDes += "Cod. Carga: " + getCodCargaEdicion() + ",";
                        auxDes += "Valor: " + getNuevoValor();
                        
                        consulta = conexion.getVariableEntorno("sql/insertarLogReporteTrenes");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrEdicion());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"EDICION");
                        prepStmt.setString(4,getFechaEdicion());
                        prepStmt.setInt(5,getCodCargaEdicion());
                        prepStmt.executeUpdate();
                    }
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public void setNumTrenes(int numTrenes) {
        this.numTrenes = numTrenes;
    }

    public int getNumTrenes() {
        return numTrenes;
    }
}
