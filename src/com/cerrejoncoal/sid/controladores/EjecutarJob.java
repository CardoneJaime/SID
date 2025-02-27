package com.cerrejoncoal.sid.controladores;

import java.sql.CallableStatement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EjecutarJob {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private CallableStatement callStmt;
    private String msjError;
    private boolean ejecutar;
    private String nombreJob; //Sin parametros
    private String procedimiento; //Posibles parametros
    private String tiempoEjecucion;
    private String dbJob;
    
    public EjecutarJob() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEjecutar(boolean ejecutar) {
        this.ejecutar = ejecutar;
        this.msjError = "";
        if(this.ejecutar){
            try{
                if (!conexion.isCerrada()) {
                    
                    if(getNombreJob() != null){
                        callStmt = conexion.getCallableStatement(getNombreJob());
                    }else{
                        callStmt = conexion.getCallableStatement(getProcedimiento());
                    }
                    
                    long time = System.currentTimeMillis();
//                    callStmt.executeUpdate();
                    time = (long)(System.currentTimeMillis()-time)/1000;
                    this.tiempoEjecucion = time+" ";
                    this.ejecutar = true;
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                this.ejecutar = false;
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public boolean isEjecutar() {
        return ejecutar;
    }

    public void setNombreJob(String nombreJob) {
        this.nombreJob = nombreJob;
    }

    public String getNombreJob() {
        return nombreJob;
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
            if (callStmt != null) {
                callStmt.close();
                callStmt = null;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public String getTiempoEjecucion() {
        return tiempoEjecucion;
    }

    public void setProcedimiento(String procedimiento) {
        this.procedimiento = procedimiento;
    }

    public String getProcedimiento() {
        return procedimiento;
    }

    public void setDbJob(String dbJob) {
        this.dbJob = dbJob;
    }

    public String getDbJob() {
        return dbJob;
    }
}
