package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.UsuarioActividadBean;

import com.cerrejoncoal.sid.db.Conexion;

public class EditarUsuario {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String usuarioEdicion;
    private boolean activarUsuario;
    private int numUsuariosEditados;
    private Vector nuevasActividades;
    private Vector actividadesActuales;
    private String msjError;
    private int numActInsertadas;
    private int numActEliminadas;
    private int nuevoCodOpcionDefecto;
    
    public EditarUsuario() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumUsuariosEditados() {
        return numUsuariosEditados;
    }

    public void setNuevasActividades(Vector nuevasActividades) {
        this.nuevasActividades = nuevasActividades;
        if(this.nuevasActividades!=null){
            try{
                if (!conexion.isCerrada()) {
                    this.getActividadesActuales();
                    consulta = conexion.getVariableEntorno("sql/insertarUsuarioActividad");
                    int i, n = this.nuevasActividades.size();
                    UsuarioActividadBean actividad =  null;
                    for(i =0;i<n;i++){
                        try{
                            actividad = (UsuarioActividadBean)this.nuevasActividades.get(i);
                            if(!existeActividad(actividad.getCodActividad())){
                                prepStmt = conexion.getPreparedStatement(consulta);
                                prepStmt.setString(1,actividad.getUsuario());
                                prepStmt.setInt(2,actividad.getCodActividad());
                                prepStmt.setString(3,actividad.getIndActivo());
                                prepStmt.setString(4,actividad.getUsrRegistro());
                                
                                this.numActInsertadas += prepStmt.executeUpdate();
                                prepStmt.close();
                                prepStmt = null;
                            }
                        
                        }catch(Exception e){
                            e.printStackTrace();
                        }
                    }
                    this.eliminarActividades();
                    
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public String getMsjError() {
        return msjError;
    }

    public int getNumActInsertadas() {
        return numActInsertadas;
    }

    public int getNumActEliminadas() {
        return numActEliminadas;
    }

    public void setUsuarioEdicion(String usuarioEdicion) {
        this.usuarioEdicion = usuarioEdicion;
    }

    public String getUsuarioEdicion() {
        return usuarioEdicion;
    }

    public void setActivarUsuario(boolean activarUsuario) {
        this.activarUsuario = activarUsuario;
        
        this.numUsuariosEditados = 0;
        this.msjError = "";
        
        try{
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/activarUsuario");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,(activarUsuario)?"S":"N");
                prepStmt.setString(2,getUsuarioEdicion());
                
                this.numUsuariosEditados = prepStmt.executeUpdate();
            }
        }catch(Exception e){
            this.msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }


    private Vector getActividadesActuales() {
        this.actividadesActuales = new Vector();
        setCondiciones(" AND USR.USUARIO = UPPER('" + getUsuarioEdicion()+"')");
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaActividadesUsuario");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                prepStmt.setString(1,getUsuarioEdicion());  
                rs = prepStmt.executeQuery();
                
                UsuarioActividadBean actividad = null;
                
                while(rs.next()){
                    actividad = new UsuarioActividadBean();
                    actividad.setCodActividad(rs.getInt("COD_ACTIVIDAD"));                    
                    this.actividadesActuales.add(actividad);
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return actividadesActuales;
    }

    private boolean existeActividad(int codActividad){
        if(this.actividadesActuales!=null){
            int i,n=this.actividadesActuales.size();
            UsuarioActividadBean actividad = null;
            
            for(i=0;i<n;i++){
                actividad = (UsuarioActividadBean)this.actividadesActuales.get(i);
                if(actividad.getCodActividad() == codActividad){
                    this.actividadesActuales.remove(i);
                    return true;
                }
            }
        }
        return false;
    }
    
    private void eliminarActividades(){
        this.numActEliminadas = 0;
        if(this.actividadesActuales!=null){
            int i,n=this.actividadesActuales.size();
            UsuarioActividadBean actividad = null;
            
            consulta = conexion.getVariableEntorno("sql/eliminarUsuarioActividad");
            
            for(i=0;i<n;i++){
                try{
                    actividad = (UsuarioActividadBean)this.actividadesActuales.get(i);
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setInt(1,actividad.getCodActividad());
                    prepStmt.setString(2,getUsuarioEdicion());
                    
                    this.numActEliminadas += prepStmt.executeUpdate();
                    prepStmt.close();
                    prepStmt =null;
                }catch(Exception e){
                    e.printStackTrace();
                }
            }
        }
    }
    
    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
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

    public void setNuevoCodOpcionDefecto(int nuevoCodOpcionDefecto) {
        this.nuevoCodOpcionDefecto = nuevoCodOpcionDefecto;
        
        this.numUsuariosEditados = 0;
        this.msjError = "";
        
        try{
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/editarOpcionDefecto");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setInt(1,this.nuevoCodOpcionDefecto);
                prepStmt.setString(2,getUsuarioEdicion());
                
                this.numUsuariosEditados = prepStmt.executeUpdate();
            }
        }catch(Exception e){
            this.msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }
}
