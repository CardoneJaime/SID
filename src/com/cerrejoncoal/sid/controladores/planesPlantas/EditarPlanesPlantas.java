package com.cerrejoncoal.sid.controladores.planesPlantas;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.db.Conexion;

public class EditarPlanesPlantas {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numPlanesEditados;
    private String msjError;
    private boolean editarPrhPlanes;
    private boolean editarComentariosPrhKpi;
    private boolean editarPrhKpi;
    private boolean editarMetasKpi;
    private boolean editarEvento;
    
    private String idKpiEdicion;
    private String materialEdicion;
    private String fechaEdicion;
    
    private String codEventoEdicion;
    private String equipoEdicion;
    private String codTipoEventoEdicion;
    
    private String nuevoValorPlan;
    private String usrEdicion;
    private String desLog;
    
    public EditarPlanesPlantas() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumPlanesEditados() {
        return numPlanesEditados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEditarPrhPlanes(boolean editarPrhPlanes) {
        this.editarPrhPlanes = editarPrhPlanes;
        
        this.numPlanesEditados = 0;
        this.msjError = "";
        
        if(editarPrhPlanes){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarPrhPlanes");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setFloat(1,Float.parseFloat(getNuevoValorPlan()));
                    prepStmt.setString(2,getMaterialEdicion());
                    prepStmt.setString(3,getFechaEdicion());
                    
                    this.numPlanesEditados = prepStmt.executeUpdate();
                    
                    if(this.numPlanesEditados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogPlanesPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrEdicion());
                        prepStmt.setString(2,getDesLog());
                        prepStmt.setString(3,"EDICION");
                        prepStmt.setString(4,getFechaEdicion());
                        prepStmt.setString(5,getMaterialEdicion());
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

   

    public void setIdKpiEdicion(String idKpiEdicion) {
        this.idKpiEdicion = idKpiEdicion;
    }

    public String getIdKpiEdicion() {
        return idKpiEdicion;
    }

    public void setMaterialEdicion(String materialEdicion) {
        this.materialEdicion = materialEdicion;
    }

    public String getMaterialEdicion() {
        return materialEdicion;
    }

    public void setFechaEdicion(String fechaEdicion) {
        this.fechaEdicion = fechaEdicion;
    }

    public String getFechaEdicion() {
        return fechaEdicion;
    }

    public void setNuevoValorPlan(String nuevoValorPlan) {
        this.nuevoValorPlan = nuevoValorPlan;
    }

    public String getNuevoValorPlan() {
        return nuevoValorPlan;
    }

    public void setEditarComentariosPrhKpi(boolean editarComentariosPrhKpi) {
        this.editarComentariosPrhKpi = editarComentariosPrhKpi;
        
        this.numPlanesEditados = 0;
        this.msjError = "";
        
        if(this.editarComentariosPrhKpi){
            try{
                if (!conexion.isCerrada()) {
                    /*consulta = conexion.getVariableEntorno("sql/editarComentarioPrhKpi");
                    //consulta = consulta+getIdKpiEdicion()+" AND FECHA_KPI =  TO_DATE( "+"''"+ getFechaEdicion()+"''"+" ,"+"''"+"MM/DD/YYYY"+"''"+")"+"')"+" SET COMENTARIO ="+getNuevoValorPlan();
                    //prepStmt = conexion.getPreparedStatement(consulta);
                    
                    //prepStmt.setString(1,getNuevoValorPlan());
                    //prepStmt.setString(2,getIdKpiEdicion());
                    //prepStmt.setString(3,getFechaEdicion());
                    
                    this.numPlanesEditados = prepStmt.executeUpdate();
                    if(this.numPlanesEditados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogPlanesPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrEdicion());
                        prepStmt.setString(2,getDesLog());
                        prepStmt.setString(3,"EDICION");
                        prepStmt.setString(4,getFechaEdicion());
                        prepStmt.setString(5,getIdKpiEdicion());
                        prepStmt.executeUpdate();
                    }
                */}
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

    public void setEditarPrhKpi(boolean editarPrhKpi) {
        this.editarPrhKpi = editarPrhKpi;
        
        this.numPlanesEditados = 0;
        this.msjError = "";
        String prueba ;
        if(this.editarPrhKpi){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarPrhKpi");
                   // consulta = consulta+getIdKpiEdicion()+" AND FECHA_KPI =  TO_DATE( "+"''"+ getFechaEdicion()+"''"+" ,"+"''"+"MM/DD/YYYY"+"''"+")"+"')"+" SET VLR_ACTL ="+getNuevoValorPlan();
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setFloat(1,Float.parseFloat(getNuevoValorPlan()));
                    prepStmt.setString(2,getIdKpiEdicion());
                    prepStmt.setString(3,getFechaEdicion());
                   
                    
                    this.numPlanesEditados = prepStmt.executeUpdate();
                    
                    if(this.numPlanesEditados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogPlanesPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrEdicion());
                        prepStmt.setString(2,getDesLog());
                        prepStmt.setString(3,"EDICION");
                        prepStmt.setString(4,getFechaEdicion());
                        prepStmt.setString(5,getIdKpiEdicion());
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

    public void setEditarMetasKpi(boolean editarMetasKpi) {
        this.editarMetasKpi = editarMetasKpi;
        
        this.numPlanesEditados = 0;
        this.msjError = "";
        
        if(this.editarMetasKpi){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarMetasKpi");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setFloat(1,Float.parseFloat(getNuevoValorPlan()));
                    prepStmt.setString(2,getIdKpiEdicion());
                    prepStmt.setString(3,getFechaEdicion());
                    
                    this.numPlanesEditados = prepStmt.executeUpdate();
                    
                    if(this.numPlanesEditados > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogPlanesPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrEdicion());
                        prepStmt.setString(2,getDesLog());
                        prepStmt.setString(3,"EDICION");
                        prepStmt.setString(4,getFechaEdicion());
                        prepStmt.setString(5,getIdKpiEdicion());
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

    public void setCodEventoEdicion(String codEventoEdicion) {
        this.codEventoEdicion = codEventoEdicion;
    }

    public String getCodEventoEdicion() {
        return codEventoEdicion;
    }

    public void setEquipoEdicion(String equipoEdicion) {
        this.equipoEdicion = equipoEdicion;
    }

    public String getEquipoEdicion() {
        return equipoEdicion;
    }

    public void setCodTipoEventoEdicion(String codTipoEventoEdicion) {
        this.codTipoEventoEdicion = codTipoEventoEdicion;
    }

    public String getCodTipoEventoEdicion() {
        return codTipoEventoEdicion;
    }

    public void setEditarEvento(boolean editarEvento) {
        this.editarEvento = editarEvento;
        
        this.numPlanesEditados = 0;
        this.msjError = "";
        
        if(this.editarEvento){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarEvento");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setFloat(1,Float.parseFloat(getNuevoValorPlan()));
                    prepStmt.setString(2,getCodEventoEdicion());
                    prepStmt.setString(3,getEquipoEdicion());
                    prepStmt.setString(4,getFechaEdicion());
                    prepStmt.setString(5,getCodTipoEventoEdicion());
                    
                    this.numPlanesEditados = prepStmt.executeUpdate();
                    
                    if(this.numPlanesEditados > 0){
                        cerrarCursor();
                        String auxDes = "Equipo: " + getEquipoEdicion() + ",";                        
                        auxDes += "Fecha: " + getFechaEdicion() + ",";
                        auxDes += "Tipo Evento: " + getCodTipoEventoEdicion() + ",";
                        auxDes += "Cod Evento: " + getCodEventoEdicion() + ",";
                        auxDes += "Duracion: " + getNuevoValorPlan();
                        consulta = conexion.getVariableEntorno("sql/insertarLogEventosPlantas");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setString(1,getUsrEdicion());
                        prepStmt.setString(2,auxDes);
                        prepStmt.setString(3,"EDICION");
                        prepStmt.setString(4,getFechaEdicion());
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

    public void setUsrEdicion(String usrEdicion) {
        this.usrEdicion = usrEdicion;
    }

    public String getUsrEdicion() {
        return usrEdicion;
    }

    public void setDesLog(String desLog) {
        this.desLog = desLog;
    }

    public String getDesLog() {
        return desLog;
    }
}
