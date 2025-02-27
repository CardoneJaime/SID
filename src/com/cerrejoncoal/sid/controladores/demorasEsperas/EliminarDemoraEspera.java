package com.cerrejoncoal.sid.controladores.demorasEsperas;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EliminarDemoraEspera {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private String codEventoEliminar;
    private String fechaInicialEliminar;
    private String tipoEliminar;
    private String codEquipoEliminar;
    private String msjError;
    private String usrElimina;
    private int numEliminados;
    private boolean eliminarDemoraEsperaDia;
    private boolean eliminarDemoraEspera;
    private String eliminarVagonEspera;
    private String eliminarVagonFallaApertura;
    
    public EliminarDemoraEspera() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setCodEventoEliminar(String codEventoEliminar) {
        this.codEventoEliminar = codEventoEliminar;
    }

    public String getCodEventoEliminar() {
        return codEventoEliminar;
    }

    public void setFechaInicialEliminar(String fechaInicialEliminar) {
        this.fechaInicialEliminar = fechaInicialEliminar;
    }

    public String getFechaInicialEliminar() {
        return fechaInicialEliminar;
    }

    public void setTipoEliminar(String tipoEliminar) {
        this.tipoEliminar = tipoEliminar;
    }

    public String getTipoEliminar() {
        return tipoEliminar;
    }

    public void setCodEquipoEliminar(String codEquipoEliminar) {
        this.codEquipoEliminar = codEquipoEliminar;
    }

    public String getCodEquipoEliminar() {
        return codEquipoEliminar;
    }

    public String getMsjError() {
        return msjError;
    }

    public int getNumEliminados() {
        return numEliminados;
    }

    public void setEliminarDemoraEsperaDia(boolean eliminarDemoraEsperaDia) {
        this.eliminarDemoraEsperaDia = eliminarDemoraEsperaDia;
        this.numEliminados = 0;
        this.msjError = "";
        
        if(this.eliminarDemoraEsperaDia){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarLogDemoraEsperaDiaEliminar");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getUsrElimina());
                    prepStmt.setString(2,getCodEventoEliminar());
                    prepStmt.setString(3,getTipoEliminar());
                    prepStmt.setString(4,getFechaInicialEliminar());
                    prepStmt.setString(5,getCodEquipoEliminar());
                    prepStmt.executeUpdate();
                    prepStmt.close();
                    
                    consulta = conexion.getVariableEntorno("sql/eliminarDemoraEsperaDia");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,getCodEventoEliminar());
                    prepStmt.setString(2,getFechaInicialEliminar());
                    prepStmt.setString(3,getTipoEliminar());
                    prepStmt.setString(4,getCodEquipoEliminar());
                    
                    this.numEliminados = prepStmt.executeUpdate();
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

    public void setEliminarDemoraEspera(boolean eliminarDemoraEspera) {
        this.eliminarDemoraEspera = eliminarDemoraEspera;
        
        this.numEliminados = 0;
        this.msjError = "";
        
        if(this.eliminarDemoraEspera){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarDemoraEspera");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,getCodEventoEliminar());
                    
                    this.numEliminados = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }    
        }
        
    }

    public void setEliminarVagonEspera(String eliminarVagonEspera) {
        this.eliminarVagonEspera = eliminarVagonEspera;
        this.numEliminados = 0;
        this.msjError = "";
        
        if(this.eliminarVagonEspera != null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarVagonEsperaDia");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,getFechaInicialEliminar());
                    prepStmt.setString(2,getCodEquipoEliminar());
                    prepStmt.setString(3,getEliminarVagonEspera());
                    
                    this.numEliminados = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }    
        }
    }

    public String getEliminarVagonEspera() {
        return eliminarVagonEspera;
    }

    public void setUsrElimina(String usrElimina) {
        this.usrElimina = usrElimina;
    }

    public String getUsrElimina() {
        return usrElimina;
    }

    public void setEliminarVagonFallaApertura(String eliminarVagonFallaApertura) {
        this.eliminarVagonFallaApertura = eliminarVagonFallaApertura;
        this.numEliminados = 0;
        this.msjError = "";
        
        if(this.eliminarVagonFallaApertura != null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarVagonFallaApertura");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,eliminarVagonFallaApertura);
                    this.numEliminados = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }    
        }
    }

    public String getEliminarVagonFallaApertura() {
        return eliminarVagonFallaApertura;
    }
}
