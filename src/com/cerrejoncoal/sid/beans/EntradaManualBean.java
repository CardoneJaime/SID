package com.cerrejoncoal.sid.beans;

public class EntradaManualBean {
    private int codEntradaManual;
    private String tipo;
    private String justificacion;
    private String fecRegistro;
    private String usrRegistro;
    private int numDetalles;
    
    public EntradaManualBean() {
    }

    public void setCodEntradaManual(int codEntradaManual) {
        this.codEntradaManual = codEntradaManual;
    }

    public int getCodEntradaManual() {
        return codEntradaManual;
    }

    public void setJustificacion(String justificacion) {
        this.justificacion = justificacion;
    }

    public String getJustificacion() {
        return justificacion;
    }

    public void setFecRegistro(String fecRegistro) {
        this.fecRegistro = fecRegistro;
    }

    public String getFecRegistro() {
        return fecRegistro;
    }

    public void setUsrRegistro(String usrRegistro) {
        this.usrRegistro = usrRegistro;
    }

    public String getUsrRegistro() {
        return usrRegistro;
    }

    public void setNumDetalles(int numDetalles) {
        this.numDetalles = numDetalles;
    }

    public int getNumDetalles() {
        return numDetalles;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public String getTipo() {
        return tipo;
    }
}
