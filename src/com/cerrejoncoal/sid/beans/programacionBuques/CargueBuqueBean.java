package com.cerrejoncoal.sid.beans.programacionBuques;

public class CargueBuqueBean {
    private String codSlate;
    private String nroSlate;
    private String nombreBuque;
    private long tonsSolicitadas;
    private String clientesEmbarque;
    private String tipoCarbonInfodia;
    private String estadoInfodia;
    private String tipoCarbon;
    private String estado;
    private String fechaLlegadaBuque;
    private String fechaInicioCargue;
    private String fechaFinalCargue;
    private String fechaSalidaBuque;
    private long tonsAbordo;
    private long tonsCargadasDia;
    private long tonsArqueoFinal;
    private int rataExportacion;
    private String cvObjetivo;
    private String cvReal;
    private String fechaIngreso;
    private String eventos;
    
    public CargueBuqueBean() {
    }

    public void setCodSlate(String codSlate) {
        this.codSlate = codSlate;
    }

    public String getCodSlate() {
        return codSlate;
    }

    public void setNombreBuque(String nombreBuque) {
        this.nombreBuque = nombreBuque;
    }

    public String getNombreBuque() {
        return nombreBuque;
    }

    public void setTonsSolicitadas(long tonsSolicitadas) {
        this.tonsSolicitadas = tonsSolicitadas;
    }

    public long getTonsSolicitadas() {
        return tonsSolicitadas;
    }

    public void setClientesEmbarque(String clientesEmbarque) {
        this.clientesEmbarque = clientesEmbarque;
    }

    public String getClientesEmbarque() {
        return clientesEmbarque;
    }

    public void setTipoCarbon(String tipoCarbon) {
        this.tipoCarbon = tipoCarbon;
    }

    public String getTipoCarbon() {
        return tipoCarbon;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getEstado() {
        return estado;
    }

    public void setFechaLlegadaBuque(String fechaLlegadaBuque) {
        this.fechaLlegadaBuque = fechaLlegadaBuque;
    }

    public String getFechaLlegadaBuque() {
        return fechaLlegadaBuque;
    }

    public void setFechaInicioCargue(String fechaInicioCargue) {
        this.fechaInicioCargue = fechaInicioCargue;
    }

    public String getFechaInicioCargue() {
        return fechaInicioCargue;
    }

    public void setFechaFinalCargue(String fechaFinalCargue) {
        this.fechaFinalCargue = fechaFinalCargue;
    }

    public String getFechaFinalCargue() {
        return fechaFinalCargue;
    }

    public void setFechaSalidaBuque(String fechaSalidaBuque) {
        this.fechaSalidaBuque = fechaSalidaBuque;
    }

    public String getFechaSalidaBuque() {
        return fechaSalidaBuque;
    }

    public void setTonsAbordo(long tonsAbordo) {
        this.tonsAbordo = tonsAbordo;
    }

    public long getTonsAbordo() {
        return tonsAbordo;
    }

    public void setTonsCargadasDia(long tonsCargadasDia) {
        this.tonsCargadasDia = tonsCargadasDia;
    }

    public long getTonsCargadasDia() {
        return tonsCargadasDia;
    }

    public void setTonsArqueoFinal(long tonsArqueoFinal) {
        this.tonsArqueoFinal = tonsArqueoFinal;
    }

    public long getTonsArqueoFinal() {
        return tonsArqueoFinal;
    }
    
    public void setRataExportacion(int rataExportacion) {
        this.rataExportacion = rataExportacion;
    }

    public int getRataExportacion() {
        return rataExportacion;
    }

    public void setTipoCarbonInfodia(String tipoCarbonInfodia) {
        this.tipoCarbonInfodia = tipoCarbonInfodia;
    }

    public String getTipoCarbonInfodia() {
        return tipoCarbonInfodia;
    }

    public void setEstadoInfodia(String estadoInfodia) {
        this.estadoInfodia = estadoInfodia;
    }

    public String getEstadoInfodia() {
        return estadoInfodia;
    }

    public void setCvObjetivo(String cvObjetivo) {
        this.cvObjetivo = cvObjetivo;
    }

    public String getCvObjetivo() {
        return cvObjetivo;
    }

    public void setCvReal(String cvReal) {
        this.cvReal = cvReal;
    }

    public String getCvReal() {
        return cvReal;
    }

    public void setFechaIngreso(String fechaIngreso) {
        this.fechaIngreso = fechaIngreso;
    }

    public String getFechaIngreso() {
        return fechaIngreso;
    }

    public void setNroSlate(String nroSlate) {
        this.nroSlate = nroSlate;
    }

    public String getNroSlate() {
        return nroSlate;
    }

    public void setEventos(String eventos) {
        if(eventos != null){
            eventos = eventos.replace("[br]","\n");
        }
        this.eventos = eventos;
    }

    public String getEventos() {
        return eventos;
    }

}
