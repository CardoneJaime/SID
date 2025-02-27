package com.cerrejoncoal.sid.beans;

public class JobActividadBean {
    private String idJob;
    private String nombreJob;
    private int codActividad;
    private String desActividad;
    private String dbJob;
    private String ultEjecucion;
    private String sigEjecucion;
    private String estado;
    private int fallos;
    
    public JobActividadBean() {
    }

    public void setNombreJob(String nombreJob) {
        this.nombreJob = nombreJob;
    }

    public String getNombreJob() {
        return nombreJob;
    }

    public void setCodActividad(int codActividad) {
        this.codActividad = codActividad;
    }

    public int getCodActividad() {
        return codActividad;
    }

    public void setDesActividad(String desActividad) {
        this.desActividad = desActividad;
    }

    public String getDesActividad() {
        return desActividad;
    }

    public void setDbJob(String dbJob) {
        this.dbJob = dbJob;
    }

    public String getDbJob() {
        return dbJob;
    }

    public void setUltEjecucion(String ultEjecucion) {
        this.ultEjecucion = ultEjecucion;
    }

    public String getUltEjecucion() {
        return ultEjecucion;
    }

    public void setSigEjecucion(String sigEjecucion) {
        this.sigEjecucion = sigEjecucion;
    }

    public String getSigEjecucion() {
        return sigEjecucion;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getEstado() {
        return estado;
    }

    public void setFallos(int fallos) {
        this.fallos = fallos;
    }

    public int getFallos() {
        return fallos;
    }

    public void setIdJob(String idJob) {
        this.idJob = idJob;
    }

    public String getIdJob() {
        return idJob;
    }
}
