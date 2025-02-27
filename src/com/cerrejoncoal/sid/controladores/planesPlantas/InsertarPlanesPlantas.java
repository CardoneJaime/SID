package com.cerrejoncoal.sid.controladores.planesPlantas;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.controladores.EjecutarJob;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarPlanesPlantas {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    
    private boolean insertarPrhPlanes;
    private boolean insertarComentariosPrhKpi;
    private boolean insertarPrhKpi;
    private boolean insertarMetasKpi;
    private boolean insertarEvento;
    
    private String nuevoIdKpi;
    private String nuevoMaterial;
    private String nuevoFecha;
    private String nuevoValorPlan;
    
    private String nuevoCodEvento;
    private String nuevoEquipo;
    private String nuevoCodTipoEvento;
    
    private int numPlanesInsertados;
    private String msjError;
    private String usrDigitador;
    private String desLog;
    
    public InsertarPlanesPlantas() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setInsertarPrhPlanes(boolean insertarPrhPlanes) {
        this.insertarPrhPlanes = insertarPrhPlanes;
        
        this.numPlanesInsertados = 0;
        this.msjError = "";
        
        if(this.insertarPrhPlanes){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarPrhPlanes");
                    //consulta=consulta+"'"+getNuevoFecha()+"',7,4) AS FLOAT),'D',CAST('"+getNuevoFecha()+"' AS DATE),'Norte','L',"+getNuevoMaterial()+","+getNuevoValorPlan()+",CAST('"+getNuevoFecha()+"' AS DATE)"+",CAST('"+getNuevoFecha()+"' AS DATE))";
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getNuevoFecha());
                    prepStmt.setString(2,getNuevoFecha());
                    prepStmt.setString(3,getNuevoMaterial());
                    prepStmt.setFloat(4,Float.parseFloat(getNuevoValorPlan()));
                    prepStmt.setString(5,getNuevoFecha());
                    prepStmt.setString(6,getNuevoFecha());
                    
                    this.numPlanesInsertados = prepStmt.executeUpdate();
                    
                    if(this.numPlanesInsertados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogPlanesPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrDigitador());
                        prepStmt.setString(2,getDesLog());
                        prepStmt.setString(3,"INSERCION");
                        prepStmt.setString(4,getNuevoFecha());
                        prepStmt.setString(5,getNuevoMaterial());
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

    public void setInsertarComentariosPrhKpi(boolean insertarComentariosPrhKpi) {
        this.insertarComentariosPrhKpi = insertarComentariosPrhKpi;
        
    }

    public void setInsertarPrhKpi(boolean insertarPrhKpi) {
        this.insertarPrhKpi = insertarPrhKpi;
                
        this.numPlanesInsertados = 0;
        this.msjError = "";
        
        if(this.insertarPrhKpi){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarPrhKpi");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getNuevoFecha());
                    prepStmt.setString(2,getNuevoFecha());
                    prepStmt.setString(3,getNuevoIdKpi());
                    if(getNuevoIdKpi().equalsIgnoreCase("509")){
                        prepStmt.setFloat(4,Float.parseFloat(getNuevoValorPlan()));
                    }else{
                        prepStmt.setString(4,getNuevoValorPlan());
                    }
                    this.numPlanesInsertados = prepStmt.executeUpdate();
                    
                    cerrarCursor();

                    /*EjecutarJob auxSecuencia = new EjecutarJob();
                    auxSecuencia.setNombreJob("BEGIN SECUENCIA; END;");
                    auxSecuencia.setConexion(getConexion());
                    auxSecuencia.setEjecutar(true);*/
                    
                    if(this.numPlanesInsertados > 0){
                        
                        consulta = conexion.getVariableEntorno("sql/insertarLogPlanesPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrDigitador());
                        prepStmt.setString(2,getDesLog());
                        prepStmt.setString(3,"INSERCION");
                        prepStmt.setString(4,getNuevoFecha());
                        prepStmt.setString(5,getNuevoIdKpi());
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
   
    public void setInsertarMetasKpi(boolean insertarMetasKpi) {
        this.insertarMetasKpi = insertarMetasKpi;
        
        this.numPlanesInsertados = 0;
        this.msjError = "";
        
        if(this.insertarMetasKpi){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarMetasKpi");
                   // consulta=consulta+getNuevoIdKpi()+",YEAR('"+getNuevoFecha()+"'),44283,0,0,0,0,CAST('"+getNuevoFecha()+"' AS DATE),"+getNuevoValorPlan()+")";
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getNuevoIdKpi());
                    prepStmt.setString(2,getNuevoFecha());
                    prepStmt.setString(3,getNuevoFecha());
                    prepStmt.setFloat(4,Float.parseFloat(getNuevoValorPlan()));
                    
                    this.numPlanesInsertados = prepStmt.executeUpdate();
                    
                    if(this.numPlanesInsertados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogPlanesPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrDigitador());
                        prepStmt.setString(2,getDesLog());
                        prepStmt.setString(3,"INSERCION");
                        prepStmt.setString(4,getNuevoFecha());
                        prepStmt.setString(5,getNuevoIdKpi());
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

    public void setInsertarEvento(boolean insertarEvento) {
        this.insertarEvento = insertarEvento;
        
        this.numPlanesInsertados = 0;
        this.msjError = "";
        
        if(this.insertarEvento){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarEventoPlanta");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getNuevoEquipo());
                    prepStmt.setString(2,getNuevoFecha());
                    prepStmt.setString(3,getNuevoCodTipoEvento());
                    prepStmt.setString(4,getNuevoCodEvento());
                    prepStmt.setFloat(5,Float.parseFloat(getNuevoValorPlan()));
                    
                    this.numPlanesInsertados = prepStmt.executeUpdate();
                    if(this.numPlanesInsertados > 0){
                        cerrarCursor();
                        String auxDes = "Equipo: " + getNuevoEquipo() + ",";                        
                        auxDes += "Fecha: " + getNuevoFecha() + ",";
                        auxDes += "Tipo Evento: " + getNuevoCodTipoEvento() + ",";
                        auxDes += "Cod Evento: " + getNuevoCodEvento() + ",";
                        auxDes += "Duracion: " + getNuevoValorPlan();
                        consulta = conexion.getVariableEntorno("sql/insertarLogEventosPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrDigitador());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"INSERCION");
                        prepStmt.setString(4,getNuevoFecha());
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

    public void setNuevoIdKpi(String nuevoIdKpi) {
        this.nuevoIdKpi = nuevoIdKpi;
    }

    public String getNuevoIdKpi() {
        return nuevoIdKpi;
    }

    public void setNuevoMaterial(String nuevoMaterial) {
        this.nuevoMaterial = nuevoMaterial;
    }

    public String getNuevoMaterial() {
        return nuevoMaterial;
    }

    public void setNuevoFecha(String nuevoFecha) {
        this.nuevoFecha = nuevoFecha;
    }

    public String getNuevoFecha() {
        return nuevoFecha;
    }

    public void setNuevoValorPlan(String nuevoValorPlan) {
        this.nuevoValorPlan = nuevoValorPlan;
    }

    public String getNuevoValorPlan() {
        return nuevoValorPlan;
    }

    public void setNuevoCodEvento(String nuevoCodEvento) {
        this.nuevoCodEvento = nuevoCodEvento;
    }

    public String getNuevoCodEvento() {
        return nuevoCodEvento;
    }

    public void setNuevoEquipo(String nuevoEquipo) {
        this.nuevoEquipo = nuevoEquipo;
    }

    public String getNuevoEquipo() {
        return nuevoEquipo;
    }

    public void setNuevoCodTipoEvento(String nuevoCodTipoEvento) {
        this.nuevoCodTipoEvento = nuevoCodTipoEvento;
    }

    public String getNuevoCodTipoEvento() {
        return nuevoCodTipoEvento;
    }

    public int getNumPlanesInsertados() {
        return numPlanesInsertados;
    }

    public String getMsjError() {
        return msjError;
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
