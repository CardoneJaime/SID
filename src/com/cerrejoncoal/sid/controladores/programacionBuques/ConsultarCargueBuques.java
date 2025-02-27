package com.cerrejoncoal.sid.controladores.programacionBuques;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.programacionBuques.CargueBuqueBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarCargueBuques {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String fechaBusqueda;
    private Vector cargueBuques;
    private String eventos;
    private String eventosBr;
    private CargueBuqueBean buqueEvento;
    
    public ConsultarCargueBuques() {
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

    public void setFechaBusqueda(String fechaBusqueda) {
        this.fechaBusqueda = fechaBusqueda;
    }

    public String getFechaBusqueda() {
        return fechaBusqueda;
    }

    public Vector getCargueBuques() {
        this.cargueBuques = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultarCargueBuques");
                prepStmt = conexion.getPreparedStatement(consulta +getCondiciones());
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                CargueBuqueBean cargueBuque = null;
                
                while(rs.next()){
                    cargueBuque = new CargueBuqueBean();
                    cargueBuque.setCodSlate(rs.getString("COD_SLATE"));
                    cargueBuque.setNroSlate(rs.getString("NRO_SLATE"));
                    cargueBuque.setFechaIngreso(rs.getString("FECHA_INGRESO"));
                    cargueBuque.setNombreBuque(rs.getString("NOMBRE_BUQUE"));
                    cargueBuque.setTonsSolicitadas(rs.getLong("TONS_SOLICITADAS"));
                    cargueBuque.setClientesEmbarque(rs.getString("CLIENTES_EMBARQUE"));
                    cargueBuque.setTipoCarbonInfodia(rs.getString("TIPO_CARBON_INFODIA"));
                    cargueBuque.setEstadoInfodia(rs.getString("ESTADO_INFODIA"));
                    cargueBuque.setTipoCarbon(rs.getString("TIPO_CARBON"));
                    cargueBuque.setEstado(rs.getString("ESTADO"));
                    cargueBuque.setFechaLlegadaBuque(rs.getString("FECHA_LLEGADA_BUQUE"));
                    cargueBuque.setFechaInicioCargue(rs.getString("FECHA_INICIO_CARGUE"));
                    cargueBuque.setFechaFinalCargue(rs.getString("FECHA_FINAL_CARGUE"));
                    cargueBuque.setFechaSalidaBuque(rs.getString("FECHA_SALIDA_BUQUE"));
                    cargueBuque.setTonsAbordo(rs.getLong("TONS_A_BORDO"));
                    cargueBuque.setTonsCargadasDia(rs.getLong("TONS_CARGADAS_DIA"));
                    cargueBuque.setTonsArqueoFinal(rs.getLong("TONS_ARQUEO_FINAL"));
                    cargueBuque.setRataExportacion(rs.getInt("RATA_EXPORTACION"));
                    cargueBuque.setCvObjetivo(rs.getString("CV_OBJETIVO"));
                    cargueBuque.setCvReal(rs.getString("CV_REAL"));
                    
                    this.cargueBuques.add(cargueBuque);
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    
        return cargueBuques;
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

    public String getEventos() {
        this.eventos = "";
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaEventosCargueBuques");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    this.eventos = rs.getString("EVENTOS");
                    this.eventosBr = rs.getString("EVENTOS_BR");
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return eventos;
    }

    public CargueBuqueBean getBuqueEvento() {
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultarBuqueEventos");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    buqueEvento = new CargueBuqueBean();
                    buqueEvento.setNroSlate(rs.getString("NRO_SLATE"));
                    buqueEvento.setCvObjetivo(rs.getString("CV_OBJETIVO"));
                    buqueEvento.setCvReal(rs.getString("CV_REAL"));
                    buqueEvento.setEstado(rs.getString("ESTADO"));
                    buqueEvento.setFechaIngreso(rs.getString("FECHA_INGRESO"));
                    buqueEvento.setTipoCarbon(rs.getString("TIPO_CARBON"));
                    buqueEvento.setEventos(rs.getString("EVENTOS"));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return buqueEvento;
    }

    public String getEventosBr() {
        return eventosBr;
    }
}
