package com.cerrejoncoal.sid.controladores.planesPlantas;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EliminarPlanesPlantas {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numPlanesEliminados;
    private String msjError;
    private boolean eliminarPrhPlanes;
    private boolean eliminarComentariosPrhKpi;
    private boolean eliminarMetasKpi;
    private boolean eliminarEvento;
    
    private String idKpiEliminar;
    private String materialEliminar;
    private String fechaEliminar;
    
    private String codEventoEliminar;
    private String equipoEliminar;
    private String codTipoEventoEliminar;
    private String usrElimina;
    private String desLog;
    
    public EliminarPlanesPlantas() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumPlanesEliminados() {
        return numPlanesEliminados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEliminarPrhPlanes(boolean eliminarPrhPlanes) {
        this.eliminarPrhPlanes = eliminarPrhPlanes;
        
        this.numPlanesEliminados = 0;
        this.msjError = "";
        
        if(this.eliminarPrhPlanes){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarPrhPlanes");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getMaterialEliminar());
                    prepStmt.setString(2,getFechaEliminar());
                    
                    this.numPlanesEliminados = prepStmt.executeUpdate();
                    if(this.numPlanesEliminados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogPlanesPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrElimina());
                        prepStmt.setString(2,getDesLog());
                        prepStmt.setString(3,"ELIMINACION");
                        prepStmt.setString(4,getFechaEliminar());
                        prepStmt.setString(5,getMaterialEliminar());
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

    public void setEliminarComentariosPrhKpi(boolean eliminarComentariosPrhKpi) {
        this.eliminarComentariosPrhKpi = eliminarComentariosPrhKpi;
        
        if(this.eliminarComentariosPrhKpi){
            try{
                if (!conexion.isCerrada()) {/*
                    consulta = conexion.getVariableEntorno("sql/eliminarComentarioPrhKpi");
                    consulta=consulta+getIdKpiEliminar()+" AND FECHA_KPI =  TO_DATE( "+"''"+ getFechaEliminar()+"''"+" ,"+"''"+"MM/DD/YYYY"+"''"+")"+"')";
                    prepStmt = conexion.getPreparedStatement(consulta);
                    //prepStmt.setString(1,getIdKpiEliminar());
                    //prepStmt.setString(2,getFechaEliminar());
                    
                    this.numPlanesEliminados = prepStmt.executeUpdate();
                    if(this.numPlanesEliminados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogPlanesPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrElimina());
                        prepStmt.setString(2,getDesLog());
                        prepStmt.setString(3,"ELIMINACION");
                        prepStmt.setString(4,getFechaEliminar());
                        prepStmt.setString(5,getIdKpiEliminar());
                        prepStmt.executeUpdate();
                    }
               */ }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public void setMaterialEliminar(String materialEliminar) {
        this.materialEliminar = materialEliminar;
    }

    public String getMaterialEliminar() {
        return materialEliminar;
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

    public void setIdKpiEliminar(String idKpiEliminar) {
        this.idKpiEliminar = idKpiEliminar;
    }

    public String getIdKpiEliminar() {
        return idKpiEliminar;
    }

    public void setEliminarMetasKpi(boolean eliminarMetasKpi) {
        this.eliminarMetasKpi = eliminarMetasKpi;
        
        this.numPlanesEliminados = 0;
        this.msjError = "";
        
        if(this.eliminarMetasKpi){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarMetasKpi");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getIdKpiEliminar());
                    prepStmt.setString(2,getFechaEliminar());
                    
                    this.numPlanesEliminados = prepStmt.executeUpdate();
                    if(this.numPlanesEliminados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogPlanesPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrElimina());
                        prepStmt.setString(2,getDesLog());
                        prepStmt.setString(3,"ELIMINACION");
                        prepStmt.setString(4,getFechaEliminar());
                        prepStmt.setString(5,getIdKpiEliminar());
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

    public void setEliminarEvento(boolean eliminarEvento) {
        this.eliminarEvento = eliminarEvento;
        
        this.numPlanesEliminados = 0;
        this.msjError = "";
        
        if(this.eliminarEvento){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/eliminarEvento");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getCodEventoEliminar());
                    prepStmt.setString(2,getEquipoEliminar());
                    prepStmt.setString(3,getFechaEliminar());
                    prepStmt.setString(4,getCodTipoEventoEliminar());
                    
                    this.numPlanesEliminados = prepStmt.executeUpdate();
                    
                    if(this.numPlanesEliminados > 0){
                        cerrarCursor();
                        String auxDes = "Equipo: " + getEquipoEliminar() + ",";                        
                        auxDes += "Fecha: " + getFechaEliminar() + ",";
                        auxDes += "Tipo Evento: " + getCodTipoEventoEliminar() + ",";
                        auxDes += "Cod Evento: " + getCodEventoEliminar();
                        consulta = conexion.getVariableEntorno("sql/insertarLogEventosPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrElimina());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"ELIMINACION");
                        prepStmt.setString(4,getFechaEliminar());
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

    public void setCodEventoEliminar(String codEventoEliminar) {
        this.codEventoEliminar = codEventoEliminar;
    }

    public String getCodEventoEliminar() {
        return codEventoEliminar;
    }

    public void setEquipoEliminar(String equipoEliminar) {
        this.equipoEliminar = equipoEliminar;
    }

    public String getEquipoEliminar() {
        return equipoEliminar;
    }

    public void setCodTipoEventoEliminar(String codTipoEventoEliminar) {
        this.codTipoEventoEliminar = codTipoEventoEliminar;
    }

    public String getCodTipoEventoEliminar() {
        return codTipoEventoEliminar;
    }

    public void setUsrElimina(String usrElimina) {
        this.usrElimina = usrElimina;
    }

    public String getUsrElimina() {
        return usrElimina;
    }

    public void setDesLog(String desLog) {
        this.desLog = desLog;
    }

    public String getDesLog() {
        return desLog;
    }
}
