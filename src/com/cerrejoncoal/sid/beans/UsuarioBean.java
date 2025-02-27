package com.cerrejoncoal.sid.beans;

public class UsuarioBean {
    private String usuario;
    private String indActivo;
    private String usrRegistro;
    private String fecRegistro;
    private int numActividades;
    private int endososRealizados;
    private int codOpcionDefecto;
    private String desOpcionDefecto;
    private String urlOpcionDefecto;
    
    public UsuarioBean() {
    }

    public void setUsuario(String usuario) {
        this.usuario = usuario;
    }

    public String getUsuario() {
        return usuario;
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

    public void setNumActividades(int numActividades) {
        this.numActividades = numActividades;
    }

    public int getNumActividades() {
        return numActividades;
    }

    public void setEndososRealizados(int endososRealizados) {
        this.endososRealizados = endososRealizados;
    }

    public int getEndososRealizados() {
        return endososRealizados;
    }

    public void setCodOpcionDefecto(int codOpcionDefecto) {
        this.codOpcionDefecto = codOpcionDefecto;
    }

    public int getCodOpcionDefecto() {
        return codOpcionDefecto;
    }

    public void setDesOpcionDefecto(String desOpcionDefecto) {
        this.desOpcionDefecto = desOpcionDefecto;
    }

    public String getDesOpcionDefecto() {
        return desOpcionDefecto;
    }

    public void setUrlOpcionDefecto(String urlOpcionDefecto) {
        this.urlOpcionDefecto = urlOpcionDefecto;
    }

    public String getUrlOpcionDefecto() {
        return urlOpcionDefecto;
    }
}
