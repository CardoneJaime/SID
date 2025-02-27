package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.FechaKpiBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarFechaKpi {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private FechaKpiBean fechaKpi;
    private FechaKpiBean fechaActual;
    private String horaConsulta;
    private boolean horaMayorSysdate;
    
    public ConsultarFechaKpi() {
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

    public FechaKpiBean getFechaKpi() {
        fechaKpi = new FechaKpiBean();
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaFechaKpi");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    fechaKpi.setFechaKpi(rs.getString("FECHA_KPI"));
                    fechaKpi.setPeriodoKpi(rs.getString("PERIODO_KPI"));
                    fechaKpi.setNumrAno(rs.getInt("NUMR_ANO"));
                    fechaKpi.setNumrMes(rs.getInt("NUMR_MES"));
                    fechaKpi.setNomMes(rs.getString("NOM_MES"));
                    fechaKpi.setNroDiasPeriodo(rs.getInt("NRO_DIAS_PERIODO"));
                    fechaKpi.setDiaPeriodo(rs.getInt("DIA_PERIODO"));    
                    fechaKpi.setFechaTexto(rs.getString("FECHA_TEXTO"));
                    fechaKpi.setDiaIdDiaSk(rs.getLong("DIA_ID_DIA_SK"));
                    fechaKpi.setFechaActual(rs.getString("FECHA_ACTUAL"));
                    fechaKpi.setHoraActual(rs.getString("HORA_ACTUAL"));
                    fechaKpi.setJuevesSemana(rs.getString("JUEVES_SEMANA"));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return fechaKpi;
    }
    

    public void setHoraConsulta(String horaConsulta) {
        this.horaConsulta = horaConsulta;
    }

    public String getHoraConsulta() {
        return horaConsulta;
    }

    public boolean isHoraMayorSysdate() {
        this.horaMayorSysdate = true;
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaHoraMayorSysdate");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getHoraConsulta());
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    this.horaMayorSysdate = (("S").equalsIgnoreCase(rs.getString("PRUEBA")));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    
        return horaMayorSysdate;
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

    public FechaKpiBean getFechaActual() {
        fechaActual = new FechaKpiBean();
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaFechaActual");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                 
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    fechaActual.setFechaKpi(rs.getString("FECHA_KPI"));
                    fechaActual.setPeriodoKpi(rs.getString("PERIODO_KPI"));
                    fechaActual.setNumrAno(rs.getInt("NUMR_ANO"));
                    fechaActual.setNumrMes(rs.getInt("NUMR_MES"));
                    fechaActual.setNomMes(rs.getString("NOM_MES"));
                    fechaActual.setNroDiasPeriodo(rs.getInt("NRO_DIAS_PERIODO"));
                    fechaActual.setDiaPeriodo(rs.getInt("DIA_PERIODO"));    
                    fechaActual.setFechaTexto(rs.getString("FECHA_TEXTO"));
                    fechaActual.setDiaIdDiaSk(rs.getLong("DIA_ID_DIA_SK"));
                    fechaActual.setFechaActual(rs.getString("FECHA_ACTUAL"));
                    fechaActual.setHoraActual(rs.getString("HORA_ACTUAL"));
                    fechaActual.setJuevesSemana(rs.getString("JUEVES_SEMANA"));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return fechaActual;
    }
}
