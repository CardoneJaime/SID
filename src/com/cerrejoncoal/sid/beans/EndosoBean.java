package com.cerrejoncoal.sid.beans;

public class EndosoBean {
    
    private int codEndoso;
    private int codActividad;
    private String desActividad;
    private String fecKpi;
    private String comentarios;
    private String indValido;
    private String usrEndoso;
    private String fecEndoso;
    private String fecEndosoMmDdYyyy;
    private String HhEndoso;
    private String MinEndoso;
    
    public EndosoBean() {
    }


    public void setCodEndoso(int codEndoso) {
        this.codEndoso = codEndoso;
    }

    public int getCodEndoso() {
        return codEndoso;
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

    public void setFecKpi(String fecKpi) {
        this.fecKpi = fecKpi;
    }

    public String getFecKpi() {
        return fecKpi;
    }

    public void setComentarios(String comentarios) {
        this.comentarios = comentarios;
    }

    public String getComentarios() {
        return comentarios;
    }

    public void setIndValido(String indValido) {
        this.indValido = indValido;
    }

    public String getIndValido() {
        return indValido;
    }

    public void setUsrEndoso(String usrEndoso) {
        this.usrEndoso = usrEndoso;
    }

    public String getUsrEndoso() {
        return usrEndoso;
    }

    public void setFecEndoso(String fecEndoso) {
        this.fecEndoso = fecEndoso;
    }

    public String getFecEndoso() {
        return fecEndoso;
    }

    public void setFecEndosoMmDdYyyy(String fecEndosoMmDdYyyy) {
        this.fecEndosoMmDdYyyy = fecEndosoMmDdYyyy;
    }

    public String getFecEndosoMmDdYyyy() {
        return fecEndosoMmDdYyyy;
    }

    public void setHhEndoso(String HhEndoso) {
        this.HhEndoso = HhEndoso;
    }

    public String getHhEndoso() {
        return HhEndoso;
    }

    public void setMinEndoso(String MinEndoso) {
        this.MinEndoso = MinEndoso;
    }

    public String getMinEndoso() {
        return MinEndoso;
    }
}
