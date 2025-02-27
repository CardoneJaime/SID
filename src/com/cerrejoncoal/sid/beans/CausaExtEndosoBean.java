package com.cerrejoncoal.sid.beans;

public class CausaExtEndosoBean {
    private int codCausa;
    private String desCausa;
    private String indRespEndosador;
    
    public CausaExtEndosoBean() {
        
    }

    public void setCodCausa(int codCausa) {
        this.codCausa = codCausa;
    }

    public int getCodCausa() {
        return codCausa;
    }

    public void setDesCausa(String desCausa) {
        this.desCausa = desCausa;
    }

    public String getDesCausa() {
        return desCausa;
    }

    public void setIndRespEndosador(String indRespEndosador) {
        this.indRespEndosador = indRespEndosador;
    }

    public String getIndRespEndosador() {
        return indRespEndosador;
    }
}
