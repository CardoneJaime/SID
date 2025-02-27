package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.KpiBean;
import com.cerrejoncoal.sid.beans.TrenBean;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.Statement;

import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarKpiTrenes {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private Vector kpisTrenes;
    private int numKpisConsultados;
    private Vector trenes;
    private int numTrenesConsultados;
    private boolean consultarAcumulados;
    
    private SortedMap[] diaDia;
    private String periodoDiaDia;
    private String yearDiaDia;
    private Result rsJstl;
    
    public ConsultarKpiTrenes() {
        setConsultarAcumulados(false);
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public Vector getKpisTrenes() {
        kpisTrenes = new Vector();
        Statement stmtAcum = null;
        this.numKpisConsultados = 0;
        ResultSet rsAcum = null;
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                if(isConsultarAcumulados()){
                    consulta = conexion.getVariableEntorno("sql/consultaKpisTrenesAcumulados");
                    stmtAcum = conexion.getStatement();
                    rsAcum = stmtAcum.executeQuery(consulta);
                    if(rsAcum!=null){
                        rsAcum.next();
                    }
                }
                
                consulta = conexion.getVariableEntorno("sql/consultaKpisTrenes");
                prepStmt = conexion.getPreparedStatement(consulta);
                 
                rs = prepStmt.executeQuery();

                KpiBean kpi = null;
                 
                if(rs.next()){
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_NRO_TRENES"));
                    kpi.setDesKpi(rs.getString("DES_KPI_NRO_TRENES"));
                    kpi.setUnd(rs.getString("UND_NRO_TRENES"));
                    kpi.setFormato(rs.getString("FMT_NRO_TRENES"));
                    kpi.setValor(rs.getDouble("NRO_TRENES"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_NRO_TRENES"));
                    kpi.setValorMax(rs.getDouble("MAX_NRO_TRNES"));
                    kpi.setValorMin(rs.getDouble("MIN_NRO_TRNES"));
                    kpi.setValorEndosadoDia(rs.getString("NRO_TRENES_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("NRO_TRENES_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("NRO_TRENES_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("NRO_TRENES_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("NRO_TRENES_ENDOSADO_YEAR"));
                    }
                    kpisTrenes.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_VAGONES"));
                    kpi.setDesKpi(rs.getString("DES_KPI_VAGONES"));
                    kpi.setUnd(rs.getString("UND_VAGONES"));
                    kpi.setFormato(rs.getString("FMT_VAGONES"));
                    kpi.setValor(rs.getDouble("VAGONES"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_VAGONES"));
                    kpi.setValorMax(rs.getDouble("MAX_VAGONES"));
                    kpi.setValorMin(rs.getDouble("MIN_VAGONES"));
                    kpi.setValorEndosadoDia(rs.getString("VAGONES_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("VAGONES_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("VAGONES_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("VAGONES_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("VAGONES_ENDOSADO_YEAR"));
                    }
                    kpisTrenes.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_CARBON_TRANS"));
                    kpi.setDesKpi(rs.getString("DES_KPI_CARBON_TRANS"));
                    kpi.setUnd(rs.getString("UND_CARBON_TRANS"));
                    kpi.setFormato(rs.getString("FMT_CARBON_TRANS"));
                    kpi.setValor(rs.getDouble("CARBON_TRANS"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_CARBON_TRANS"));
                    kpi.setValorMax(rs.getDouble("MAX_CARBON_TRANS"));
                    kpi.setValorMin(rs.getDouble("MIN_CARBON_TRANS"));
                    kpi.setValorEndosadoDia(rs.getString("CARBON_TRANS_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("CARBON_TRANS_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("CARBON_TRANS_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("CARBON_TRANS_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("CARBON_TRANS_ENDOSADO_YEAR"));
                    }
                    kpisTrenes.add(kpi);
                    
                    this.numKpisConsultados = kpisTrenes.size();
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            try {
                if (rsAcum != null) {
                    rsAcum.close();
                    rsAcum = null;
                }
                if (stmtAcum != null) {
                    stmtAcum.close();
                    stmtAcum = null;
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            cerrarCursor();
        }
               
        return kpisTrenes;
    }
   
    public Vector getTrenes() {
        trenes = new Vector();
        
        this.numTrenesConsultados = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaTrenes");
                prepStmt = conexion.getPreparedStatement(consulta);
                 
                rs = prepStmt.executeQuery();

                TrenBean tren = null; 
                while(rs.next()){
                    tren = new TrenBean();
                    tren.setCodTren(rs.getString("COD_TREN"));
                    tren.setVagones(rs.getInt("VAGONES"));
                    tren.setToneladas(rs.getInt("TONELADAS"));
                    tren.setIndSecuencia(rs.getString("IND_SECUENCIA"));
                    trenes.add(tren);
                }
                this.numTrenesConsultados = trenes.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return trenes;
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


    public int getNumTrenesConsultados() {
        return numTrenesConsultados;
    }

    public int getNumKpisConsultados() {
        return numKpisConsultados;
    }

    public void setConsultarAcumulados(boolean consultarAcumulados) {
        this.consultarAcumulados = consultarAcumulados;
    }

    public boolean isConsultarAcumulados() {
        return consultarAcumulados;
    }

    public SortedMap[] getDiaDia() {
        this.diaDia = null;
        this.numKpisConsultados = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                if(this.periodoDiaDia != null){
                    consulta = conexion.getVariableEntorno("sql/consultaKpisTrenesDiaDiaPeriodo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1, periodoDiaDia);
                    prepStmt.setString(2, periodoDiaDia);
                    prepStmt.setString(3, periodoDiaDia);
                    
                    rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                    diaDia = rsJstl.getRows();
                    if(diaDia != null){
                       numKpisConsultados = diaDia.length;
                    }
                    
                }else{
                    consulta = conexion.getVariableEntorno("sql/consultaKpisTrenesDiaDiaAnio");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1, yearDiaDia);
                    prepStmt.setString(2, yearDiaDia);
                    prepStmt.setString(3, yearDiaDia);
                    
                    rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                    diaDia = rsJstl.getRows();
                    if(diaDia != null){
                       numKpisConsultados = diaDia.length;
                    }
                }
                
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return diaDia;
    }

    public void setPeriodoDiaDia(String periodoDiaDia) {
        this.periodoDiaDia = periodoDiaDia;
    }

    public String getPeriodoDiaDia() {
        return periodoDiaDia;
    }

    public void setYearDiaDia(String yearDiaDia) {
        this.yearDiaDia = yearDiaDia;
    }

    public String getYearDiaDia() {
        return yearDiaDia;
    }
}
