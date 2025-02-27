package com.cerrejoncoal.sid.controladores.programacionBuques;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.programacionBuques.SlateProgramadoBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarProgramacionBuques {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String fechaBusqueda;
    private Vector buquesProgramados;
    private SlateProgramadoBean slate;
    private SlateProgramadoBean slateProgramado;
    private String slateBusqueda;
    
    //Usados para calcular fechas de fin y salida
    private int rataCargueBusqueda;
    private long tonsSolicitadasBusqueda;
    private String fechaFinSlate;
    private String fechaSalidaSlate;
    
    public ConsultarProgramacionBuques() {
        setCondiciones("");
    }


    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setFechaBusqueda(String fechaBusqueda) {
        this.fechaBusqueda = fechaBusqueda;
    }

    public String getFechaBusqueda() {
        return fechaBusqueda;
    }

    public Vector getBuquesProgramados() {
        
        this.buquesProgramados = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaBuquesProgamados");
                prepStmt = conexion.getPreparedStatement(consulta +getCondiciones()+ " ORDER BY ORDEN_CARGUE");
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                SlateProgramadoBean buque = null;
                
                while(rs.next()){
                    buque = new SlateProgramadoBean();
                    buque.setCodSlate(rs.getString("COD_SLATE"));
                    buque.setNumSlate(rs.getString("NRO_SLATE"));
                    buque.setRataCargue(rs.getInt("RATA_CARGUE"));
                    buque.setFechaIniCarguePlan(rs.getString("FECHA_INI_CARGUE_PLAN"));
                    buque.setHoraIniCarguePlan(rs.getString("HORA_INI_CARGUE_PLAN"));
                    buque.setEstado(rs.getString("ESTADO"));
                    buque.setOrdenCargue(rs.getInt("ORDEN_CARGUE"));
                    buque.setTipoCarbon(rs.getString("TIPO_CARBON"));
                    buque.setNombreBuque(rs.getString("NOMBRE_BUQUE"));
                    buque.setAnoSlate(rs.getInt("ANO_SLATE"));
                    buque.setTonsSolicitadas(rs.getLong("TONS_SOLICITADAS"));
                    buque.setFechaFin(rs.getString("FECHA_FIN"));
                    buque.setFechaSalida(rs.getString("FECHA_SALIDA"));
                    buque.setFechaLlegada(rs.getString("FECHA_LLEGADA"));
                    
                    this.buquesProgramados.add(buque);
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    
        return buquesProgramados;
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

    public SlateProgramadoBean getSlate() {
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaSlate");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getSlateBusqueda());
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    slate = new SlateProgramadoBean();
                    slate.setNumSlate(rs.getString("NUM_SLATE"));
                    slate.setCodSlate(rs.getString("COD_SLATE"));
                    slate.setNombreBuque(rs.getString("NOM_BUQUE"));
                    slate.setAnoSlate(rs.getInt("ANO_SLATE"));
                    slate.setTonsSolicitadas(rs.getLong("TONS_SOLICITADAS"));
                    slate.setFechaLlegada(rs.getString("FECHA_LLEGADA"));
                    
                    cerrarCursor();
                    
                    consulta = conexion.getVariableEntorno("sql/consultaClienteProductoSlate");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getSlateBusqueda());
                    
                    rs = prepStmt.executeQuery();
                    String cliente = "",producto="";
                    while(rs.next()){
                        cliente += "/" + rs.getString("CLIENTE_EMBARQUE");
                        producto += "/" + rs.getString("PRODUCTO");
                    }
                    
                    slate.setClienteEmbarque(cliente.replaceFirst("/",""));
                    slate.setTipoCarbon(producto.replaceFirst("/",""));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return slate;
    }

    public String getSlateBusqueda() {
        return slateBusqueda;
    }

    public void setSlateBusqueda(String slateBusqueda) {
        this.slateBusqueda = slateBusqueda;
    }

    public void setRataCargueBusqueda(int rataCargueBusqueda) {
        this.rataCargueBusqueda = rataCargueBusqueda;
    }

    public int getRataCargueBusqueda() {
        return rataCargueBusqueda;
    }

    public void setTonsSolicitadasBusqueda(long tonsSolicitadasBusqueda) {
        this.tonsSolicitadasBusqueda = tonsSolicitadasBusqueda;
    }

    public long getTonsSolicitadasBusqueda() {
        return tonsSolicitadasBusqueda;
    }

    public String getFechaFinSlate() {
        if(fechaFinSlate == null)
           this.getFechasFinSalidaSlate();
           
        return fechaFinSlate;
    }

    public String getFechaSalidaSlate() {
        if(fechaSalidaSlate == null)
           this.getFechasFinSalidaSlate();
        
        return fechaSalidaSlate;
    }
    
    private void getFechasFinSalidaSlate(){
        this.fechaFinSlate = null;
        this.fechaSalidaSlate = null;
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaFinSalidaSlate");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1,getTonsSolicitadasBusqueda());
                prepStmt.setInt(2,getRataCargueBusqueda());
                prepStmt.setString(3,getFechaBusqueda());
                
                ///////////////
                
                prepStmt.setLong(4,getTonsSolicitadasBusqueda());
                prepStmt.setInt(5,getRataCargueBusqueda());
                prepStmt.setString(6,getFechaBusqueda());
                //////////////
                
                prepStmt.setLong(7,getTonsSolicitadasBusqueda());
                prepStmt.setInt(8,getRataCargueBusqueda());
                prepStmt.setString(9,getFechaBusqueda());
                
                //////////////
                prepStmt.setLong(10,getTonsSolicitadasBusqueda());
                prepStmt.setInt(11,getRataCargueBusqueda());
                prepStmt.setString(12,getFechaBusqueda());
                ////////
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    this.fechaFinSlate = rs.getString("FECHA_FIN");
                    this.fechaSalidaSlate = rs.getString("FECHA_SALIDA");
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
    }

    public SlateProgramadoBean getSlateProgramado() {
        setCondiciones(" AND COD_SLATE = '" +getSlateBusqueda()+"'");
        
        if(getBuquesProgramados()!=null){
            if(this.buquesProgramados.size()>0){
                slateProgramado = (SlateProgramadoBean)this.buquesProgramados.get(0);
            }
        }
        return slateProgramado;
    }
}
