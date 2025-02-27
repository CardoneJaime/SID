package com.cerrejoncoal.sid.controladores.programacionBuques;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.beans.programacionBuques.SlateProgramadoBean;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarProgramacionBuque {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private SlateProgramadoBean nuevoBuqueProgramado;
    private String msjError;
    private int numBuquesInsertados;
    
    public InsertarProgramacionBuque() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setNuevoBuqueProgramado(SlateProgramadoBean nuevoBuqueProgramado) {
        this.nuevoBuqueProgramado = nuevoBuqueProgramado;
        
        this.numBuquesInsertados = 0;
        this.msjError = "";
        
        if(this.nuevoBuqueProgramado != null){
            
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarProgramacionBuque");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,this.nuevoBuqueProgramado.getCodSlate());
                    prepStmt.setString(2,this.nuevoBuqueProgramado.getNumSlate());
                    prepStmt.setString(3,this.nuevoBuqueProgramado.getNombreBuque());
                    prepStmt.setString(4,this.nuevoBuqueProgramado.getFechaLlegada());
                    prepStmt.setLong(5,this.nuevoBuqueProgramado.getTonsSolicitadas());
                    prepStmt.setInt(6,this.nuevoBuqueProgramado.getRataCargue());
                    prepStmt.setString(7,this.nuevoBuqueProgramado.getFechaIniCarguePlan());
                    prepStmt.setString(8,this.nuevoBuqueProgramado.getFechaIngreso());
                    prepStmt.setString(9,this.nuevoBuqueProgramado.getEstado());
                    prepStmt.setInt(10,this.nuevoBuqueProgramado.getOrdenCargue());
                    prepStmt.setString(11,this.nuevoBuqueProgramado.getTipoCarbon());
                    prepStmt.setInt(12,this.nuevoBuqueProgramado.getAnoSlate());
                    
                    this.numBuquesInsertados = prepStmt.executeUpdate();
                    
                    if(this.numBuquesInsertados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogProgramacionBuque");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        String auxDes = "Slate: " + this.nuevoBuqueProgramado.getCodSlate() + ", "; 
                        auxDes += "Buque: " + this.nuevoBuqueProgramado.getNombreBuque() + ", "; 
                        auxDes += "Fec. Llegada: " + this.nuevoBuqueProgramado.getFechaLlegada() + ", "; 
                        auxDes += "Tons. Solicitadas: " + this.nuevoBuqueProgramado.getTonsSolicitadas() + ", "; 
                        auxDes += "Rata Cargue: " + this.nuevoBuqueProgramado.getRataCargue() + ", "; 
                        auxDes += "Fec. Inicio Cargue: " + this.nuevoBuqueProgramado.getFechaIniCarguePlan() + ", "; 
                        auxDes += "Fec. Ingreso: " + this.nuevoBuqueProgramado.getFechaIngreso() + ", "; 
                        auxDes += "Estado: " + this.nuevoBuqueProgramado.getEstado() + ", "; 
                        auxDes += "Orden Cargue: " + this.nuevoBuqueProgramado.getOrdenCargue() + ", "; 
                        auxDes += "Tipo Carbon: " + this.nuevoBuqueProgramado.getTipoCarbon() + ", "; 
                        auxDes += "Año Slate: " + this.nuevoBuqueProgramado.getAnoSlate(); 
                        
                        prepStmt.setString(1,this.nuevoBuqueProgramado.getUsrDigitador());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"INSERCION");
                        prepStmt.setString(4,this.nuevoBuqueProgramado.getCodSlate());
                        prepStmt.setString(5,"PROGRAMACION BUQUES");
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

    public String getMsjError() {
        return msjError;
    }

    public int getNumBuquesInsertados() {
        return numBuquesInsertados;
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
