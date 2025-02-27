package com.cerrejoncoal.sid.beans;

public class DBLinkBean {
    private String nomDBLink;
    private String desDBLink;
    private String tablaTest;
    private boolean validado;
    private String errorValidacion;
    
    public DBLinkBean() {
    }

    public void setNomDBLink(String nomDBLink) {
        this.nomDBLink = nomDBLink;
    }

    public String getNomDBLink() {
        return nomDBLink;
    }

    public void setDesDBLink(String desDBLink) {
        this.desDBLink = desDBLink;
    }

    public String getDesDBLink() {
        return desDBLink;
    }

    public void setValidado(boolean validado) {
        this.validado = validado;
    }

    public boolean isValidado() {
        return validado;
    }

    public void setErrorValidacion(String errorValidacion) {
        this.errorValidacion = errorValidacion;
    }

    public String getErrorValidacion() {
        return errorValidacion;
    }

    public void setTablaTest(String tablaTest) {
        this.tablaTest = tablaTest;
    }

    public String getTablaTest() {
        return tablaTest;
    }
}
