package com.cerrejoncoal.sid.controladores.planesPlantas;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.planesPlantas.EventoPlantaBean;
import com.cerrejoncoal.sid.beans.planesPlantas.PlanPlantasBean;

import com.cerrejoncoal.sid.db.Conexion;

import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarPlanesPlantas {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String fechaBusqueda;
    private PlanPlantasBean planPlantas;
    private PlanPlantasBean infoPlantasMims;
    
    //Eventos
    private Vector eventosPlantas;
    private Vector eventos;
    private EventoPlantaBean eventoPlanta;
    private String codEventoBusqueda;
    private String equipoBusqueda;
    private String codTipoEventoBusqueda;
    private SortedMap[] logPlanes;
    private SortedMap[] logEventos;
    
    public ConsultarPlanesPlantas() {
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

    public PlanPlantasBean getPlanPlantas() {
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                planPlantas = new PlanPlantasBean();
                
                consulta = conexion.getVariableEntorno("sql/consultaPrhPlanes");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                while(rs.next()){
                    switch(rs.getInt("MATERIAL")){
                        case 521 : planPlantas.setPlantaPrincipal(rs.getString("VLR_PLAN")); break;
                        case 522 : planPlantas.setPlantaSecundaria(rs.getString("VLR_PLAN")); break;
                        case 50 : planPlantas.setCarbonAlimentado(rs.getString("VLR_PLAN")); break;
                        case 51 : planPlantas.setCarbonRecuperado(rs.getString("VLR_PLAN")); break;
                        case 55 : planPlantas.setCarbonTransportado(rs.getString("VLR_PLAN")); break;
                    }
                }
                cerrarCursor();
                
                consulta = conexion.getVariableEntorno("sql/consultaMetasKpi");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                while(rs.next()){
                    switch(rs.getInt("ID_KPI")){
                        case 3920 : planPlantas.setTrenes(rs.getString("VLR_META_DIA")); break;
                        case 3921 : planPlantas.setCapacidadPlantas(rs.getString("VLR_META_DIA")); break;
                        case 3922 : planPlantas.setCapacidadProduccion(rs.getString("VLR_META_DIA")); break;
                        case 3923 : planPlantas.setRataCargueTren(rs.getString("VLR_META_DIA")); break;
                    }
                }
                cerrarCursor();
                
                consulta = conexion.getVariableEntorno("sql/consultaPrHKpi");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                while(rs.next()){
                    switch(rs.getInt("ID_KPI")){
                        case 509: planPlantas.setInvSilos(rs.getString("VLR_ACTL")); break;
                        case 9000: planPlantas.setNotasPlantasTrituracion(rs.getString("VLR_ACTL")); break;
                        case 9001: planPlantas.setNotasPlantaLavado(rs.getString("VLR_ACTL")); break;
                    }
                }
                
                cerrarCursor();
                
                consulta = conexion.getVariableEntorno("sql/consultaPorcRecuperacion");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                planPlantas.setPorcRecuperacion("62.8");
                
                if(rs.next()){
                    planPlantas.setPorcRecuperacion(rs.getString("PORC_RECUPERACION"));
                }
                
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return planPlantas;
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

    public PlanPlantasBean getInfoPlantasMims() {
    
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                infoPlantasMims = new PlanPlantasBean();
                
                consulta = conexion.getVariableEntorno("sql/consultaInfoPlantasMims");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                while(rs.next()){
                    switch(rs.getInt("AUX_EQUIP_NO")){
                        case 2040 : infoPlantasMims.setPlantaLavadoMims(rs.getString("EQUIP_NO")); break;
                        case 2000 : infoPlantasMims.setPlantaPrincipalMims(rs.getString("EQUIP_NO")); break;
                        case 3000 : infoPlantasMims.setPlantaSecundariaMins(rs.getString("EQUIP_NO")); break;
                    }
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return infoPlantasMims;
    }

    public Vector getEventosPlantas() {
        this.eventosPlantas = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                infoPlantasMims = new PlanPlantasBean();
                
                consulta = conexion.getVariableEntorno("sql/consultaEventosPlantas");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones()+" ORDER BY EQUIP_NO");
                prepStmt.setString(1,getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                EventoPlantaBean evento = null;
                while(rs.next()){
                    evento = new EventoPlantaBean();
                    evento.setEquipo(rs.getString("EQUIPO"));
                    evento.setDesEquipo(rs.getString("DES_EQUIPO"));
                    evento.setFecha(rs.getString("FECHA"));
                    evento.setCodEvento(rs.getString("COD_EVENTO"));
                    evento.setDesEvento(rs.getString("DES_EVENTO"));
                    evento.setCodTipoEvento(rs.getString("COD_TIPO_EVENTO"));
                    evento.setDesTipoEvento(rs.getString("DES_TIPO_EVENTO"));
                    evento.setDuracion(rs.getFloat("DURACION"));
                    this.eventosPlantas.add(evento);
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return eventosPlantas;
    }

    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
    }

    public EventoPlantaBean getEventoPlanta() {
        String auxConsulta ="";
        
       
        if(getCodEventoBusqueda()!=null){
            auxConsulta += " AND COD_EVNT = '" +getCodEventoBusqueda()+ "'";
        }
        
        if(getEquipoBusqueda()!=null){
            auxConsulta += " AND EQUIP_NO = '" +getEquipoBusqueda()+ "'";
        }
          
       
        if(getCodTipoEventoBusqueda()!=null){
            auxConsulta += " AND COD_TIPO_EVNT = '" +getCodTipoEventoBusqueda()+ "'";
        }
        
        setCondiciones(auxConsulta);
        
        if(getEventosPlantas()!=null){
            if(this.eventosPlantas.size()>0){
                eventoPlanta = (EventoPlantaBean)this.eventosPlantas.get(0);
            }
        }
        
        return eventoPlanta;
    }

    public void setCodEventoBusqueda(String codEventoBusqueda) {
        this.codEventoBusqueda = codEventoBusqueda;
    }

    public String getCodEventoBusqueda() {
        return codEventoBusqueda;
    }

    public void setEquipoBusqueda(String equipoBusqueda) {
        this.equipoBusqueda = equipoBusqueda;
    }

    public String getEquipoBusqueda() {
        return equipoBusqueda;
    }

    public void setCodTipoEventoBusqueda(String codTipoEventoBusqueda) {
        this.codTipoEventoBusqueda = codTipoEventoBusqueda;
    }

    public String getCodTipoEventoBusqueda() {
        return codTipoEventoBusqueda;
    }

    public Vector getEventos() {
        this.eventos = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                infoPlantasMims = new PlanPlantasBean();
                
                consulta = conexion.getVariableEntorno("sql/consultaEventos");
                prepStmt = conexion.getPreparedStatement(consulta);
                
                prepStmt.setString(1,getCodTipoEventoBusqueda());
                
                switch(Integer.parseInt(getEquipoBusqueda().substring(0,4))){
                    case 3000:
                        prepStmt.setString(2,"PT");
                        prepStmt.setString(3,"PP");
                    break;
                    case 2000:
                        prepStmt.setString(2,"PT");
                        prepStmt.setString(3,"PS");
                    break;
                    case 2040:
                        prepStmt.setString(2,"PL");
                        prepStmt.setString(3,"PL");
                    break;
                }

                rs = prepStmt.executeQuery();
                
                EventoPlantaBean evento = null;
                
                while(rs.next()){
                    evento = new EventoPlantaBean();
                    evento.setCodEvento(rs.getString("COD_EVENTO"));
                    evento.setDesEvento(rs.getString("DES_EVENTO"));
                    this.eventos.add(evento);
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    
        return eventos;
    }

    public SortedMap[] getLogPlanes() {
        this.logPlanes = null;
        
        try{
            rs = null;
            if (!conexion.isCerrada()&&(this.getFechaBusqueda() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaLogPlanesPlantas");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaBusqueda());
                
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                logPlanes = rsJstl.getRows();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return logPlanes;
    }
    
    public SortedMap[] getLogEventos() {
        this.logEventos = null;
        
        try{
            rs = null;
            if (!conexion.isCerrada()&&(this.getFechaBusqueda() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaLogEventosPlantas");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaBusqueda());
                
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                logEventos = rsJstl.getRows();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return logEventos;
    }

    
}
