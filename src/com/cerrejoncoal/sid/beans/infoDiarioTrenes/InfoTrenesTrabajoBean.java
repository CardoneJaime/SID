package com.cerrejoncoal.sid.beans.infoDiarioTrenes;

public class InfoTrenesTrabajoBean {
    private String fecSalida;
    private String balasto;
    private String trenes;
    private String otros;
    private String diesel;
    private String aguaComunidad;
    
    public InfoTrenesTrabajoBean() {
    }

    public void setFecSalida(String fecSalida) {
        this.fecSalida = fecSalida;
    }

    public String getFecSalida() {
        return fecSalida;
    }

    public void setBalasto(String balasto) {
        this.balasto = balasto;
    }

    public String getBalasto() {
        return balasto;
    }

    public void setTrenes(String trenes) {
        this.trenes = trenes;
    }

    public String getTrenes() {
        return trenes;
    }

    public void setOtros(String otros) {
        this.otros = otros;
    }

    public String getOtros() {
        return otros;
    }

    public void setDiesel(String diesel) {
        this.diesel = diesel;
    }

    public String getDiesel() {
        return diesel;
    }

    public void setAguaComunidad(String aguaComunidad) {
        this.aguaComunidad = aguaComunidad;
    }

    public String getAguaComunidad() {
        return aguaComunidad;
    }
}
