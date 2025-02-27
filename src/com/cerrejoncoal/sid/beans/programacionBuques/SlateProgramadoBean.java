package com.cerrejoncoal.sid.beans.programacionBuques;

public class SlateProgramadoBean {
    
    private String codSlate;
    private String numSlate;
    private int rataCargue;
    private String fechaIniCarguePlan;
    private String horaIniCarguePlan;
    private String estado;
    private int ordenCargue;
    private String tipoCarbon;
    private String nombreBuque;
    private int anoSlate;
    private long tonsSolicitadas;
    private String fechaFin;
    private String fechaSalida;
    private String fechaIngreso;
    private String fechaLlegada;
    private String clienteEmbarque;
    private String producto;
    private String usrDigitador;
    
    public SlateProgramadoBean() {
    }

    public void setCodSlate(String codSlate) {
        this.codSlate = codSlate;
    }

    public String getCodSlate() {
        return codSlate;
    }

    public void setNumSlate(String numSlate) {
        this.numSlate = numSlate;
    }

    public String getNumSlate() {
        return numSlate;
    }

    public void setRataCargue(int rataCargue) {
        this.rataCargue = rataCargue;
    }

    public int getRataCargue() {
        return rataCargue;
    }

    public void setFechaIniCarguePlan(String fechaIniCarguePlan) {
        this.fechaIniCarguePlan = fechaIniCarguePlan;
    }

    public String getFechaIniCarguePlan() {
        return fechaIniCarguePlan;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getEstado() {
        return estado;
    }

    public void setOrdenCargue(int ordenCargue) {
        this.ordenCargue = ordenCargue;
    }

    public int getOrdenCargue() {
        return ordenCargue;
    }

    public void setTipoCarbon(String tipoCarbon) {
        this.tipoCarbon = tipoCarbon;
    }

    public String getTipoCarbon() {
        return tipoCarbon;
    }

    public void setNombreBuque(String nombreBuque) {
        this.nombreBuque = nombreBuque;
    }

    public String getNombreBuque() {
        return nombreBuque;
    }

    public void setAnoSlate(int anoSlate) {
        this.anoSlate = anoSlate;
    }

    public int getAnoSlate() {
        return anoSlate;
    }

    public void setTonsSolicitadas(long tonsSolicitadas) {
        this.tonsSolicitadas = tonsSolicitadas;
    }

    public long getTonsSolicitadas() {
        return tonsSolicitadas;
    }

    public void setFechaFin(String fechaFin) {
        this.fechaFin = fechaFin;
    }

    public String getFechaFin() {
        return fechaFin;
    }

    public void setFechaSalida(String fechaSalida) {
        this.fechaSalida = fechaSalida;
    }

    public String getFechaSalida() {
        return fechaSalida;
    }

    public void setFechaLlegada(String fechaLlegada) {
        this.fechaLlegada = fechaLlegada;
    }

    public String getFechaLlegada() {
        return fechaLlegada;
    }

    public void setClienteEmbarque(String clienteEmbarque) {
        this.clienteEmbarque = clienteEmbarque;
    }

    public String getClienteEmbarque() {
        return clienteEmbarque;
    }

    public void setProducto(String producto) {
        this.producto = producto;
    }

    public String getProducto() {
        return producto;
    }

    public void setFechaIngreso(String fechaIngreso) {
        this.fechaIngreso = fechaIngreso;
    }

    public String getFechaIngreso() {
        return fechaIngreso;
    }

    public void setHoraIniCarguePlan(String horaIniCarguePlan) {
        this.horaIniCarguePlan = horaIniCarguePlan;
    }

    public String getHoraIniCarguePlan() {
        return horaIniCarguePlan;
    }

    public void setUsrDigitador(String usrDigitador) {
        this.usrDigitador = usrDigitador;
    }

    public String getUsrDigitador() {
        return usrDigitador;
    }
}
