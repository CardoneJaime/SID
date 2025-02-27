package com.cerrejoncoal.sid.beans;

public class OpcionMenuBean {
    private int codOpcion;
    private int codOpcionSup;
    private String desOpcion1;
    private String desOpcion2;
    private String desOpcion3;
    private int codActividad;
    private String urlDestino;
    private int pos;
    private String activo;
    private String publico;
    
    public OpcionMenuBean() {
    }


    public void setCodOpcion(int codOpcion) {
        this.codOpcion = codOpcion;
    }

    public int getCodOpcion() {
        return codOpcion;
    }

    public void setCodOpcionSup(int codOpcionSup) {
        this.codOpcionSup = codOpcionSup;
    }

    public int getCodOpcionSup() {
        return codOpcionSup;
    }

    public void setDesOpcion1(String desOpcion1) {
        this.desOpcion1 = desOpcion1;
    }

    public String getDesOpcion1() {
        return desOpcion1;
    }

    public void setDesOpcion2(String desOpcion2) {
        this.desOpcion2 = desOpcion2;
    }

    public String getDesOpcion2() {
        return desOpcion2;
    }

    public void setDesOpcion3(String desOpcion3) {
        this.desOpcion3 = desOpcion3;
    }

    public String getDesOpcion3() {
        return desOpcion3;
    }

    public void setCodActividad(int codActividad) {
        this.codActividad = codActividad;
    }

    public int getCodActividad() {
        return codActividad;
    }

    public void setUrlDestino(String urlDestino) {
        this.urlDestino = urlDestino;
    }

    public String getUrlDestino() {
        return urlDestino;
    }

    public void setPos(int pos) {
        this.pos = pos;
    }

    public int getPos() {
        return pos;
    }

    public void setActivo(String activo) {
        this.activo = activo;
    }

    public String getActivo() {
        return activo;
    }

    public void setPublico(String publico) {
        this.publico = publico;
    }

    public String getPublico() {
        return publico;
    }
}

