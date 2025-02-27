package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarEjecucionJob {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numEjecucionesInsertadas;
    private String msjError;
    private boolean insertar;
    private int ultimoCodEjecucion;
    
    private String nombreJob;
    private String justificacion;
    private String usrEjecucion;
    
    
    public InsertarEjecucionJob() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumEjecucionesInsertadas() {
        return numEjecucionesInsertadas;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setNombreJob(String nombreJob) {
        this.nombreJob = nombreJob;
    }

    public String getNombreJob() {
        return nombreJob;
    }

    public void setJustificacion(String justificacion) {
        this.justificacion = justificacion;
    }

    public String getJustificacion() {
        return justificacion;
    }

    public void setUsrEjecucion(String usrEjecucion) {
        this.usrEjecucion = usrEjecucion;
    }

    public String getUsrEjecucion() {
        return usrEjecucion;
    }

    public void setInsertar(boolean insertar) {
        this.insertar = insertar;
        
        if(this.insertar){
            try{
                if (!conexion.isCerrada()) {
                    int nuevoCod = getUltimoCodEjecucion()+1;
                    consulta = conexion.getVariableEntorno("sql/insertarEjecucionJob");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setInt(1,nuevoCod);
                    prepStmt.setString(2,getNombreJob());
                    prepStmt.setString(3,getJustificacion());
                    prepStmt.setString(4,getUsrEjecucion());    
                    this.numEjecucionesInsertadas = prepStmt.executeUpdate(); 
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }
    
    
    public int getUltimoCodEjecucion() {
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaUltCodEjecucion");
                prepStmt = conexion.getPreparedStatement(consulta);
                
                rs = prepStmt.executeQuery();
                if(rs.next()){
                    ultimoCodEjecucion = rs.getInt("ULT_COD");
                }else{
                    ultimoCodEjecucion = 0;
                }
            }
        }catch(Exception e){
            ultimoCodEjecucion = -1;
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }

        return ultimoCodEjecucion;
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
