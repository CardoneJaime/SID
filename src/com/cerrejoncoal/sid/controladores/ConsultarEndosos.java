package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.DetalleEndosoBean;
import com.cerrejoncoal.sid.beans.EndosoBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarEndosos {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private EndosoBean endosoActividad;
    private Vector endosos;
    private Vector detallesEndoso;
    private int numDetallesEncontrados;
    private int codActividadBusqueda;
    private String fechaBusqueda;
    private int codEndosoBusqueda;
    
    public ConsultarEndosos() {
    }


    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public Vector getEndosos() {
        endosos = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaEndosos");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                 
                rs = prepStmt.executeQuery();

                EndosoBean auxEndoso = null;
                
                while(rs.next()){
                    auxEndoso = new EndosoBean();
                    auxEndoso.setCodEndoso(rs.getInt("COD_ENDOSO"));
                    auxEndoso.setCodActividad(rs.getInt("COD_ACTIVIDAD"));
                    auxEndoso.setDesActividad(rs.getString("DES_ACTIVIDAD"));
                    auxEndoso.setFecKpi(rs.getString("FEC_KPI"));
                    auxEndoso.setComentarios(rs.getString("COMENTARIOS"));
                    auxEndoso.setIndValido(rs.getString("IND_VALIDO"));
                    auxEndoso.setUsrEndoso(rs.getString("USR_ENDOSO"));
                    auxEndoso.setFecEndoso(rs.getString("FEC_ENDOSO"));
                    auxEndoso.setFecEndosoMmDdYyyy(rs.getString("FEC_ENDOSO_MMDDYYYY"));
                    auxEndoso.setHhEndoso(rs.getString("HH_ENDOSO"));
                    auxEndoso.setMinEndoso(rs.getString("MIN_ENDOSO"));
                    endosos.add(auxEndoso);
                }
            }    
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return endosos;
    }

    public EndosoBean getEndosoActividad() {
        if(codEndosoBusqueda > 0){
            setCondiciones(" AND ENDOSO.COD_ENDOSO = " + codEndosoBusqueda);
        }else{
            if(getFechaBusqueda()!=null){
                setCondiciones(" AND ENDOSO.IND_VALIDO = 'S' AND FEC_KPI = CAST('"+getFechaBusqueda()+"' AS DATE)  AND ENDOSO.COD_ACTIVIDAD = "+getCodActividadBusqueda());
            }else{
                setCondiciones(" AND ENDOSO.IND_VALIDO = 'S' AND FEC_KPI = DATEADD(d,-1,CAST(getdate() AS DATE)) AND ENDOSO.COD_ACTIVIDAD = "+getCodActividadBusqueda());
            }
        }
        
        getEndosos();
        
        if(this.endosos!=null){
            if(endosos.size()>0){
                endosoActividad = (EndosoBean)endosos.get(0);
            }
        }
        return endosoActividad;
    }


    public void setCodEndosoBusqueda(int codEndosoBusqueda) {
        this.codEndosoBusqueda = codEndosoBusqueda;
    }

    public int getCodEndosoBusqueda() {
        return codEndosoBusqueda;
    }
    
    public void setCodActividadBusqueda(int codActividadBusqueda) {
        this.codActividadBusqueda = codActividadBusqueda;
    }

    public int getCodActividadBusqueda() {
        return codActividadBusqueda;
    }

    public void setFechaBusqueda(String fechaBusqueda) {
        this.fechaBusqueda = fechaBusqueda;
    }

    public String getFechaBusqueda() {
        return fechaBusqueda;
    }

    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
    }
    
    public Vector getDetallesEndoso() {
        this.detallesEndoso = new Vector();
        
        this.numDetallesEncontrados = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaDetallesEndoso");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setInt(1,getCodEndosoBusqueda());
                
                rs = prepStmt.executeQuery();
                
                DetalleEndosoBean detalle = null;
                
                while(rs.next()){
                    detalle = new DetalleEndosoBean();
                    
                    detalle.setCodEndoso(rs.getInt("COD_ENDOSO"));
                    detalle.setIdKpi(rs.getInt("ID_KPI"));
                    detalle.setDesKpi(rs.getString("DES_KPI"));
                    detalle.setValorKpi(rs.getDouble("VALOR_KPI"));
                    detalle.setUnd(rs.getString("UND"));
                    detalle.setFormato(rs.getString("FORMATO"));
                    detalle.setValorCorregido(rs.getString("VALOR_KPI_CORREGIDO"));
                    detalle.setFecCorreccion(rs.getString("FEC_CORRECCION"));
                    detalle.setUsrCorreccion(rs.getString("USR_CORRIGE"));
                    detalle.setComCorreccion(rs.getString("COM_CORRECCION"));
                    
                    detallesEndoso.add(detalle);
                }
                
                this.numDetallesEncontrados = detallesEndoso.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }

        return detallesEndoso;
    }
    

    public int getNumDetallesEncontrados() {
        return numDetallesEncontrados;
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


}
