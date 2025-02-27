package com.cerrejoncoal.sid.beans;

public class DetalleEntradaManualBean {
    private long codDetalle;
    private int codEntradaManual;
    private int idKpi;
    private String desKpi;
    private double valorAnt;
    private double nuevoValor;

    public DetalleEntradaManualBean() {
    }

    public void setCodDetalle(long codDetalle) {
        this.codDetalle = codDetalle;
    }

    public long getCodDetalle() {
        return codDetalle;
    }

    public void setCodEntradaManual(int codEntradaManual) {
        this.codEntradaManual = codEntradaManual;
    }

    public int getCodEntradaManual() {
        return codEntradaManual;
    }

    public void setIdKpi(int idKpi) {
        this.idKpi = idKpi;
    }

    public int getIdKpi() {
        return idKpi;
    }

    public void setDesKpi(String desKpi) {
        this.desKpi = desKpi;
    }

    public String getDesKpi() {
        return desKpi;
    }

    public void setValorAnt(double valorAnt) {
        this.valorAnt = valorAnt;
    }

    public double getValorAnt() {
        return valorAnt;
    }

    public void setNuevoValor(double nuevoValor) {
        this.nuevoValor = nuevoValor;
    }

    public double getNuevoValor() {
        return nuevoValor;
    }
}
