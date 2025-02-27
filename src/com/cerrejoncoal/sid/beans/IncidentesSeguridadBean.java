package com.cerrejoncoal.sid.beans;

public class IncidentesSeguridadBean {
    private long codAccidente;
    private String fecCaso;
    private String desAccidente;
    private String nomLesionado;
    private String tipoLesion;
    private String deptoLesionado;
    private String superintLesionado;
    private String empresa;
    private int nroLesionados;
    
    public IncidentesSeguridadBean() {
    }

    public void setCodAccidente(long codAccidente) {
        this.codAccidente = codAccidente;
    }

    public long getCodAccidente() {
        return codAccidente;
    }

    public void setFecCaso(String fecCaso) {
        this.fecCaso = fecCaso;
    }

    public String getFecCaso() {
        return fecCaso;
    }

    public void setDesAccidente(String desAccidente) {
        this.desAccidente = desAccidente;
    }

    public String getDesAccidente() {
        return desAccidente;
    }

    public void setNomLesionado(String nomLesionado) {
        this.nomLesionado = nomLesionado;
    }

    public String getNomLesionado() {
        return nomLesionado;
    }

    public void setTipoLesion(String tipoLesion) {
        this.tipoLesion = tipoLesion;
    }

    public String getTipoLesion() {
        return tipoLesion;
    }

    public void setDeptoLesionado(String deptoLesionado) {
        this.deptoLesionado = deptoLesionado;
    }

    public String getDeptoLesionado() {
        return deptoLesionado;
    }

    public void setSuperintLesionado(String superintLesionado) {
        this.superintLesionado = superintLesionado;
    }

    public String getSuperintLesionado() {
        return superintLesionado;
    }

    public void setEmpresa(String empresa) {
        this.empresa = empresa;
    }

    public String getEmpresa() {
        return empresa;
    }

    public void setNroLesionados(int nroLesionados) {
        this.nroLesionados = nroLesionados;
    }

    public int getNroLesionados() {
        return nroLesionados;
    }
}
