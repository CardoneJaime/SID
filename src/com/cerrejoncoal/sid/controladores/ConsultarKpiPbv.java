package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.KpiBean;

import com.cerrejoncoal.sid.beans.TrenBean;

import com.cerrejoncoal.sid.db.Conexion;


import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarKpiPbv {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private Vector kpisPbv;
    private int numKpisConsultados;
    private TrenBean ultimoTrenDescargado;
    private double trenTransito;
    private long auxTons;
    private String auxTren;
    private String auxFechaDescargue;
    private boolean consultarAcumulados;
    
    private SortedMap[] diaDia;
    private String periodoDiaDia;
    private String yearDiaDia;
    private Result rsJstl;
    
    public ConsultarKpiPbv() {
        setConsultarAcumulados(false);
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public Vector getKpisPbv() {
        this.kpisPbv = new Vector();
        this.numKpisConsultados = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaKpisPbv");
                prepStmt = conexion.getPreparedStatement(consulta);
                rs = prepStmt.executeQuery();
                KpiBean kpi = null;
                 
                if(rs.next()){
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_VAG_RECIBIDOS"));
                    kpi.setDesKpi(rs.getString("DES_KPI_VAG_RECIBIDOS"));
                    kpi.setUnd(rs.getString("UND_VAG_RECIBIDOS"));
                    kpi.setFormato(rs.getString("FMT_VAG_RECIBIDOS"));
                    kpi.setValor(rs.getDouble("VAG_RECIBIDOS"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_VAG_RECIBIDOS"));
                    kpi.setValorMax(rs.getDouble("MAX_VAG_RECIBIDOS"));
                    kpi.setValorMin(rs.getDouble("MIN_VAG_RECIBIDOS"));
                    kpi.setValorEndosadoDia(rs.getString("VAG_RECIBIDOS_ENDOSADO"));
                    
                    kpisPbv.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_CAR_RECIBIDO"));
                    kpi.setIdKpiMes(rs.getString("ID_KPI_CAR_RECIBIDO_MES"));
                    kpi.setIdKpiYear(rs.getString("ID_KPI_CAR_RECIBIDO_ANIO"));
                    kpi.setDesKpi(rs.getString("DES_KPI_CAR_RECIBIDO"));
                    kpi.setDesKpiMes(rs.getString("DES_KPI_CAR_RECIBIDO_MES"));
                    kpi.setDesKpiYear(rs.getString("DES_KPI_CAR_RECIBIDO_ANIO"));
                    kpi.setUnd(rs.getString("UND_CAR_RECIBIDO"));
                    kpi.setFormato(rs.getString("FMT_CAR_RECIBIDO"));
                    kpi.setValor(rs.getDouble("CAR_RECIBIDO"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_CAR_RECIBIDO"));
                    kpi.setValorMax(rs.getDouble("MAX_CAR_RECIBIDO"));
                    kpi.setValorMin(rs.getDouble("MIN_CAR_RECIBIDO"));
                    kpi.setValorMes(rs.getDouble("CAR_RECIBIDO_MES"));
                    kpi.setValorYear(rs.getDouble("CAR_RECIBIDO_ANIO"));
                    kpi.setValorEndosadoDia(rs.getString("CAR_RECIBIDO_ENDOSADO"));
                    kpi.setValorEndosadoMes(rs.getString("CAR_RECIBIDO_MES_ENDOSADO"));
                    kpi.setValorEndosadoYear(rs.getString("CAR_RECIBIDO_YEAR_ENDOSADO"));
                    
                    kpisPbv.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_TONS_CARGADAS"));
                    kpi.setIdKpiMes(rs.getString("ID_KPI_TONS_CARGADAS_MES"));
                    kpi.setIdKpiYear(rs.getString("ID_KPI_TONS_CARGADAS_ANIO"));
                    kpi.setDesKpi(rs.getString("DES_KPI_TONS_CARGADAS"));
                    kpi.setDesKpiMes(rs.getString("DES_KPI_TONS_CARGADAS_MES"));
                    kpi.setDesKpiYear(rs.getString("DES_KPI_TONS_CARGADAS_ANIO"));
                    kpi.setUnd(rs.getString("UND_TONS_CARGADAS"));
                    kpi.setFormato(rs.getString("FMT_TONS_CARGADAS"));
                    kpi.setValor(rs.getDouble("TONS_CARGADAS"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_TONS_CARGADAS"));
                    kpi.setValorMax(rs.getDouble("MAX_TONS_CARGADAS"));
                    kpi.setValorMin(rs.getDouble("MIN_TONS_CARGADAS"));
                    kpi.setValorMes(rs.getDouble("TONS_CARGADAS_MES"));
                    kpi.setValorYear(rs.getDouble("TONS_CARGADAS_ANIO"));
                    kpi.setValorEndosadoDia(rs.getString("TONS_CARGADAS_ENDOSADO"));
                    kpi.setValorEndosadoMes(rs.getString("TONS_CARGADAS_MES_ENDOSADO"));
                    kpi.setValorEndosadoYear(rs.getString("TONS_CARGADAS_YEAR_ENDOSADO"));
                    kpisPbv.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_RATA_CARG_DIA"));
                    kpi.setIdKpiMes(rs.getString("ID_KPI_RATA_CARG_MES"));
                    kpi.setIdKpiYear(rs.getString("ID_KPI_RATA_CARG_ANIO"));
                    kpi.setDesKpi(rs.getString("DES_KPI_RATA_CARG_DIA"));
                    kpi.setDesKpiMes(rs.getString("DES_KPI_RATA_CARG_MES"));
                    kpi.setDesKpiYear(rs.getString("DES_KPI_RATA_CARG_ANIO"));
                    kpi.setUnd(rs.getString("UND_RATA_CARG_DIA"));
                    kpi.setFormato(rs.getString("FMT_RATA_CARG_DIA"));
                    kpi.setValor(rs.getDouble("RATA_CARG_DIA"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_RATA_CARG_DIA"));
                    kpi.setValorMax(rs.getDouble("MAX_RATA_CARG_DIA"));
                    kpi.setValorMin(rs.getDouble("MIN_RATA_CARG_DIA"));
                    kpi.setValorMes(rs.getDouble("RATA_CARG_MES"));
                    kpi.setValorYear(rs.getDouble("RATA_CARG_ANIO"));
                    kpi.setValorEndosadoDia(rs.getString("RATA_CARG_DIA_ENDOSADO"));
                    kpi.setValorEndosadoMes(rs.getString("RATA_CARG_MES_ENDOSADO"));
                    kpi.setValorEndosadoYear(rs.getString("RATA_CARG_YEAR_ENDOSADO"));
                    kpisPbv.add(kpi);
                                        
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_TONS_EXP_DIA"));
                    kpi.setIdKpiMes(rs.getString("ID_KPI_TONS_EXP_MES"));
                    kpi.setIdKpiYear(rs.getString("ID_KPI_TONS_EXP_ANIO"));
                    kpi.setDesKpi(rs.getString("DES_KPI_TONS_EXP_DIA"));
                    kpi.setDesKpiMes(rs.getString("DES_KPI_TONS_EXP_MES"));
                    kpi.setDesKpiYear(rs.getString("DES_KPI_TONS_EXP_ANIO"));
                    kpi.setUnd(rs.getString("UND_TONS_EXP_DIA"));
                    kpi.setFormato(rs.getString("FMT_TONS_EXP_DIA"));
                    kpi.setValor(rs.getDouble("TONS_EXP_DIA"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_TONS_EXP_DIA"));
                    kpi.setValorMax(rs.getDouble("MAX_TONS_EXP_DIA"));
                    kpi.setValorMin(rs.getDouble("MIN_TONS_EXP_DIA"));
                    kpi.setValorMes(rs.getDouble("TONS_EXP_MES"));
                    kpi.setValorYear(rs.getDouble("TONS_EXP_ANIO"));
                    kpi.setValorEndosadoDia(rs.getString("TONS_EXP_DIA_ENDOSADO"));
                    kpi.setValorEndosadoMes(rs.getString("TONS_EXP_MES_ENDOSADO"));
                    kpi.setValorEndosadoYear(rs.getString("TONS_EXP_YEAR_ENDOSADO"));
                    kpisPbv.add(kpi);
                                       
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_RATA_DES_DIA"));
                    kpi.setIdKpiMes(rs.getString("ID_KPI_RATA_DES_MES"));
                    kpi.setIdKpiYear(rs.getString("ID_KPI_RATA_DES_ANIO"));
                    kpi.setDesKpi(rs.getString("DES_KPI_RATA_DES_DIA"));
                    kpi.setDesKpiMes(rs.getString("DES_KPI_RATA_DES_MES"));
                    kpi.setDesKpiYear(rs.getString("DES_KPI_RATA_DES_ANIO"));
                    kpi.setUnd(rs.getString("UND_RATA_DES_DIA"));
                    kpi.setFormato(rs.getString("FMT_RATA_DES_DIA"));
                    kpi.setValor(rs.getDouble("RATA_DES_DIA"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_RATA_DES_DIA"));
                    kpi.setValorMax(rs.getDouble("MAX_RATA_DES_DIA"));
                    kpi.setValorMin(rs.getDouble("MIN_RATA_DES_DIA"));
                    kpi.setValorMes(rs.getDouble("RATA_DES_MES"));
                    kpi.setValorYear(rs.getDouble("RATA_DES_ANIO"));
                    kpi.setValorEndosadoDia(rs.getString("RATA_DES_DIA_ENDOSADO"));
                    kpi.setValorEndosadoMes(rs.getString("RATA_DES_MES_ENDOSADO"));
                    kpi.setValorEndosadoYear(rs.getString("RATA_DES_YEAR_ENDOSADO"));
                    kpisPbv.add(kpi);
                }
                
                cerrarCursor();
                this.numKpisConsultados = kpisPbv.size();
                
                consulta = conexion.getVariableEntorno("sql/consultaInventarioPbv");
                prepStmt = conexion.getPreparedStatement(consulta);

                rs = prepStmt.executeQuery();
                 
                if(rs.next()){
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_INV_PBV"));
                    kpi.setDesKpi(rs.getString("DES_KPI_INV_PBV"));
                    kpi.setUnd(rs.getString("UND_INV_PBV"));
                    kpi.setFormato(rs.getString("FMT_INV_PBV"));
                    kpi.setValor(rs.getDouble("INV_PBV"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_INV_PBV"));
                    kpi.setValorMax(rs.getDouble("MAX_INV_PBV"));
                    kpi.setValorMin(rs.getDouble("MIN_INV_PBV"));
                    kpi.setValorEndosadoDia(rs.getString("INV_PBV_ENDOSADO"));
                    kpisPbv.add(kpi);       
                }
                             
                this.numKpisConsultados = kpisPbv.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();        
        }
        
        return kpisPbv;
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

    public TrenBean getUltimoTrenDescargado() {
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaUltTren");
                prepStmt = conexion.getPreparedStatement(consulta);
                 
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    ultimoTrenDescargado = new TrenBean();
                    ultimoTrenDescargado.setCodTren(rs.getString("COD_TREN"));
                    ultimoTrenDescargado.setVagones(rs.getInt("VAGONES"));
                    ultimoTrenDescargado.setToneladas(rs.getFloat("TONELADAS"));
                    ultimoTrenDescargado.setFecDescargue(rs.getString("FECHA_FMT"));
                    this.auxTons = rs.getInt("TONELADAS");
                    this.auxTren = rs.getString("COD_TREN");
                    this.auxFechaDescargue = rs.getString("FECHA_FMT");
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    
        return ultimoTrenDescargado;
    }

    public double getTrenTransito() {
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaTrenTransito");
                prepStmt = conexion.getPreparedStatement(consulta);
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    trenTransito =  rs.getDouble("TRANSITO");
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return trenTransito;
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
                    consulta = conexion.getVariableEntorno("sql/consultaKpisPbvDiaDiaPeriodo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1, periodoDiaDia);
                    
                    rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                    diaDia = rsJstl.getRows();
                    if(diaDia != null){
                       numKpisConsultados = diaDia.length;
                    }
                    
                }else{
                    consulta = conexion.getVariableEntorno("sql/consultaKpisPbvDiaDiaAnio");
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


