package com.cerrejoncoal.sid.controladores.programacionBuques;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EliminarProgramacionBuque {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private String codSlateEliminar;
    private String fechaEliminar;
    private String msjError;
    private int numBuquesEliminados;
    private boolean eliminarBuque;
    private String usrElimina;
    
    public EliminarProgramacionBuque() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setCodSlateEliminar(String codSlateEliminar) {
        this.codSlateEliminar = codSlateEliminar;
    }

    public String getCodSlateEliminar() {
        return codSlateEliminar;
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

    public void setEliminarBuque(boolean eliminarBuque) {
        this.eliminarBuque = eliminarBuque;
        
        if(this.eliminarBuque){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarProgramacionBuque");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,getCodSlateEliminar());
                    prepStmt.setString(2,getFechaEliminar());
                    
                    this.numBuquesEliminados = prepStmt.executeUpdate();
                    
                    if(this.numBuquesEliminados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogProgramacionBuque");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        String auxDes = "Slate: " + getCodSlateEliminar() + ", "; 
                        auxDes += "Fec. Ingreso: " + getFechaEliminar(); 
                        
                        prepStmt.setString(1,getUsrElimina());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"ELIMINACION");
                        prepStmt.setString(4,getCodSlateEliminar());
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

    public void setUsrElimina(String usrElimina) {
        this.usrElimina = usrElimina;
    }

    public String getUsrElimina() {
        return usrElimina;
    }
}
