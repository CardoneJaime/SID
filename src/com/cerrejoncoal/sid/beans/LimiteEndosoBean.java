package com.cerrejoncoal.sid.beans;

public class LimiteEndosoBean {
    private int codLimiteEndoso;
    private int codActividad;
    private String horaLimite;
    private String usrRegistro;
    private String fecRegistro;
    
    private String desActividad;
    private int minRestantesHoy;
    private String horaExtLimite;
    private int minExtRestantesHoy;
    private String indActExtLimite;
    
    public LimiteEndosoBean() {
    }


    public void setCodLimiteEndoso(int codLimiteEndoso) {
        this.codLimiteEndoso = codLimiteEndoso;
    }

    public int getCodLimiteEndoso() {
        return codLimiteEndoso;
    }

    public void setCodActividad(int codActividad) {
        this.codActividad = codActividad;
    }

    public int getCodActividad() {
        return codActividad;
    }

    public void setHoraLimite(String horaLimite) {
        this.horaLimite = horaLimite;
    }

    public String getHoraLimite() {
        return horaLimite;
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

    public void setDesActividad(String desActividad) {
        this.desActividad = desActividad;
    }

    public String getDesActividad() {
        return desActividad;
    }

    public void setMinRestantesHoy(int minRestantesHoy) {
        this.minRestantesHoy = minRestantesHoy;
    }

    public int getMinRestantesHoy() {
        return minRestantesHoy;
    }

    public void setHoraExtLimite(String horaExtLimite) {
        this.horaExtLimite = horaExtLimite;
    }

    public String getHoraExtLimite() {
        return horaExtLimite;
    }

    public void setMinExtRestantesHoy(int minExtRestantesHoy) {
        this.minExtRestantesHoy = minExtRestantesHoy;
    }

    public int getMinExtRestantesHoy() {
        return minExtRestantesHoy;
    }

    public void setIndActExtLimite(String indActExtLimite) {
        this.indActExtLimite = indActExtLimite;
    }

    public String getIndActExtLimite() {
        return indActExtLimite;
    }
}
