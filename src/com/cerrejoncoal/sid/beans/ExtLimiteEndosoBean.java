package com.cerrejoncoal.sid.beans;

public class ExtLimiteEndosoBean {
    
    private int codExtension;
    private int codLimiteEndoso;
    private String fechaKpi;
    private String horaExtLimite;
    private String justificacion;
    private String usrRegistro;
    private String fecRegistro;
    private int codCausa;
    
    public ExtLimiteEndosoBean() {
    }

    public void setCodExtension(int codExtension) {
        this.codExtension = codExtension;
    }

    public int getCodExtension() {
        return codExtension;
    }

    public void setCodLimiteEndoso(int codLimiteEndoso) {
        this.codLimiteEndoso = codLimiteEndoso;
    }

    public int getCodLimiteEndoso() {
        return codLimiteEndoso;
    }

    public void setFechaKpi(String fechaKpi) {
        this.fechaKpi = fechaKpi;
    }

    public String getFechaKpi() {
        return fechaKpi;
    }

    public void setHoraExtLimite(String horaExtLimite) {
        this.horaExtLimite = horaExtLimite;
    }

    public String getHoraExtLimite() {
        return horaExtLimite;
    }

    public void setJustificacion(String justificacion) {
        this.justificacion = justificacion;
    }

    public String getJustificacion() {
        return justificacion;
    }

    public void setUsrRegistro(String usrRegistro) {
        this.usrRegistro = usrRegistro;
    }

    public String getUsrRegistro() {
        return usrRegistro;
    }

    public void setFecRegistro(String fecRegistro) {
        this.fecRegistro = fecRegistro;
    }

    public String getFecRegistro() {
        return fecRegistro;
    }

    public void setCodCausa(int codCausa) {
        this.codCausa = codCausa;
    }

    public int getCodCausa() {
        return codCausa;
    }
}
