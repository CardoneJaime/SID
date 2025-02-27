package com.cerrejoncoal.sid.beans;

public class EdicionEndosoBean {
    private int codEndoso;
    private String fecEndosoAnt;
    private String horaEndosoAnt;
    private String fecEndoso;
    private String horaEndoso;
    private int codJustificacion;
    private String desJustificacion;
    private String usrEdicion;
    private String fecEdicion;
    
    
    public EdicionEndosoBean() {
        super();
    }

    public void setCodEndoso(int codEndoso) {
        this.codEndoso = codEndoso;
    }

    public int getCodEndoso() {
        return codEndoso;
    }

    public void setFecEndosoAnt(String fecEndosoAnt) {
        this.fecEndosoAnt = fecEndosoAnt;
    }

    public String getFecEndosoAnt() {
        return fecEndosoAnt;
    }

    public void setHoraEndosoAnt(String horaEndosoAnt) {
        this.horaEndosoAnt = horaEndosoAnt;
    }

    public String getHoraEndosoAnt() {
        return horaEndosoAnt;
    }

    public void setFecEndoso(String fecEndoso) {
        this.fecEndoso = fecEndoso;
    }

    public String getFecEndoso() {
        return fecEndoso;
    }

    public void setHoraEndoso(String horaEndoso) {
        this.horaEndoso = horaEndoso;
    }

    public String getHoraEndoso() {
        return horaEndoso;
    }

    public void setCodJustificacion(int codJustificacion) {
        this.codJustificacion = codJustificacion;
    }

    public int getCodJustificacion() {
        return codJustificacion;
    }

    public void setDesJustificacion(String desJustificacion) {
        this.desJustificacion = desJustificacion;
    }

    public String getDesJustificacion() {
        return desJustificacion;
    }

    public void setUsrEdicion(String usrEdicion) {
        this.usrEdicion = usrEdicion;
    }

    public String getUsrEdicion() {
        return usrEdicion;
    }

    public void setFecEdicion(String fecEdicion) {
        this.fecEdicion = fecEdicion;
    }

    public String getFecEdicion() {
        return fecEdicion;
    }
}
