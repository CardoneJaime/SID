package com.cerrejoncoal.sid.controladores.infoDiarioTrenes;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EliminarInfoTrenes {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numEliminados;
    private String msjError;
    private boolean eliminarInfoTrenes;
    private boolean eliminarInfoAgua;
    private boolean eliminarInfoDiesel;
    private String fechaEliminar;
    //private int codCargaEdicion;
    private String usrElimina;
    
    public EliminarInfoTrenes() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumEliminados() {
        return numEliminados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEliminarInfoTrenes(boolean eliminarInfoTrenes) {
        this.eliminarInfoTrenes = eliminarInfoTrenes;
        
        this.numEliminados = 0;
        this.msjError = "";
        
        if(this.eliminarInfoTrenes){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarTrenesTrabajo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setInt(1,25);
                    prepStmt.setInt(2,30);
                    prepStmt.setInt(3,6);
                    prepStmt.setString(4,getFechaEliminar());
                    this.numEliminados = prepStmt.executeUpdate();       
                    if(this.numEliminados > 0){
                        cerrarCursor();
                        String auxDes = "Eliminados Balasto, Agua Comunidad y Otros,";                        
                        auxDes += "Fecha: " + getFechaEliminar();
                        consulta = conexion.getVariableEntorno("sql/insertarLogReporteTrenes");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrElimina());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"ELIMINACION");
                        prepStmt.setString(4,getFechaEliminar());
                        prepStmt.setString(5,"0");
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

    public void setFechaEliminar(String fechaEliminar) {
        this.fechaEliminar = fechaEliminar;
    }

    public String getFechaEliminar() {
        return fechaEliminar;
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

    public void setEliminarInfoDiesel(boolean eliminarInfoDiesel) {
        this.eliminarInfoDiesel = eliminarInfoDiesel;
        
        this.numEliminados = 0;
        this.msjError = "";
        
        if(this.eliminarInfoDiesel){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarTrenesTrabajo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setInt(1,10);
                    prepStmt.setInt(2,10);
                    prepStmt.setInt(3,10);
                    prepStmt.setString(4,getFechaEliminar());
                    
                    this.numEliminados = prepStmt.executeUpdate(); 
                    if(this.numEliminados > 0){
                        cerrarCursor();
                        String auxDes = "Fecha: " + getFechaEliminar() + ", Eliminado Diesel.";
                        consulta = conexion.getVariableEntorno("sql/insertarLogReporteTrenes");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrElimina());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"ELIMINACION");
                        prepStmt.setString(4,getFechaEliminar());
                        prepStmt.setString(5,"0");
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
    
    public void setEliminarInfoAgua(boolean eliminarInfoAgua) {
        this.eliminarInfoAgua = eliminarInfoAgua;
        
        this.numEliminados = 0;
        this.msjError = "";
        
        if(this.eliminarInfoAgua){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarTrenesAgua");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getFechaEliminar());
                    this.numEliminados = prepStmt.executeUpdate();       
                    if(this.numEliminados > 0){
                        cerrarCursor();
                        String auxDes = "Eliminados Agua Comunidad,";                        
                        auxDes += "Fecha: " + getFechaEliminar();
                        consulta = conexion.getVariableEntorno("sql/insertarLogReporteTrenes");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrElimina());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"ELIMINACION");
                        prepStmt.setString(4,getFechaEliminar());
                        prepStmt.setString(5,"0");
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

    public void setUsrElimina(String usrElimina) {
        this.usrElimina = usrElimina;
    }

    public String getUsrElimina() {
        return usrElimina;
    }
}
