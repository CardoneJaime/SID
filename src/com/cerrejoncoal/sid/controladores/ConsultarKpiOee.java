package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.KpiBean;

import com.cerrejoncoal.sid.db.Conexion;

import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarKpiOee {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private Vector kpisOee;
    private int numKpisConsultados;
    private boolean consultarAcumulados;
    
    private SortedMap[] diaDia;
    private String periodoDiaDia;
    private String yearDiaDia;
    private Result rsJstl;
    
    public ConsultarKpiOee() {
        setConsultarAcumulados(false);
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public Vector getKpisOee() {
        this.kpisOee = new Vector();
        this.numKpisConsultados = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaKpisOee");
                prepStmt = conexion.getPreparedStatement(consulta);
                rs = prepStmt.executeQuery();
                KpiBean kpi = null;
                
                while(rs.next()){
                    kpi = new KpiBean();
                    
                    kpi.setIdKpi(rs.getInt("ID_KPI_CUMPL_PROD_DIA"));
                    kpi.setIdKpiMes(rs.getString("ID_KPI_CUMPL_PROD_MES"));
                    kpi.setIdKpiYear(rs.getString("ID_KPI_CUMPL_PROD_ANIO"));
                    
                    kpi.setDesKpi(rs.getString("DES_KPI_CUMPL_PROD_DIA"));
                    kpi.setDesKpiMes(rs.getString("DES_KPI_CUMPL_PROD_MES"));
                    kpi.setDesKpiYear(rs.getString("DES_KPI_CUMPL_PROD_ANIO"));
                    
                    kpi.setUnd(rs.getString("UND_CUMPL_PROD"));
                    kpi.setFormato(rs.getString("FMT_CUMPL_PROD"));
                    kpi.setValor(rs.getDouble("CUMPL_PROD_DIA"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_CUMPL_PROD"));
                    kpi.setValorMax(rs.getDouble("MAX_CUMPL_PROD"));
                    kpi.setValorMin(rs.getDouble("MIN_CUMPL_PROD"));
                    kpi.setValorMes(rs.getDouble("CUMPL_PROD_MES"));
                    kpi.setValorYear(rs.getDouble("CUMPL_PROD_ANIO"));
                    kpi.setValorEndosadoDia(rs.getString("CUMPL_PROD_DIA_ENDOSADO"));
                    kpi.setValorEndosadoMes(rs.getString("CUMPL_PROD_MES_ENDOSADO"));
                    kpi.setValorEndosadoYear(rs.getString("CUMPL_PROD_ANIO_ENDOSADO"));
                    kpi.setValorInfoAdicional(rs.getString("FLOTA"));
                    kpi.setIdKpi2(rs.getString("FLOTA"));
                    kpisOee.add(kpi);
                }
                rs.close();
                prepStmt.close();
                
                prepStmt = conexion.getPreparedStatement(consulta);
                rs = prepStmt.executeQuery();
                
                while(rs.next()){
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_OEE_DIA"));
                    kpi.setIdKpiMes(rs.getString("ID_KPI_OEE_MES"));
                    kpi.setIdKpiYear(rs.getString("ID_KPI_OEE_ANIO"));
                    
                    kpi.setDesKpi(rs.getString("DES_KPI_OEE_DIA"));
                    kpi.setDesKpiMes(rs.getString("DES_KPI_OEE_MES"));
                    kpi.setDesKpiYear(rs.getString("DES_KPI_OEE_ANIO"));
                    
                    kpi.setUnd(rs.getString("UND_OEE"));
                    kpi.setFormato(rs.getString("FMT_OEE"));
                    kpi.setValor(rs.getDouble("OEE_DIA"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_OEE"));
                    kpi.setValorMax(rs.getDouble("MAX_OEE"));
                    kpi.setValorMin(rs.getDouble("MIN_OEE"));
                    kpi.setValorMes(rs.getDouble("OEE_MES"));
                    kpi.setValorYear(rs.getDouble("OEE_ANIO"));
                    kpi.setValorEndosadoDia(rs.getString("OEE_DIA_ENDOSADO"));
                    kpi.setValorEndosadoMes(rs.getString("OEE_MES_ENDOSADO"));
                    kpi.setValorEndosadoYear(rs.getString("OEE_ANIO_ENDOSADO"));
                    kpi.setValorInfoAdicional(rs.getString("FLOTA"));
                    kpi.setIdKpi2(rs.getString("FLOTA"));
                    kpisOee.add(kpi);
                }
                
                cerrarCursor();
                this.numKpisConsultados = kpisOee.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();        
        }
        
        return kpisOee;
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
                    consulta = conexion.getVariableEntorno("sql/consultaKpisOeeDiaDiaPeriodo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1, periodoDiaDia);
                    
                    rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                    diaDia = rsJstl.getRows();
                    if(diaDia != null){
                       numKpisConsultados = diaDia.length;
                    }
                    
                }else{
                    consulta = conexion.getVariableEntorno("sql/consultaKpisOeeDiaDiaAnio");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1, yearDiaDia);
                    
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


