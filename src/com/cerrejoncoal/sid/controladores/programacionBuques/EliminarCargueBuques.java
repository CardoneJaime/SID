package com.cerrejoncoal.sid.controladores.programacionBuques;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EliminarCargueBuques {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private String fechaEliminar;
    private String msjError;
    private int numBuquesEliminados;
    private boolean eliminarCargueBuques;
    private boolean eliminarBuqueEvento;
    private String usrElimina;
    
    public EliminarCargueBuques() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setFechaEliminar(String fechaEliminar) {
        this.fechaEliminar = fechaEliminar;
    }

    public String getFechaEliminar() {
        return fechaEliminar;
    }

    public String getMsjError() {
        return msjError;
    }

    public int getNumBuquesEliminados() {
        return numBuquesEliminados;
    }

    public void setEliminarCargueBuques(boolean eliminarCargueBuques) {
        this.eliminarCargueBuques = eliminarCargueBuques;
        
        if(this.eliminarCargueBuques){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarCargueBuques");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,getFechaEliminar());
                    
                    this.numBuquesEliminados = prepStmt.executeUpdate();
                    
                    if(this.numBuquesEliminados > 0){
                        cerrarCursor();
                        consulta = conexion.getVariableEntorno("sql/insertarLogProgramacionBuque");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        String auxDes = "Fec. Ingreso: " + getFechaEliminar(); 
                        
                        prepStmt.setString(1,getUsrElimina());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"ELIMINACION");
                        prepStmt.setString(4,null);
                        prepStmt.setString(5,"CARGUE BUQUES");
                        prepStmt.executeUpdate();
                        prepStmt.close();
                        prepStmt = null;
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

    public void setEliminarBuqueEvento(boolean eliminarBuqueEvento) {
        this.eliminarBuqueEvento = eliminarBuqueEvento;
        
        if(this.eliminarBuqueEvento){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarBuqueEventos");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,getFechaEliminar());
                    
                    this.numBuquesEliminados = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public void setUsrElimina(String usrElimina) {
        this.usrElimina = usrElimina;
    }

    public String getUsrElimina() {
        return usrElimina;
    }
}
