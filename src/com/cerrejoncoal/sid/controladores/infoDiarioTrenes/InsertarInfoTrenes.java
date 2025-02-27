package com.cerrejoncoal.sid.controladores.infoDiarioTrenes;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarInfoTrenes {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    
    private String nuevoFecha;
    private String nuevoValor;
    private int nuevoCodCarga;
    private String nuevoNumTrenes;
    
    private int numInsertados;
    private String msjError;
    private String usrDigitador;

    private boolean insertarDatosTrenes;
    private boolean insertarDatosTrenesAgua;
    
    public InsertarInfoTrenes() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setNuevoFecha(String nuevoFecha) {
        this.nuevoFecha = nuevoFecha;
    }

    public String getNuevoFecha() {
        return nuevoFecha;
    }

    public void setNuevoValor(String nuevoValor) {
        this.nuevoValor = nuevoValor;
    }

    public String getNuevoValor() {
        return nuevoValor;
    }

    public void setNuevoCodCarga(int nuevoCodCarga) {
        this.nuevoCodCarga = nuevoCodCarga;
    }

    public int getNuevoCodCarga() {
        return nuevoCodCarga;
    }

    public void setInsertarDatosTrenes(boolean insertarDatosTrenes) {
        this.insertarDatosTrenes = insertarDatosTrenes;
        
        this.numInsertados = 0;
        this.msjError = "";
        
        if(this.insertarDatosTrenes){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarTrenesTrabajo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getNuevoFecha());
                    prepStmt.setInt(2,Integer.parseInt(getNuevoNumTrenes()));
                    prepStmt.setInt(3,getNuevoCodCarga());
                    prepStmt.setFloat(4,Float.parseFloat(getNuevoValor()));

                    this.numInsertados = prepStmt.executeUpdate();
                    
                    if(this.numInsertados > 0){
                        cerrarCursor();
                        String auxDes ="";
                        if(getNuevoCodCarga()==10){
                            auxDes += "Fecha: " + getNuevoFecha() + ",";
                            auxDes += "Diesel: " + getNuevoCodCarga();
                        }else{
                            auxDes = "Trenes despachados: " + getNuevoNumTrenes() + ",";                        
                            auxDes += "Fecha: " + getNuevoFecha() + ",";
                            auxDes += "Cod. Carga: " + getNuevoCodCarga() + ",";
                            auxDes += "Valor: " + getNuevoValor();
                        }
                        consulta = conexion.getVariableEntorno("sql/insertarLogReporteTrenes");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrDigitador());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"INSERCION");
                        prepStmt.setString(4,getNuevoFecha());
                        prepStmt.setInt(5,getNuevoCodCarga());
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
    
    public void setInsertarDatosTrenesAgua(boolean insertarDatosTrenesAgua) {
        this.insertarDatosTrenesAgua = insertarDatosTrenesAgua;
        
        this.numInsertados = 0;
        this.msjError = "";
        
        if(this.insertarDatosTrenesAgua){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarTrenesAgua");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getNuevoFecha());
                    prepStmt.setInt(2,Integer.parseInt(getNuevoNumTrenes()));
                    prepStmt.setInt(3,getNuevoCodCarga());
                    prepStmt.setFloat(4,Float.parseFloat(getNuevoValor()));

                    this.numInsertados = prepStmt.executeUpdate();
                    
                    if(this.numInsertados > 0){
                        cerrarCursor();
                        String auxDes ="";
                        if(getNuevoCodCarga()==6){
                            auxDes += "Fecha: " + getNuevoFecha() + ",";
                            auxDes += "Agua Comunidades: " + getNuevoCodCarga();
                        }else{
                            auxDes = "Trenes despachados: " + getNuevoNumTrenes() + ",";                        
                            auxDes += "Fecha: " + getNuevoFecha() + ",";
                            auxDes += "Cod. Carga: " + getNuevoCodCarga() + ",";
                            auxDes += "Valor: " + getNuevoValor();
                        }
                        consulta = conexion.getVariableEntorno("sql/insertarLogReporteTrenes");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrDigitador());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"INSERCION");
                        prepStmt.setString(4,getNuevoFecha());
                        prepStmt.setInt(5,getNuevoCodCarga());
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

    public int getNumInsertados(){
        return numInsertados;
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

    public void setNuevoNumTrenes(String nuevoNumTrenes) {
        this.nuevoNumTrenes = nuevoNumTrenes;
    }

    public String getNuevoNumTrenes() {
        return nuevoNumTrenes;
    }

    public void setUsrDigitador(String usrDigitador) {
        this.usrDigitador = usrDigitador;
    }

    public String getUsrDigitador() {
        return usrDigitador;
    }
}
