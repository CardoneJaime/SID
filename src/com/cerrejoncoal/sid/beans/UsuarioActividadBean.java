package com.cerrejoncoal.sid.beans;

public class UsuarioActividadBean {
    private String usuario;
    private int codActividad;
    private String desActividad;
    private String indActivo;
    private String usrRegistro;
    private String fecRegistro;
    
    public UsuarioActividadBean() {
    }

    public void setUsuario(String usuario) {
        this.usuario = usuario;
    }

    public String getUsuario() {
        return usuario;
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

    public void setIndActivo(String indActivo) {
        this.indActivo = indActivo;
    }

    public String getIndActivo() {
        return indActivo;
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
}
