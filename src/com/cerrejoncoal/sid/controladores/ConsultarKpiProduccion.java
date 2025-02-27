package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.KpiBean;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.Statement;

import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarKpiProduccion {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private Vector kpisProduccion;
    private SortedMap[] diaDia;
    private SortedMap[] diaDiaLluvia;
    private SortedMap[] diaDiaEnergia;
    private int numKpisConsultados;
    private boolean consultarAcumulados;
    private String periodoDiaDia;
    private String yearDiaDia;
    private Result rsJstl;
    
    public ConsultarKpiProduccion() {
        setConsultarAcumulados(false);
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public Vector getKpisProduccion() {
        this.kpisProduccion = new Vector();
        PreparedStatement stmtAcum = null;
        this.numKpisConsultados = 0;
        ResultSet rsAcum = null;
        long shiftIndexIniYear = 0,shiftIndexFinYear = 0;
        String anio = this.periodoDiaDia.substring(0, 4);
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                if(isConsultarAcumulados()){
                    consulta = conexion.getVariableEntorno("sql/consultaShiftIndexProdMes");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    long shiftIndexIniMes = 0,shiftIndexFinMes = 0;
                    
                    rs = prepStmt.executeQuery();
                    if(rs.next()){
                        shiftIndexIniMes = rs.getLong("SHIFTINDEX_INI");
                        shiftIndexFinMes = rs.getLong("SHIFTINDEX_FIN");
                    }

                    cerrarCursor();
                    
                    consulta = conexion.getVariableEntorno("sql/consultaShiftIndexProdYear");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    
                    rs = prepStmt.executeQuery();
                    if(rs.next()){
                        shiftIndexIniYear = rs.getLong("SHIFTINDEX_INI");
                        shiftIndexFinYear = rs.getLong("SHIFTINDEX_FIN");
                    }

                    cerrarCursor();
                    
                    consulta = conexion.getVariableEntorno("sql/consultaKpisProduccionAcumulados");
                    stmtAcum = conexion.getPreparedStatement(consulta);
                    stmtAcum.setLong(1,shiftIndexIniMes);
                    stmtAcum.setLong(2,shiftIndexFinMes);
                    stmtAcum.setLong(3,shiftIndexIniYear);
                    stmtAcum.setLong(4,shiftIndexFinYear);
                    rsAcum = stmtAcum.executeQuery();
                    if(rsAcum!=null){
                        rsAcum.next();
                    }
                }
                
                consulta = conexion.getVariableEntorno("sql/consultaShiftIndexProd");
                prepStmt = conexion.getPreparedStatement(consulta);
                long shiftIndexIni = 0,shiftIndexFin = 0;
                
                rs = prepStmt.executeQuery();
                if(rs.next()){
                    shiftIndexIni = rs.getLong("SHIFTINDEX_INI");
                    shiftIndexFin = rs.getLong("SHIFTINDEX_FIN");
                }

                cerrarCursor();
                                
                consulta = conexion.getVariableEntorno("sql/consultaKpisProduccion");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1,shiftIndexIni);
                prepStmt.setLong(2,shiftIndexFin);
                KpiBean kpi = null;
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_CARBON"));
                    kpi.setDesKpi(rs.getString("DES_KPI_CARBON"));
                    kpi.setUnd(rs.getString("UND_CARBON"));
                    kpi.setFormato(rs.getString("FMT_CARBON"));
                    kpi.setValor(rs.getDouble("CARBON"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_CARBON"));
                    kpi.setValorMax(rs.getDouble("MAX_CARBON"));
                    kpi.setValorMin(rs.getDouble("MIN_CARBON"));
                    kpi.setValorEndosadoDia(rs.getString("CARBON_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("CARBON_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("CARBON_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("CARBON_YEAR"));    
                        kpi.setValorEndosadoYear(rsAcum.getString("CARBON_ENDOSADO_YEAR"));
                    }
                    kpisProduccion.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_ESTERIL"));
                    kpi.setDesKpi(rs.getString("DES_KPI_ESTERIL"));
                    kpi.setUnd(rs.getString("UND_ESTERIL"));
                    kpi.setFormato(rs.getString("FMT_ESTERIL"));
                    kpi.setValor(rs.getDouble("ESTERIL"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_ESTERIL"));
                    kpi.setValorMax(rs.getDouble("MAX_ESTERIL"));
                    kpi.setValorMin(rs.getDouble("MIN_ESTERIL"));
                    kpi.setValorEndosadoDia(rs.getString("ESTERIL_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("ESTERIL_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("ESTERIL_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("ESTERIL_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("ESTERIL_ENDOSADO_YEAR"));
                    }
                    kpisProduccion.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_SUELO"));
                    kpi.setDesKpi(rs.getString("DES_KPI_SUELO"));
                    kpi.setUnd(rs.getString("UND_SUELO"));
                    kpi.setFormato(rs.getString("FMT_SUELO"));
                    kpi.setValor(rs.getDouble("SUELO"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_SUELO"));
                    kpi.setValorMax(rs.getDouble("MAX_SUELO"));
                    kpi.setValorMin(rs.getDouble("MIN_SUELO"));
                    kpi.setValorEndosadoDia(rs.getString("SUELO_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("SUELO_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("SUELO_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("SUELO_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("SUELO_ENDOSADO_YEAR"));
                    }
                    kpisProduccion.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_EST_SUELO"));
                    kpi.setDesKpi(rs.getString("DES_KPI_EST_SUELO"));
                    kpi.setUnd(rs.getString("UND_EST_SUELO"));
                    kpi.setFormato(rs.getString("FMT_EST_SUELO"));
                    kpi.setValor(rs.getDouble("EST_SUELO"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_EST_SUELO"));
                    kpi.setValorMax(rs.getDouble("MAX_EST_SUELO"));
                    kpi.setValorMin(rs.getDouble("MIN_EST_SUELO"));
                    kpi.setValorEndosadoDia(rs.getString("EST_SUELO_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("EST_SUELO_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("EST_SUELO_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("EST_SUELO_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("EST_SUELO_ENDOSADO_YEAR"));
                    }
                    kpisProduccion.add(kpi);
                }
                
                cerrarCursor();
                if(rsAcum != null){
                    rsAcum.close();
                }
                if(stmtAcum != null){
                    stmtAcum.close();
                }
                
                this.numKpisConsultados = kpisProduccion.size();
                
                if(isConsultarAcumulados()){
                    consulta = conexion.getVariableEntorno("sql/consultaKpisLluviaEnergiaAcumulados");
                    stmtAcum = conexion.getPreparedStatement(consulta);
                    stmtAcum.setString(1,this.periodoDiaDia);
                    stmtAcum.setString(2,this.periodoDiaDia);
                    stmtAcum.setString(3,this.periodoDiaDia);
                    stmtAcum.setString(4,this.periodoDiaDia);
                    //stmtAcum.setString(5,this.periodoDiaDia);
                    //stmtAcum.setString(6,this.periodoDiaDia);
                    //stmtAcum.setString(7,this.periodoDiaDia);
                    //stmtAcum.setString(8,this.periodoDiaDia);
                    //stmtAcum.setLong(9,shiftIndexIniYear);
                    //stmtAcum.setLong(10,shiftIndexFinYear);
                    //stmtAcum.setString(11,anio);
                    stmtAcum.setString(5,anio);
                    stmtAcum.setString(6,anio);
                    //stmtAcum.setLong(14,shiftIndexIniYear);
                    //stmtAcum.setLong(15,shiftIndexFinYear);
                    //stmtAcum.setString(16,anio);
                    
                    rsAcum = stmtAcum.executeQuery();
                    if(rsAcum!=null){
                        rsAcum.next();
                    }
                }
                
                consulta = conexion.getVariableEntorno("sql/consultaKpisLluviaEnergia");
                prepStmt = conexion.getPreparedStatement(consulta);
                //prepStmt.setLong(1,shiftIndexIni);
                //prepStmt.setLong(2,shiftIndexFin);
                //prepStmt.setString(3,this.periodoDiaDia);
               prepStmt.setString(1,this.periodoDiaDia);
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_HRS_LLUVIA"));
                    kpi.setDesKpi(rs.getString("DES_KPI_HRS_LLUVIA"));
                    kpi.setUnd(rs.getString("UND_HRS_LLUVIA"));
                    kpi.setFormato(rs.getString("FMT_HRS_LLUVIA"));
                    kpi.setValor(rs.getDouble("HRS_LLUVIA"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_HRS_LLUVIA"));
                    kpi.setValorMax(rs.getDouble("MAX_HRS_LLUVIA"));
                    kpi.setValorMin(rs.getDouble("MIN_HRS_LLUVIA"));
                    kpi.setValorEndosadoDia(rs.getString("HRS_LLUVIA_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("HRS_LLUVIA_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("HRS_LLUVIA_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("HRS_LLUVIA_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("HRS_LLUVIA_ENDOSADO_YEAR"));
                    }
                    kpisProduccion.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_BCMS_LLUVIA"));
                    kpi.setDesKpi(rs.getString("DES_KPI_BCMS_LLUVIA"));
                    kpi.setUnd(rs.getString("UND_BCMS_LLUVIA"));
                    kpi.setFormato(rs.getString("FMT_BCMS_LLUVIA"));
                    kpi.setValor(rs.getDouble("BCMS_LLUVIA"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_BCMS_LLUVIA"));
                    kpi.setValorMax(rs.getDouble("MAX_BCMS_LLUVIA"));
                    kpi.setValorMin(rs.getDouble("MIN_BCMS_LLUVIA"));
                    kpi.setValorMin(rs.getDouble("MIN_HRS_LLUVIA"));
                    kpi.setValorEndosadoDia(rs.getString("BCMS_LLUVIA_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("BCMS_LLUVIA_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("BCMS_LLUVIA_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("BCMS_LLUVIA_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("BCMS_LLUVIA_ENDOSADO_YEAR"));
                    }
                    kpisProduccion.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_HRS_ENERGIA"));
                    kpi.setDesKpi(rs.getString("DES_KPI_HRS_ENERGIA"));
                    kpi.setUnd(rs.getString("UND_HRS_ENERGIA"));
                    kpi.setFormato(rs.getString("FMT_HRS_ENERGIA"));
                    kpi.setValor(rs.getDouble("HRS_ENERGIA"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_HRS_ENERGIA"));
                    kpi.setValorMax(rs.getDouble("MAX_HRS_ENERGIA"));
                    kpi.setValorMin(rs.getDouble("MIN_HRS_ENERGIA"));
                    kpi.setValorEndosadoDia(rs.getString("HRS_ENERGIA_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("HRS_ENERGIA_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("HRS_ENERGIA_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("HRS_ENERGIA_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("HRS_ENERGIA_ENDOSADO_YEAR"));
                    }
                    kpisProduccion.add(kpi);
                    
                    kpi = new KpiBean();
                    kpi.setIdKpi(rs.getInt("ID_KPI_BCMS_ENERGIA"));
                    kpi.setDesKpi(rs.getString("DES_KPI_BCMS_ENERGIA"));
                    kpi.setUnd(rs.getString("UND_BCMS_ENERGIA"));
                    kpi.setFormato(rs.getString("FMT_BCMS_ENERGIA"));
                    kpi.setValor(rs.getDouble("BCMS_ENERGIA"));
                    kpi.setIndValidacion(rs.getString("IND_VAL_BCMS_ENERGIA"));
                    kpi.setValorMax(rs.getDouble("MAX_BCMS_ENERGIA"));
                    kpi.setValorMin(rs.getDouble("MIN_BCMS_ENERGIA"));
                    kpi.setValorEndosadoDia(rs.getString("BCMS_ENERGIA_ENDOSADO"));
                    if(isConsultarAcumulados()){
                        kpi.setValorMes(rsAcum.getDouble("BCMS_ENERGIA_MES"));
                        kpi.setValorEndosadoMes(rsAcum.getString("BCMS_ENERGIA_ENDOSADO_MES"));
                        kpi.setValorYear(rsAcum.getDouble("BCMS_ENERGIA_YEAR"));
                        kpi.setValorEndosadoYear(rsAcum.getString("BCMS_ENERGIA_ENDOSADO_YEAR"));
                    }
                    kpisProduccion.add(kpi);
                }
                
                this.numKpisConsultados = kpisProduccion.size();
                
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
        
        return kpisProduccion;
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
                long shiftIndexIni = 0,shiftIndexFin = 0;
                if(this.periodoDiaDia != null){
                    consulta = conexion.getVariableEntorno("sql/consultaShiftIndexProdPeriodo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1, periodoDiaDia);
                    rs = prepStmt.executeQuery();
                    if(rs.next()){
                        shiftIndexIni = rs.getLong("SHIFTINDEX_INI");
                        shiftIndexFin = rs.getLong("SHIFTINDEX_FIN");
                    }
                    cerrarCursor();
                    
                    consulta = conexion.getVariableEntorno("sql/consultaKpisProduccionDiaDiaPeriodo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setLong(1, shiftIndexIni);
                    prepStmt.setLong(2, shiftIndexFin);
                    prepStmt.setString(3, periodoDiaDia);
                    prepStmt.setString(4, periodoDiaDia);
                    
                    rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                    diaDia = rsJstl.getRows();
                    if(diaDia != null){
                       numKpisConsultados = diaDia.length;
                    }
                }else{
                    consulta = conexion.getVariableEntorno("sql/consultaShiftIndexProdYear");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    //prepStmt.setString(1, yearDiaDia);
                    rs = prepStmt.executeQuery();
                    if(rs.next()){
                        shiftIndexIni = rs.getLong("SHIFTINDEX_INI");
                        shiftIndexFin = rs.getLong("SHIFTINDEX_FIN");
                    }
                    cerrarCursor();
                    
                    consulta = conexion.getVariableEntorno("sql/consultaKpisProduccionDiaDiaAnio");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setLong(1, shiftIndexIni);
                    prepStmt.setLong(2, shiftIndexFin);
                    prepStmt.setString(3, yearDiaDia);
                    prepStmt.setString(4, yearDiaDia);
                    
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

    public SortedMap[] getDiaDiaLluvia() {
        this.diaDiaLluvia = null;
        this.numKpisConsultados = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                long shiftIndexIni = 0,shiftIndexFin = 0;
                if(this.periodoDiaDia != null){
                    consulta = conexion.getVariableEntorno("sql/consultaShiftIndexProdPeriodo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1, periodoDiaDia);
                    rs = prepStmt.executeQuery();
                    if(rs.next()){
                        shiftIndexIni = rs.getLong("SHIFTINDEX_INI");
                        shiftIndexFin = rs.getLong("SHIFTINDEX_FIN");
                    }
                    cerrarCursor();
                    
                    consulta = conexion.getVariableEntorno("sql/consultaKpisLluviaDiaDiaPeriodo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    //prepStmt.setLong(1, shiftIndexIni);
                    //prepStmt.setLong(2, shiftIndexFin);
                    //prepStmt.setString(3, periodoDiaDia);
                    prepStmt.setString(1, periodoDiaDia);
                    prepStmt.setString(2, periodoDiaDia);
                    
                    rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                    diaDiaLluvia = rsJstl.getRows();
                    if(diaDiaLluvia != null){
                       numKpisConsultados = diaDiaLluvia.length;
                    }
                }else{
                    consulta = conexion.getVariableEntorno("sql/consultaShiftIndexProdYear");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    //prepStmt.setString(1, yearDiaDia);
                    rs = prepStmt.executeQuery();
                    if(rs.next()){
                        shiftIndexIni = rs.getLong("SHIFTINDEX_INI");
                        shiftIndexFin = rs.getLong("SHIFTINDEX_FIN");
                    }
                    cerrarCursor();
                    
                    consulta = conexion.getVariableEntorno("sql/consultaKpisLluviaDiaDiaAnio");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    //prepStmt.setLong(1, shiftIndexIni);
                    //prepStmt.setLong(2, shiftIndexFin);
                    //prepStmt.setString(3, yearDiaDia);
                    prepStmt.setString(1, yearDiaDia);
                    prepStmt.setString(2, yearDiaDia);
                    
                    rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                    diaDiaLluvia = rsJstl.getRows();
                    if(diaDiaLluvia != null){
                       numKpisConsultados = diaDiaLluvia.length;
                    }
                }
                
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return diaDiaLluvia;
    }

    public SortedMap[] getDiaDiaEnergia() {
        this.diaDiaEnergia = null;
        this.numKpisConsultados = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                long shiftIndexIni = 0,shiftIndexFin = 0;
                if(this.periodoDiaDia != null){
                    consulta = conexion.getVariableEntorno("sql/consultaShiftIndexProdPeriodo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1, periodoDiaDia);
                    rs = prepStmt.executeQuery();
                    if(rs.next()){
                        shiftIndexIni = rs.getLong("SHIFTINDEX_INI");
                        shiftIndexFin = rs.getLong("SHIFTINDEX_FIN");
                    }
                    cerrarCursor();
                    
                    consulta = conexion.getVariableEntorno("sql/consultaKpisEnergiaDiaDiaPeriodo");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1, periodoDiaDia);
                    prepStmt.setLong(2, shiftIndexIni);
                    prepStmt.setLong(3, shiftIndexFin);
                    prepStmt.setString(4, periodoDiaDia);
                    
                    rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                    diaDiaEnergia = rsJstl.getRows();
                    if(diaDiaEnergia != null){
                       numKpisConsultados = diaDiaEnergia.length;
                    }
                }else{
                    consulta = conexion.getVariableEntorno("sql/consultaShiftIndexProdYear");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    //prepStmt.setString(1, yearDiaDia);
                    rs = prepStmt.executeQuery();
                    if(rs.next()){
                        shiftIndexIni = rs.getLong("SHIFTINDEX_INI");
                        shiftIndexFin = rs.getLong("SHIFTINDEX_FIN");
                    }
                    cerrarCursor();
                    
                    consulta = conexion.getVariableEntorno("sql/consultaKpisEnergiaDiaDiaAnio");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1, yearDiaDia);
                    prepStmt.setLong(2, shiftIndexIni);
                    prepStmt.setLong(3, shiftIndexFin);
                    prepStmt.setString(4, yearDiaDia);
                    
                    rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                    diaDiaEnergia = rsJstl.getRows();
                    if(diaDiaEnergia != null){
                       numKpisConsultados = diaDiaEnergia.length;
                    }
                }
                
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return diaDiaEnergia;
    }
}
