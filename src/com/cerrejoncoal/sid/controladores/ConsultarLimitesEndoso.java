package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.LimiteEndosoBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarLimitesEndoso {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private Vector limitesEndoso;
    private LimiteEndosoBean limiteEndoso;
    private int codActividadBusqueda;
    private int codLimiteBusqueda;
    private int numLimitesConsultados;
    
    public ConsultarLimitesEndoso() {
        setCondiciones("");
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }
    
    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public Vector getLimitesEndoso() {
        limitesEndoso = new Vector();
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaLimitesEndoso");
                prepStmt = conexion.getPreparedStatement(consulta+getCondiciones());
                 
                rs = prepStmt.executeQuery();
                LimiteEndosoBean limite = null;
                while(rs.next()){
                    limite = new LimiteEndosoBean();
                    limite.setCodLimiteEndoso(rs.getInt("COD_LIMITE_ENDOSO"));
                    limite.setCodActividad(rs.getInt("COD_ACTIVIDAD"));
                    limite.setDesActividad(rs.getString("DES_ACTIVIDAD"));
                    limite.setHoraLimite(rs.getString("HORA_LIMITE"));
                    limite.setUsrRegistro(rs.getString("USR_REGISTRO"));
                    limite.setFecRegistro(rs.getString("FEC_REGISTRO"));
                    limite.setMinRestantesHoy(rs.getInt("MIN_RESTANTES_HOY"));
                    limite.setHoraExtLimite(rs.getString("HORA_EXT_LIMITE"));
                    limite.setMinExtRestantesHoy(rs.getInt("MIN_EXT_RESTANTES_HOY"));
                    limite.setIndActExtLimite(rs.getString("IND_ACT_EXT_LIMITE"));
                    
                    limitesEndoso.add(limite);
                }
                this.numLimitesConsultados = limitesEndoso.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }
        finally{
           cerrarCursor();     
        }
        
        return limitesEndoso;
    }

    public LimiteEndosoBean getLimiteEndoso() {
        
        if(getCodActividadBusqueda() == 0){
            setCondiciones(" AND LIM.COD_LIMITE_ENDOSO = " + getCodLimiteBusqueda());
        }else{
            setCondiciones(" AND LIM.COD_ACTIVIDAD = " + getCodActividadBusqueda());    
        }
        
        
        getLimitesEndoso();
        
        if(limitesEndoso!=null){
            if(limitesEndoso.size()>0){
                limiteEndoso = (LimiteEndosoBean)limitesEndoso.get(0);
            }
        }
        return limiteEndoso;
    }

    public void cerrarCursor() {
        try {
            if (rs != null) {
                rs.close();
                rs = null;
            }
            if (prepStmt != null) {
                prepStmt.close();
                prepStmt = null;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void setCodActividadBusqueda(int codActividadBusqueda) {
        this.codActividadBusqueda = codActividadBusqueda;
    }

    public int getCodActividadBusqueda() {
        return codActividadBusqueda;
    }

    public void setCodLimiteBusqueda(int codLimiteBusqueda) {
        this.codLimiteBusqueda = codLimiteBusqueda;
    }

    public int getCodLimiteBusqueda() {
        return codLimiteBusqueda;
    }

    public int getNumLimitesConsultados() {
        return numLimitesConsultados;
    }
}
