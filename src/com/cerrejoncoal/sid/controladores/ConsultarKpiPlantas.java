package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.KpiBean;

import com.cerrejoncoal.sid.beans.KpiPlantaBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.sql.Statement;

import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarKpiPlantas {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private Vector kpisPlantas;
    private SortedMap[] diaDia;
    private Vector kpisPlantasTurno;
    private Vector ajustesInventario;
    private String periodoDiaDia;
    private String yearDiaDia;
    
    private int numKpisConsultados;
    private int numAjustesConsultados;
    private boolean consultarAcumulados;
    private Result rsJstl;
    
    public ConsultarKpiPlantas() {
        setConsultarAcumulados(false);
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public Vector getKpisPlantas() {
        this.kpisPlantas = new Vector();
        
        Statement stmtAcum = null;
        this.numKpisConsultados = 0;
        ResultSet rsAcum = null;
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                if(isConsultarAcumulados()){
                    consulta = conexion.getVariableEntorno("sql/consultaKpisPlantasAcumulados");
                    stmtAcum = conexion.getStatement();
                    rsAcum = stmtAcum.executeQuery(consulta);
                    if(rsAcum!=null){
                        rsAcum.next();
                    }
                }
                
                consulta = conexion.getVariableEntorno("sql/consultaKpisPlantas");
                prepStmt = conexion.getPreparedStatement(consulta);

                rs = prepStmt.executeQuery();

                KpiBean kpi = null;
                 
                if(rs.next()){
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_TRI_P1"));
                    kpi.setDesKpi(rs.getString("DES_KPI_TRI_P1"));
                    kpi.setUnd(rs.getString("UND_TRI_P1"));
                    kpi.setFormato(rs.getString("FMT_TRI_P1"));
                    kpi.setValor(rs.getDouble("TRITURADAS_P1"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_TRI_P1"));
                    kpi.setValorMax(rs.getDouble("MAX_TRI_P1"));
                    kpi.setValorMin(rs.getDouble("MIN_TRI_P1"));
                    kpi.setValorEndosadoDia(rs.getString("TRITURADAS_P1_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("TRITURADAS_P1_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("TRITURADAS_P1_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("TRITURADAS_P1_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("TRITURADAS_P1_ENDOSADO_YEAR"));
                    }
                    kpisPlantas.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_TRI_P2"));
                    kpi.setDesKpi(rs.getString("DES_KPI_TRI_P2"));
                    kpi.setUnd(rs.getString("UND_TRI_P2"));
                    kpi.setFormato(rs.getString("FMT_TRI_P2"));
                    kpi.setValor(rs.getDouble("TRITURADAS_P2"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_TRI_P2"));
                    kpi.setValorMax(rs.getDouble("MAX_TRI_P2"));
                    kpi.setValorMin(rs.getDouble("MIN_TRI_P2"));
                    kpi.setValorEndosadoDia(rs.getString("TRITURADAS_P2_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("TRITURADAS_P2_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("TRITURADAS_P2_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("TRITURADAS_P2_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("TRITURADAS_P2_ENDOSADO_YEAR"));
                    }
                    kpisPlantas.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_TOT_TRITURADO"));
                    kpi.setDesKpi(rs.getString("DES_KPI_TOT_TRITURADO"));
                    kpi.setUnd(rs.getString("UND_TOT_TRITURADO"));
                    kpi.setFormato(rs.getString("FMT_TOT_TRITURADO"));
                    kpi.setValor(rs.getDouble("TOT_TRITURADO"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_TOT_TRITURADO"));
                    kpi.setValorMax(rs.getDouble("MAX_TOT_TRITURADO"));
                    kpi.setValorMin(rs.getDouble("MIN_TOT_TRITURADO"));
                    kpi.setValorEndosadoDia(rs.getString("TOT_TRITURADO_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("TOT_TRITURADO_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("TOT_TRITURADO_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("TOT_TRITURADO_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("TOT_TRITURADO_ENDOSADO_YEAR"));
                    }
                    kpisPlantas.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_ALIM"));
                    kpi.setDesKpi(rs.getString("DES_KPI_ALIM"));
                    kpi.setUnd(rs.getString("UND_ALIM"));
                    kpi.setFormato(rs.getString("FMT_ALIM"));
                    kpi.setValor(rs.getDouble("ALIMENTADAS"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_ALIM"));
                    kpi.setValorMax(rs.getDouble("MAX_ALIM"));
                    kpi.setValorMin(rs.getDouble("MIN_ALIM"));
                    kpi.setValorEndosadoDia(rs.getString("ALIMENTADAS_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("ALIMENTADAS_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("ALIMENTADAS_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("ALIMENTADAS_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("ALIMENTADAS_ENDOSADO_YEAR"));
                    }
                    kpisPlantas.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_LAVADAS"));
                    kpi.setDesKpi(rs.getString("DES_KPI_LAVADAS"));
                    kpi.setUnd(rs.getString("UND_LAVADAS"));
                    kpi.setFormato(rs.getString("FMT_LAVADAS"));
                    kpi.setValor(rs.getDouble("LAVADAS"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_LAVADAS"));
                    kpi.setValorMax(rs.getDouble("MAX_LAVADAS"));
                    kpi.setValorMin(rs.getDouble("MIN_LAVADAS"));
                    kpi.setValorEndosadoDia(rs.getString("LAVADAS_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("LAVADAS_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("LAVADAS_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("LAVADAS_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("LAVADAS_ENDOSADO_YEAR"));
                    }
                    kpisPlantas.add(kpi);
                }
                
                cerrarCursor();
                
                this.numKpisConsultados = kpisPlantas.size();
                
                consulta = conexion.getVariableEntorno("sql/consultaSilos");
                prepStmt = conexion.getPreparedStatement(consulta);

                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_INV_SILOS"));
                    kpi.setDesKpi(rs.getString("DES_KPI_INV_SILOS"));
                    kpi.setUnd(rs.getString("UND_INV_SILOS"));
                    kpi.setFormato(rs.getString("FMT_INV_SILOS"));
                    kpi.setValor(rs.getDouble("INV_SILOS"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_INV_SILOS"));
                    kpi.setValorMax(rs.getDouble("MAX_INV_SILOS"));
                    kpi.setValorMin(rs.getDouble("MIN_INV_SILOS"));
                    kpi.setValorEndosadoDia(rs.getString("INV_SILOS_ENDOSADO"));
                    kpisPlantas.add(kpi);
                }
                
                this.numKpisConsultados = kpisPlantas.size();
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
            try{
                if(rsAcum != null){
                    rsAcum.close();
                    rsAcum = null;
                }
                if(stmtAcum != null){
                    stmtAcum.close();
                    stmtAcum = null;
                }
            }catch(Exception e){
                e.printStackTrace();
            }
        }
        
        return kpisPlantas;
    }
    
    
    public Vector getKpisPlantasTurno() {
        this.kpisPlantasTurno = new Vector();
        
        this.numKpisConsultados = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaKpisPlantasTurno");
                prepStmt = conexion.getPreparedStatement(consulta);

                rs = prepStmt.executeQuery();

                KpiPlantaBean kpi = null;
                 
                while(rs.next()){
                    
                    if(rs.getString("TIPO").equalsIgnoreCase("PL")){
                        kpi = new KpiPlantaBean();
                        kpi.setEquipo(rs.getString("EQUIPO"));
                        kpi.setTurno(rs.getString("TURNO"));
                        kpi.setDesTurno(rs.getString("DES_TURNO"));
                        kpi.setHrsEfectivas(rs.getString("HRS_EFECTIVAS"));
                        kpi.setHrsDt(rs.getString("HRS_DT"));
                        kpi.setHrsLp(rs.getString("HRS_LP"));
                        
                        kpi.setIdKpi(rs.getString("ID_KPI_ALIM")); 
                        kpi.setDesKpi(rs.getString("DES_KPI_ALIM"));
                        kpi.setValor1(rs.getString("ALIMENTADAS"));
                        kpi.setValor2(rs.getString("LAVADAS"));
                        kpi.setTipo("PL");
                        kpisPlantasTurno.add(kpi);
                    }else{
                        kpi = new KpiPlantaBean();
                        kpi.setEquipo(rs.getString("EQUIPO"));
                        kpi.setTurno(rs.getString("TURNO"));
                        kpi.setDesTurno(rs.getString("DES_TURNO"));
                        kpi.setHrsEfectivas(rs.getString("HRS_EFECTIVAS"));
                        kpi.setHrsDt(rs.getString("HRS_DT"));
                        kpi.setHrsLp(rs.getString("HRS_LP"));
                        
                        kpi.setIdKpi(rs.getString("ID_KPI_TRI")); 
                        kpi.setDesKpi(rs.getString("DES_KPI_TRI"));
                        kpi.setValor1(rs.getString("TRITURADAS"));
                        kpi.setTipo(rs.getString("TIPO"));
                        kpisPlantasTurno.add(kpi);   
                        
                    }
                }
                                
                this.numKpisConsultados = kpisPlantasTurno.size();
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return kpisPlantasTurno;
    }


    public Vector getAjustesInventario() {
        this.ajustesInventario = new Vector();
        
        this.numKpisConsultados = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaAjusteInventario");
                prepStmt = conexion.getPreparedStatement(consulta);
                
                KpiBean kpi = null;
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_TRANSITO_ZN"));
                    kpi.setDesKpi(rs.getString("DES_KPI_TRANSITO_ZN"));
                    kpi.setUnd(rs.getString("UND_TRANSITO_ZN"));
                    kpi.setFormato(rs.getString("FMT_TRANSITO_ZN"));
                    kpi.setValor(rs.getDouble("TRANSITO_ZN"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_TRANSITO_ZN"));
                    kpi.setValorMax(rs.getDouble("MAX_TRANSITO_ZN"));
                    kpi.setValorMin(rs.getDouble("MIN_TRANSITO_ZN"));
                    ajustesInventario.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_TRANSITO_ZS"));
                    kpi.setDesKpi(rs.getString("DES_KPI_TRANSITO_ZS"));
                    kpi.setUnd(rs.getString("UND_TRANSITO_ZS"));
                    kpi.setFormato(rs.getString("FMT_TRANSITO_ZS"));
                    kpi.setValor(rs.getDouble("TRANSITO_ZS"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_TRANSITO_ZS"));
                    kpi.setValorMax(rs.getDouble("MAX_TRANSITO_ZS"));
                    kpi.setValorMin(rs.getDouble("MIN_TRANSITO_ZS"));
                    ajustesInventario.add(kpi);
                }
                
                this.numAjustesConsultados = this.ajustesInventario.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    
        return ajustesInventario;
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

    public int getNumAjustesConsultados() {
        return numAjustesConsultados;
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
                    consulta = conexion.getVariableEntorno("sql/consultaKpisPlantasDiaDiaPeriodo");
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
                    consulta = conexion.getVariableEntorno("sql/consultaKpisPlantasDiaDiaAnio");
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
