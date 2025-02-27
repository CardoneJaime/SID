package com.cerrejoncoal.sid.beans.programacionBuques;

public class CalidadBean {
    private String calidad;
    private String rangoBtu;
    private long toneladas;
    private String tipo;
    private String fecha;
    
    public CalidadBean() {
    }

    public void setCalidad(String calidad) {
        this.calidad = calidad;
    }

    public String getCalidad() {
        return calidad;
    }

    public void setRangoBtu(String ragoBtu) {
        this.rangoBtu = ragoBtu;
    }

    public String getRangoBtu() {
        return rangoBtu;
    }

    public void setToneladas(long toneladas) {
        this.toneladas = toneladas;
    }

    public long getToneladas() {
        return toneladas;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public String getTipo() {
        return tipo;
    }

    public void setFecha(String fecha) {
        this.fecha = fecha;
    }

    public String getFecha() {
        return fecha;
    }
}
