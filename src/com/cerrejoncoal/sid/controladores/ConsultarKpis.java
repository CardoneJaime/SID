package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.KpiBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarKpis {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private Vector kpis;
    private int numKpisConsultados;
    private KpiBean kpi;
    private int idKpiBusqueda;
    
    public ConsultarKpis() {
        setCondiciones("");
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
    }

    public Vector getKpis() {
        
        this.kpis = new Vector();
        this.numKpisConsultados = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaKpis");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                
                rs = prepStmt.executeQuery();
                
                KpiBean kpi = null;
                while(rs.next()){
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI"));
                    kpi.setDesKpi(rs.getString("DES_KPI"));
                    kpi.setUnd(rs.getString("UND"));
                    kpi.setFormato(rs.getString("FORMATO"));
                    kpi.setValorMax(rs.getDouble("VALOR_MAX"));
                    kpi.setValorMin(rs.getDouble("VALOR_MIN"));
                    kpi.setIndValidacion(rs.getString("IND_VALIDACION"));
                    
                    this.kpis.add(kpi);
                }
                this.numKpisConsultados = this.kpis.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    
        return kpis;
    }

    public int getNumKpisConsultados() {
        return numKpisConsultados;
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

    public KpiBean getKpi() {
        
        setCondiciones(" WHERE ID_KPI = " + getIdKpiBusqueda());
        
        if(getKpis()!=null){
            if(this.kpis.size()>0){
                kpi = (KpiBean)this.kpis.get(0);
            }
        }
        
        return kpi;
    }

    public void setIdKpiBusqueda(int idKpiBusqueda) {
        this.idKpiBusqueda = idKpiBusqueda;
    }

    public int getIdKpiBusqueda() {
        return idKpiBusqueda;
    }
}
