package com.cerrejoncoal.sid.beans;

public class ErrorBean {
    
    private String jobNom;
    private String fecha;
    private String eCode;
    private String eDesc;
    
    public ErrorBean() {
    }


    public void setJobNom(String jobNom) {
        this.jobNom = jobNom;
    }

    public String getJobNom() {
        return jobNom;
    }

    public void setFecha(String fecha) {
        this.fecha = fecha;
    }

    public String getFecha() {
        return fecha;
    }

    public void setECode(String eCode) {
        this.eCode = eCode;
    }

    public String getECode() {
        return eCode;
    }

    public void setEDesc(String eDesc) {
        this.eDesc = eDesc;
    }

    public String getEDesc() {
        return eDesc;
    }
}
