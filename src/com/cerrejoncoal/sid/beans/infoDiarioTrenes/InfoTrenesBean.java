package com.cerrejoncoal.sid.beans.infoDiarioTrenes;

public class InfoTrenesBean {
    
    private int trenesDespachados;
    
    //Trenes de Carbon
    private int consecutivo;
    private int vagonesViejos;
    private int vagonesNuevos;
    private int trenPromedio;
    private long tonsTransportadas;
    
    //Trenes de suministro    
    private int diesel;
    private int agua;
    private int nitrato;
    private int micias;
    private int totalTons;
    private long aguaTransportada;
    private long dieselTransportado;
    private int otros;
    
    public InfoTrenesBean() {
    }

    public void setTrenesDespachados(int trenesDespachados) {
        this.trenesDespachados = trenesDespachados;
    }

    public int getTrenesDespachados() {
        return trenesDespachados;
    }

    public void setConsecutivo(int consecutivo) {
        this.consecutivo = consecutivo;
    }

    public int getConsecutivo() {
        return consecutivo;
    }

    public void setVagonesViejos(int vagonesViejos) {
        this.vagonesViejos = vagonesViejos;
    }

    public int getVagonesViejos() {
        return vagonesViejos;
    }

    public void setVagonesNuevos(int vagonesNuevos) {
        this.vagonesNuevos = vagonesNuevos;
    }

    public int getVagonesNuevos() {
        return vagonesNuevos;
    }

    public void setTrenPromedio(int trenPromedio) {
        this.trenPromedio = trenPromedio;
    }

    public int getTrenPromedio() {
        return trenPromedio;
    }

    public void setTonsTransportadas(long tonsTransportadas) {
        this.tonsTransportadas = tonsTransportadas;
    }

    public long getTonsTransportadas() {
        return tonsTransportadas;
    }

    public void setDiesel(int diesel) {
        this.diesel = diesel;
    }

    public int getDiesel() {
        return diesel;
    }

    public void setAgua(int agua) {
        this.agua = agua;
    }

    public int getAgua() {
        return agua;
    }

    public void setNitrato(int nitrato) {
        this.nitrato = nitrato;
    }

    public int getNitrato() {
        return nitrato;
    }

    public void setMicias(int micias) {
        this.micias = micias;
    }

    public int getMicias() {
        return micias;
    }

    public void setTotalTons(int totalTons) {
        this.totalTons = totalTons;
    }

    public int getTotalTons() {
        return totalTons;
    }

    public void setAguaTransportada(long aguaTransportada) {
        this.aguaTransportada = aguaTransportada;
    }

    public long getAguaTransportada() {
        return aguaTransportada;
    }

    public void setDieselTransportado(long dieselTransportado) {
        this.dieselTransportado = dieselTransportado;
    }

    public long getDieselTransportado() {
        return dieselTransportado;
    }

    public void setOtros(int otros) {
        this.otros = otros;
    }

    public int getOtros() {
        return otros;
    }
}
