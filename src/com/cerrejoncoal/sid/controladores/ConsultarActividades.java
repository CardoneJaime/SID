package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.ActividadBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarActividades {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private Vector actividades;
    private Vector actividadesUsuario;
    private Vector usuariosActividad;
    private String usuarioBusqueda;
    private int numActividadesConsultadas;
    private ActividadBean actividad;
    private int codActividadBusqueda;
    
    public ConsultarActividades() {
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

    public Vector getActividades() {
        this.actividades = new Vector();
        this.numActividadesConsultadas = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaActividades");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones()+ " ORDER BY ACT.COD_ACTIVIDAD");
                
                rs = prepStmt.executeQuery();
                
                ActividadBean actividad = null;
                
                while(rs.next()){
                    actividad = new ActividadBean();
                    actividad.setCodActividad(rs.getInt("COD_ACTIVIDAD"));
                    actividad.setDesActividad(rs.getString("DES_ACTIVIDAD"));
                    actividad.setIndActivo(rs.getString("IND_ACTIVO"));
                    actividad.setFecRegistro(rs.getString("FEC_REGISTRO"));
                    actividad.setUsrRegistro(rs.getString("USR_REGISTRO"));
                    actividad.setNumUsuarios(rs.getInt("NUM_USUARIOS"));
                    actividad.setNumEndosos(rs.getInt("NUM_ENDOSOS"));
                    
                    this.actividades.add(actividad);
                }
                this.numActividadesConsultadas = this.actividades.size();
                
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return actividades;
    }

    public Vector getActividadesUsuario() {
        
        this.actividadesUsuario = new Vector();
        this.numActividadesConsultadas = 0;
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaActividadesUsuario");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones()+ " ORDER BY ACT.DES_ACTIVIDAD");
                prepStmt.setString(1,getUsuarioBusqueda());  
                rs = prepStmt.executeQuery();
                
                ActividadBean actividad = null;
                
                while(rs.next()){
                    actividad = new ActividadBean();
                    actividad.setUsuario(rs.getString("USUARIO"));
                    actividad.setCodActividad(rs.getInt("COD_ACTIVIDAD"));
                    actividad.setDesActividad(rs.getString("DES_ACTIVIDAD"));
                    actividad.setIndActivo(rs.getString("IND_ACTIVO"));
                    actividad.setFecRegistro(rs.getString("FEC_REGISTRO"));
                    actividad.setUsrRegistro(rs.getString("USR_REGISTRO"));
                    
                    this.actividadesUsuario.add(actividad);
                }
                this.numActividadesConsultadas = this.actividadesUsuario.size();
                
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    
        return actividadesUsuario;
    }
    
    public ActividadBean getActividad() {
        
        setCondiciones(" AND ACT.COD_ACTIVIDAD=" + getCodActividadBusqueda());
        
        if(getActividades()!=null){
            if(this.actividades.size()>0){
                actividad = (ActividadBean)this.actividades.get(0);
            }
        }
        return actividad;
    }

    public void setUsuarioBusqueda(String usuarioBusqueda) {
        this.usuarioBusqueda = usuarioBusqueda;
    }

    public String getUsuarioBusqueda() {
        return usuarioBusqueda;
    }

    public int getNumActividadesConsultadas() {
        return numActividadesConsultadas;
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


    public void setCodActividadBusqueda(int codActividadBusqueda) {
        this.codActividadBusqueda = codActividadBusqueda;
    }

    public int getCodActividadBusqueda() {
        return codActividadBusqueda;
    }

    public Vector getUsuariosActividad() {
        ConsultarUsuarios consultaUsuarios = new ConsultarUsuarios();
        consultaUsuarios.setConexion(getConexion());
        consultaUsuarios.setCondiciones(" AND ACT.COD_ACTIVIDAD = " + getCodActividadBusqueda());
        
        usuariosActividad = consultaUsuarios.getUsuarios();
        
        return usuariosActividad;
    }
}
