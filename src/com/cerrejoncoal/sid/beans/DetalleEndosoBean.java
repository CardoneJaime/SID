package com.cerrejoncoal.sid.beans;

public class DetalleEndosoBean {
    
    private int idKpi;
    private int codEndoso;
    private String idKpi2;
    private String desKpi;
    private double valorKpi;
    private String und;
    private String formato;
    private double valorMes;
    private double valorYear;
    
    private String valorCorregido;
    private String fecCorreccion;
    private String usrCorreccion;
    private String comCorreccion;
    
    public DetalleEndosoBean() {
    }

    public void setIdKpi(int idKpi) {
        this.idKpi = idKpi;
    }

    public int getIdKpi() {
        return idKpi;
    }

    public void setCodEndoso(int codEndoso) {
        this.codEndoso = codEndoso;
    }

    public int getCodEndoso() {
        return codEndoso;
    }

    public void setDesKpi(String desKpi) {
        this.desKpi = desKpi;
    }

    public String getDesKpi() {
        return desKpi;
    }

    public void setValorKpi(double valorKpi) {
        this.valorKpi = valorKpi;
    }

    public double getValorKpi() {
        return valorKpi;
    }

    public void setUnd(String und) {
        this.und = und;
    }

    public String getUnd() {
        return und;
    }

    public void setFormato(String formato) {
        this.formato = formato;
    }

    public String getFormato() {
        return formato;
    }

    public void setValorMes(double valorMes) {
        this.valorMes = valorMes;
    }

    public double getValorMes() {
        return valorMes;
    }

    public void setValorYear(double valorYear) {
        this.valorYear = valorYear;
    }

    public double getValorYear() {
        return valorYear;
    }

    public void setValorCorregido(String valorCorregido) {
        this.valorCorregido = valorCorregido;
    }

    public String getValorCorregido() {
        return valorCorregido;
    }

    public void setFecCorreccion(String fecCorreccion) {
        this.fecCorreccion = fecCorreccion;
    }

    public String getFecCorreccion() {
        return fecCorreccion;
    }

    public void setUsrCorreccion(String usrCorreccion) {
        this.usrCorreccion = usrCorreccion;
    }

    public String getUsrCorreccion() {
        return usrCorreccion;
    }

    public void setComCorreccion(String comCorreccion) {
        this.comCorreccion = comCorreccion;
    }

    public String getComCorreccion() {
        return comCorreccion;
    }

    public void setIdKpi2(String idKpi2) {
        this.idKpi2 = idKpi2;
    }

    public String getIdKpi2() {
        return idKpi2;
    }
}
