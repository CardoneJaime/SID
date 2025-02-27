package com.cerrejoncoal.sid.controladores.planesMDC;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarPlanesPilasAR {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String fechaDesde;
    private String fechaHasta;
    private String embarque;
    private String pila;
    
    private SortedMap[] logPlanes;
    private SortedMap[] planesPilas;
    private SortedMap[] planesBuques;
    private SortedMap[] planes;
    private SortedMap[] planesVsReal;
    private SortedMap[] pilasArMtk;
    private int numConsultados;
    
    public ConsultarPlanesPilasAR() {
        super();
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

    public void setFechaDesde(String fechaDesde) {
        this.fechaDesde = fechaDesde;
    }

    public String getFechaDesde() {
        return fechaDesde;
    }
    
    public void setFechaHasta(String fechaHasta) {
        this.fechaHasta = fechaHasta;
    }

    public String getFechaHasta() {
        return fechaHasta;
    }


    public SortedMap[] getLogPlanes() {
        try{
            if (!conexion.isCerrada()&&(this.getFechaDesde() != null)&&(this.getFechaHasta() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaPlanesPilasARLog");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaDesde());
                prepStmt.setString(2, getFechaHasta());
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                logPlanes = rsJstl.getRows();
                if(logPlanes != null){
                    numConsultados = logPlanes.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return logPlanes;
    }

    public SortedMap[] getPlanes() {
        try{
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaPlanesPilasAR");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaDesde());
                prepStmt.setString(2, getEmbarque());
                prepStmt.setString(3, getPila());
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                planes = rsJstl.getRows();
                if(planes != null){
                    numConsultados = planes.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return planes;
    }
    
    public SortedMap[] getPlanesVsReal() {
        try{
            if (!conexion.isCerrada()&&(this.getFechaDesde() != null)&&(this.getFechaHasta() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaPlanesRealPilasAR");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaDesde());
                prepStmt.setString(2, getFechaHasta());
                prepStmt.setString(3, getFechaHasta());
                prepStmt.setString(4, getFechaHasta());
                prepStmt.setString(5, getFechaHasta());
                prepStmt.setString(6, getFechaHasta());
                prepStmt.setString(7, getFechaDesde());
                prepStmt.setString(8, getFechaHasta());
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                planesVsReal = rsJstl.getRows();
                if(planesVsReal != null){
                    numConsultados = planesVsReal.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return planesVsReal;
    }
    
    public SortedMap[] getPlanesPilas() {
        try{
            if (!conexion.isCerrada()&&(this.getFechaDesde() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaPlanesPilasARPilas");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaDesde());
                prepStmt.setString(2, getFechaDesde());
                prepStmt.setString(3, getFechaDesde());
                prepStmt.setString(4, getFechaDesde());
                prepStmt.setString(5, getFechaDesde());
                prepStmt.setString(6, getFechaDesde());
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                planesPilas = rsJstl.getRows();
                if(planesPilas != null){
                    numConsultados = planesPilas.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return planesPilas;
    }
    
    public SortedMap[] getPlanesBuques() {
        try{
            if (!conexion.isCerrada()&&(this.getFechaDesde() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaPlanesPilasARBuques");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaDesde());
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                planesBuques = rsJstl.getRows();
                if(planesBuques != null){
                    numConsultados = planesBuques.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return planesBuques;
    }
    
    public SortedMap[] getPilasArMtk() {
        try{
            if (!conexion.isCerrada()&&(getFechaDesde() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaPilasARMtk");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaDesde());
                prepStmt.setString(2, getFechaDesde());
                prepStmt.setString(3, getFechaDesde());
                prepStmt.setString(4, getFechaDesde());
                prepStmt.setString(5, getFechaDesde());
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                pilasArMtk = rsJstl.getRows();
                if(pilasArMtk != null){
                    numConsultados = pilasArMtk.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return pilasArMtk;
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

    public int getNumConsultados() {
        return numConsultados;
    }

    public void setEmbarque(String embarque) {
        this.embarque = embarque;
    }

    public String getEmbarque() {
        return embarque;
    }

    public void setPila(String pila) {
        this.pila = pila;
    }

    public String getPila() {
        return pila;
    }
}
