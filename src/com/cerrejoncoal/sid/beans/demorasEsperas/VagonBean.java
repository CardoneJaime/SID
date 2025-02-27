package com.cerrejoncoal.sid.beans.demorasEsperas;

public class VagonBean {
    private String codVagon;
    private String fechaEvento;
    private String codEquipo;
    private String codEvento;
    private int nroVagon;
    private String usrDigitador;
    private String fecDigitacion;
    private String comentarios;
    
    public VagonBean() {
        super();
    }

    public void setFechaEvento(String fechaEvento) {
        this.fechaEvento = fechaEvento;
    }

    public String getFechaEvento() {
        return fechaEvento;
    }

    public void setCodEquipo(String codEquipo) {
        this.codEquipo = codEquipo;
    }

    public String getCodEquipo() {
        return codEquipo;
    }

    public void setNroVagon(int nroVagon) {
        this.nroVagon = nroVagon;
    }

    public int getNroVagon() {
        return nroVagon;
    }

    public void setUsrDigitador(String usrDigitador) {
        this.usrDigitador = usrDigitador;
    }

    public String getUsrDigitador() {
        return usrDigitador;
    }

    public void setFecDigitacion(String fecDigitacion) {
        this.fecDigitacion = fecDigitacion;
    }

    public String getFecDigitacion() {
        return fecDigitacion;
    }

    public void setComentarios(String comentarios) {
        this.comentarios = comentarios;
    }

    public String getComentarios() {
        return comentarios;
    }

    public void setCodEvento(String codEvento) {
        this.codEvento = codEvento;
    }

    public String getCodEvento() {
        return codEvento;
    }

    public void setCodVagon(String codVagon) {
        this.codVagon = codVagon;
    }

    public String getCodVagon() {
        return codVagon;
    }
}
