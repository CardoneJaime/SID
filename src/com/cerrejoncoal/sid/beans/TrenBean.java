package com.cerrejoncoal.sid.beans;

public class TrenBean {
    private String codTren;
    private int vagones;
    private float toneladas;
    private String indSecuencia;
    private String fecDescargue;
    
    public TrenBean() {
    }

    public void setCodTren(String codTren) {
        this.codTren = codTren;
    }

    public String getCodTren() {
        return codTren;
    }

    public void setVagones(int vagones) {
        this.vagones = vagones;
    }

    public int getVagones() {
        return vagones;
    }

    public void setToneladas(float toneladas) {
        this.toneladas = toneladas;
    }

    public float getToneladas() {
        return toneladas;
    }

    public void setIndSecuencia(String indSecuencia) {
        this.indSecuencia = indSecuencia;
    }

    public String getIndSecuencia() {
        return indSecuencia;
    }

    public void setFecDescargue(String fecDescargue) {
        this.fecDescargue = fecDescargue;
    }

    public String getFecDescargue() {
        return fecDescargue;
    }
}
