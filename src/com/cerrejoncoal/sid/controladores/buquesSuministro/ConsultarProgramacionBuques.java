package com.cerrejoncoal.sid.controladores.buquesSuministro;

import com.cerrejoncoal.sid.beans.buquesSuministro.SlateProgramadoBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

public class ConsultarProgramacionBuques {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String fechaBusqueda;
    private String fechaBusquedaHasta;
    private Vector buquesProgramados;
    private SlateProgramadoBean slate;
    private SlateProgramadoBean slateProgramado;
    private String slateBusqueda;
    
    public ConsultarProgramacionBuques() {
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

    public Vector getBuquesProgramados() {
        
        this.buquesProgramados = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                /*consulta = conexion.getVariableEntorno("sql/consultaBuquesSuministroProgamados");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones()+ " ORDER BY ORDEN_CARGUE");
                prepStmt.setString(1,getFechaBusqueda());
                prepStmt.setString(2,(getFechaBusquedaHasta()!=null)?getFechaBusquedaHasta():getFechaBusqueda());
                
                rs = prepStmt.executeQuery();
                
                com.cerrejoncoal.sid.beans.buquesSuministro.SlateProgramadoBean buque = null;
                
                while(rs.next()){
                    buque = new com.cerrejoncoal.sid.beans.buquesSuministro.SlateProgramadoBean();
                    buque.setSlate(rs.getString("SLATE"));
                    buque.setNomBuque(rs.getString("NOM_BUQUE"));
                    buque.setTipo(rs.getString("TIPO"));
                    buque.setEstado(rs.getString("ESTADO"));
                    buque.setDesEstado(rs.getString("DES_ESTADO"));
                    buque.setFecLlegada(rs.getString("FEC_LLEGADA"));
                    buque.setHorLlegada(rs.getString("HOR_LLEGADA"));
                    buque.setFecIniDescargue(rs.getString("FEC_INI_DESCARGUE"));
                    buque.setHorIniDescargue(rs.getString("HOR_INI_DESCARGUE"));
                    buque.setFecFinDescargue(rs.getString("FEC_FIN_DESCARGUE"));
                    buque.setHorFinDescargue(rs.getString("HOR_FIN_DESCARGUE"));
                    buque.setFecSalidaBuque(rs.getString("FEC_SALIDA_BUQUE"));
                    buque.setHorSalidaBuque(rs.getString("HOR_SALIDA_BUQUE"));
                    buque.setUsrRegistro(rs.getString("USR_REGISTRO"));
                    buque.setFecRegistro(rs.getString("FEC_REGISTRO"));
                    buque.setUsrUltEdicion(rs.getString("USR_ULT_EDICION"));
                    buque.setFecUltEdicion(rs.getString("FEC_ULT_EDICION"));
                    
                    this.buquesProgramados.add(buque);
                }*/
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return buquesProgramados;
    }

    public SlateProgramadoBean getSlate() {
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaSlateSuministro");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getSlateBusqueda());
                
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    slate = new SlateProgramadoBean();
                    slate.setSlate(rs.getString("SLATE"));
                    slate.setNomBuque(rs.getString("NOM_BUQUE"));
                    slate.setTipo(rs.getString("TIPO"));
                    slate.setFecLlegada(rs.getString("FEC_LLEGADA"));
                    slate.setEstado(rs.getString("ESTADO"));
                    slate.setDesEstado(rs.getString("DES_ESTADO"));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
                     
        return slate;
    }

    public void setSlateProgramado(SlateProgramadoBean slateProgramado) {
        this.slateProgramado = slateProgramado;
    }

    public SlateProgramadoBean getSlateProgramado() {
        slateProgramado = null;
        setCondiciones(" AND SLATE = '" +getSlateBusqueda()+"'");
        
        if(getBuquesProgramados()!=null){
            if(this.buquesProgramados.size()>0){
                slateProgramado = (com.cerrejoncoal.sid.beans.buquesSuministro.SlateProgramadoBean)this.buquesProgramados.get(0);
            }
        }
        
        return slateProgramado;
    }

    public void setSlateBusqueda(String slateBusqueda) {
        this.slateBusqueda = slateBusqueda;
    }

    public String getSlateBusqueda() {
        return slateBusqueda;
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

    public void setFechaBusquedaHasta(String fechaBusquedaHasta) {
        this.fechaBusquedaHasta = fechaBusquedaHasta;
    }

    public String getFechaBusquedaHasta() {
        return fechaBusquedaHasta;
    }
}
