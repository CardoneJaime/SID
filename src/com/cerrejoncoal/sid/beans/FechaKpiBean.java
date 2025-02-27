package com.cerrejoncoal.sid.beans;

public class FechaKpiBean {
    private String fechaKpi;
    private String periodoKpi;
    private int numrAno;
    private int numrMes;
    private String nomMes;
    private int nroDiasPeriodo;
    private int diaPeriodo;
    private String fechaTexto;
    private long diaIdDiaSk;
    private String fechaActual;
    private String horaActual;
    private String juevesSemana;
    
    public FechaKpiBean() {
    }


    public void setFechaKpi(String fechaKpi) {
        this.fechaKpi = fechaKpi;
    }

    public String getFechaKpi() {
        return fechaKpi;
    }

    public void setPeriodoKpi(String periodoKpi) {
        this.periodoKpi = periodoKpi;
    }

    public String getPeriodoKpi() {
        return periodoKpi;
    }

    public void setNumrAno(int numrAno) {
        this.numrAno = numrAno;
    }

    public int getNumrAno() {
        return numrAno;
    }

    public void setNumrMes(int numrMes) {
        this.numrMes = numrMes;
    }

    public int getNumrMes() {
        return numrMes;
    }

    public void setNomMes(String nomMes) {
        this.nomMes = nomMes;
    }

    public String getNomMes() {
        return nomMes;
    }

    public void setNroDiasPeriodo(int nroDiasPeriodo) {
        this.nroDiasPeriodo = nroDiasPeriodo;
    }

    public int getNroDiasPeriodo() {
        return nroDiasPeriodo;
    }

    public void setDiaPeriodo(int diaPeriodo) {
        this.diaPeriodo = diaPeriodo;
    }

    public int getDiaPeriodo() {
        return diaPeriodo;
    }

    public void setFechaTexto(String fechaTexto) {
        this.fechaTexto = fechaTexto;
    }

    public String getFechaTexto() {
        return fechaTexto;
    }

    public void setDiaIdDiaSk(long diaIdDiaSk) {
        this.diaIdDiaSk = diaIdDiaSk;
    }

    public long getDiaIdDiaSk() {
        return diaIdDiaSk;
    }

    public void setFechaActual(String fechaActual) {
        this.fechaActual = fechaActual;
    }

    public String getFechaActual() {
        return fechaActual;
    }

    public void setHoraActual(String horaActual) {
        this.horaActual = horaActual;
    }

    public String getHoraActual() {
        return horaActual;
    }

    public void setJuevesSemana(String juevesSemana) {
        this.juevesSemana = juevesSemana;
    }

    public String getJuevesSemana() {
        return juevesSemana;
    }
}
