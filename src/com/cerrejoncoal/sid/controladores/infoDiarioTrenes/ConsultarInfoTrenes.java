package com.cerrejoncoal.sid.controladores.infoDiarioTrenes;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.infoDiarioTrenes.InfoTrenesBean;
import com.cerrejoncoal.sid.beans.infoDiarioTrenes.InfoTrenesTrabajoBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarInfoTrenes {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String fechaBusqueda;
    private InfoTrenesTrabajoBean infoTrenesTrabajo;
    private InfoTrenesTrabajoBean infoTrenesAgua;
    private Vector trenesCarbon;
    private Vector trenesSuministro;
    private int numTrenesCarbon;
    private int numTrenesSuministro;
    
    public ConsultarInfoTrenes() {
        setCondiciones("");
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
    }

    public void setFechaBusqueda(String fechaBusqueda) {
        this.fechaBusqueda = fechaBusqueda;
    }

    public String getFechaBusqueda() {
        return fechaBusqueda;
    }

    public InfoTrenesTrabajoBean getInfoTrenesTrabajo() {
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaTrenesTrabajo");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    infoTrenesTrabajo = new InfoTrenesTrabajoBean();
                    infoTrenesTrabajo.setFecSalida(getFechaBusqueda());
                    infoTrenesTrabajo.setBalasto(rs.getString("BALASTO"));
                    infoTrenesTrabajo.setOtros(rs.getString("OTROS"));
                    infoTrenesTrabajo.setTrenes(rs.getString("TRENES"));
                    infoTrenesTrabajo.setDiesel(rs.getString("DIESEL"));
                    infoTrenesTrabajo.setAguaComunidad(rs.getString("AGUA_COMUNIDAD"));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return infoTrenesTrabajo;
    }

    public Vector getTrenesCarbon() {
        this.trenesCarbon = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaTrenesCarbon");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                //prepStmt.setString(2,getFechaBusqueda());
                
                InfoTrenesBean info = null;
                
                rs = prepStmt.executeQuery();
                
                while(rs.next()){
                    info = new InfoTrenesBean();
                    
                    info.setTrenesDespachados(rs.getInt("TRENES_DESPACHADOS"));
                    info.setConsecutivo(rs.getInt("CONSECUTIVO"));
                    info.setVagonesViejos(rs.getInt("VAGONES_VIEJOS"));
                    info.setVagonesNuevos(rs.getInt("VAGONES_NUEVOS"));
                    info.setTrenPromedio(rs.getInt("TREN_PROMEDIO"));
                    info.setTonsTransportadas(rs.getLong("TONS_TRANSPORTADAS"));
                    
                    
                    this.trenesCarbon.add(info);
                }
                this.numTrenesCarbon = this.trenesCarbon.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return trenesCarbon;
    }

    public Vector getTrenesSuministro() {
        this.trenesSuministro = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaTrenesSuministro");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                //prepStmt.setString(2,getFechaBusqueda());
                
                InfoTrenesBean info = null;
                
                rs = prepStmt.executeQuery();
                int auxDespachados = 0;
                
                while(rs.next()){
                    info = new InfoTrenesBean();
                    
                    info.setTrenesDespachados(rs.getInt("TRENES_DESPACHADOS"));
                    info.setDiesel(rs.getInt("DIESEL"));
                    info.setAgua(rs.getInt("AGUA"));
                    info.setNitrato(rs.getInt("NITRATO"));
                    info.setMicias(rs.getInt("MICIAS"));
                    info.setOtros(rs.getInt("OTROS"));
                    info.setTotalTons(rs.getInt("TOTAL_TONS"));
                    info.setAguaTransportada(rs.getLong("AGUA_TRANSPORTADA"));
                    info.setDieselTransportado(rs.getLong("DIESEL_TRANSPORTADO"));
                    auxDespachados = info.getTrenesDespachados();
                    this.trenesSuministro.add(info);
                }
                this.numTrenesSuministro =(auxDespachados > 0)?this.trenesSuministro.size():0;                
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }    
    
        return trenesSuministro;
    }
    
    public InfoTrenesTrabajoBean getInfoTrenesAgua() {
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaTrenesAgua");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    infoTrenesAgua = new InfoTrenesTrabajoBean();
                    infoTrenesAgua.setFecSalida(getFechaBusqueda());
                    infoTrenesAgua.setTrenes(rs.getString("TRENES"));
                    infoTrenesAgua.setAguaComunidad(rs.getString("AGUA_COMUNIDAD"));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return infoTrenesAgua;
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

    public int getNumTrenesCarbon() {
        return numTrenesCarbon;
    }

    public int getNumTrenesSuministro() {
        return numTrenesSuministro;
    }
}
