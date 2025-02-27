package com.cerrejoncoal.sid.controladores.buquesSuministro;

import com.cerrejoncoal.sid.beans.buquesSuministro.SlateProgramadoBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class InsertarProgramacionBuque {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private SlateProgramadoBean nuevoBuqueProgramado;
    private SlateProgramadoBean nuevoBuqueOtros;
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
                    if(("OTROS").equalsIgnoreCase(this.nuevoBuqueProgramado.getIndBuque())){
                        this.nuevoBuqueProgramado.setSlate(getSiguienteSlateOtros(this.nuevoBuqueProgramado.getFecLlegada()));
                    }
                    
                    consulta = conexion.getVariableEntorno("sql/insertarProgramacionBuqueSuministro");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,this.nuevoBuqueProgramado.getSlate());    
                    prepStmt.setString(2,this.nuevoBuqueProgramado.getNomBuque());
                    prepStmt.setString(3,this.nuevoBuqueProgramado.getTipo());
                    prepStmt.setString(4,this.nuevoBuqueProgramado.getEstado());
                    
                    prepStmt.setString(5,this.nuevoBuqueProgramado.getFecLlegada());
                    prepStmt.setString(6,this.nuevoBuqueProgramado.getFecIniDescargue());
                    prepStmt.setString(7,this.nuevoBuqueProgramado.getFecFinDescargue());
                    prepStmt.setString(8,this.nuevoBuqueProgramado.getFecSalidaBuque());
                    prepStmt.setString(9,this.nuevoBuqueProgramado.getUsrRegistro());
                    prepStmt.setString(10,this.nuevoBuqueProgramado.getIndBuque());
                    
                    this.numBuquesInsertados = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public SlateProgramadoBean getNuevoBuqueProgramado() {
        return nuevoBuqueProgramado;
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

    public void setNuevoBuqueOtros(SlateProgramadoBean nuevoBuqueOtros) {
        this.nuevoBuqueOtros = nuevoBuqueOtros;
        
        this.numBuquesInsertados = 0;
        this.msjError = "";
        
        if(this.nuevoBuqueProgramado != null){
            
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarProgramacionBuqueOtros");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,this.nuevoBuqueProgramado.getSlate());
                    prepStmt.setString(2,this.nuevoBuqueProgramado.getNomBuque());
                    prepStmt.setString(3,this.nuevoBuqueProgramado.getTipo());
                    prepStmt.setString(4,this.nuevoBuqueProgramado.getEstado());
                    prepStmt.setString(5,this.nuevoBuqueProgramado.getFecLlegada());
                    prepStmt.setString(6,this.nuevoBuqueProgramado.getFecSalidaBuque());
                    prepStmt.setString(7,this.nuevoBuqueProgramado.getUsrRegistro());
                    
                    this.numBuquesInsertados = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public SlateProgramadoBean getNuevoBuqueOtros() {
        return nuevoBuqueOtros;
    }
    
    private String getSiguienteSlateOtros(String fecha){
        String auxSlate = null;
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                String auxConsulta = conexion.getVariableEntorno("sql/consultaSiguienteSlateOtrosBuques");
                prepStmt = conexion.getPreparedStatement(auxConsulta);
                prepStmt.setString(1,fecha);
                
                rs = prepStmt.executeQuery();
                
                while(rs.next()){
                    auxSlate = rs.getString(1);
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return auxSlate;
    }
}
