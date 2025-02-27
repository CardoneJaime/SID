package com.cerrejoncoal.sid.controladores.programacionBuques;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.programacionBuques.CargueBuqueBean;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarCargueBuques {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private Vector nuevosCargueBuques;
    private String msjError;
    private int numBuquesInsertados;
    private CargueBuqueBean nuevoEvento;
    private String usrDigitador;
    
    public InsertarCargueBuques() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setNuevosCargueBuques(Vector nuevosCargueBuques) {
        this.nuevosCargueBuques = nuevosCargueBuques;
        this.msjError = "";
        this.numBuquesInsertados = 0;
        
        if(this.nuevosCargueBuques != null){
            try{
                if (!conexion.isCerrada()) {
                    
                    int i,n=this.nuevosCargueBuques.size();
                    CargueBuqueBean nuevoBuque = null;
                    
                    for(i=0;i<n;i++){
                        consulta = conexion.getVariableEntorno("sql/insertarCargueBuques");
                        nuevoBuque = (CargueBuqueBean)this.nuevosCargueBuques.get(i);
                        prepStmt = conexion.getPreparedStatement(consulta);
                        prepStmt.setString(1,nuevoBuque.getCodSlate());
                        prepStmt.setString(2,nuevoBuque.getCvObjetivo());
                        prepStmt.setString(3,nuevoBuque.getCvReal());
                        prepStmt.setString(4,nuevoBuque.getEstadoInfodia());
                        prepStmt.setString(5,nuevoBuque.getFechaIngreso());
                        prepStmt.setString(6,nuevoBuque.getTipoCarbonInfodia());
                        prepStmt.setString(7,nuevoBuque.getEventos());
                        
                        this.numBuquesInsertados += prepStmt.executeUpdate();
                        prepStmt.close();
                        prepStmt = null;
                        
                        if(this.numBuquesInsertados > 0){
                            String consultaLog = conexion.getVariableEntorno("sql/insertarLogProgramacionBuque");
                            prepStmt = conexion.getPreparedStatement(consultaLog);
                            String auxDes = "Slate: " + nuevoBuque.getCodSlate() + ", "; 
                            auxDes += "Cv Objetivo: " + nuevoBuque.getCvObjetivo() + ", "; 
                            auxDes += "Cv Real: " + nuevoBuque.getCvReal() + ", "; 
                            auxDes += "Estado Infodia: " + nuevoBuque.getEstadoInfodia() + ", "; 
                            auxDes += "Fec. Ingreso: " + nuevoBuque.getFechaIngreso()+ ", "; 
                            auxDes += "Tipo Carbon Infodia: " + nuevoBuque.getTipoCarbonInfodia() + ", "; 
                            auxDes += "Eventos: " + nuevoBuque.getEventos();
                            
                            prepStmt.setString(1,getUsrDigitador());
                            prepStmt.setString(2,auxDes);
                            prepStmt.setString(3,"INSERCION");
                            prepStmt.setString(4,nuevoBuque.getCodSlate());
                            prepStmt.setString(5,"CARGUE BUQUES");
                            prepStmt.executeUpdate();
                            prepStmt.close();
                            prepStmt = null;
                        }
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

    public void setNuevoEvento(CargueBuqueBean nuevoEvento) {
        this.nuevoEvento = nuevoEvento;
        this.msjError = "";
        this.numBuquesInsertados = 0;
        
        if(this.nuevoEvento != null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarCargueBuques");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,"-");
                    prepStmt.setString(2,"");
                    prepStmt.setString(3,"");
                    prepStmt.setString(4,"");
                    prepStmt.setString(5,nuevoEvento.getFechaIngreso());
                    prepStmt.setString(6,"");
                    prepStmt.setString(7,nuevoEvento.getEventos());
                    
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

    public void setUsrDigitador(String usrDigitador) {
        this.usrDigitador = usrDigitador;
    }

    public String getUsrDigitador() {
        return usrDigitador;
    }
}
