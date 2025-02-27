package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.UsuarioActividadBean;

import com.cerrejoncoal.sid.db.Conexion;

public class EditarActividad {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int codActividadEdicion;
    private String desActividadEdicion;
    private String indActivoEdicion;
    private boolean editarActividad;
    private int numActividadesEditadas;
    private Vector eliminarUsuarios;
    private int numUsuariosEliminados;
    private String msjError;


    public EditarActividad() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setCodActividadEdicion(int codActividadEdicion) {
        this.codActividadEdicion = codActividadEdicion;
    }

    public int getCodActividadEdicion() {
        return codActividadEdicion;
    }

    public void setDesActividadEdicion(String desActividadEdicion) {
        this.desActividadEdicion = desActividadEdicion;
    }

    public String getDesActividadEdicion() {
        return desActividadEdicion;
    }

    public void setEditarActividad(boolean editarActividad) {
        this.editarActividad = editarActividad;
        
        this.numActividadesEditadas = 0;
        this.msjError = "";
                
        if(this.editarActividad){
            
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarActividad");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getDesActividadEdicion());
                    prepStmt.setString(2,getIndActivoEdicion());
                    prepStmt.setInt(3,getCodActividadEdicion());
                    
                    this.numActividadesEditadas = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public int getNumActividadesEditadas() {
        return numActividadesEditadas;
    }

    public void setEliminarUsuarios(Vector eliminarUsuarios) {
        this.eliminarUsuarios = eliminarUsuarios;
        
        this.numUsuariosEliminados = 0;
        if(this.eliminarUsuarios!=null){
            int i,n=this.eliminarUsuarios.size();
            UsuarioActividadBean actividad = null;
            
            consulta = conexion.getVariableEntorno("sql/eliminarUsuarioActividad");
            
            for(i=0;i<n;i++){
                try{
                    actividad = (UsuarioActividadBean)this.eliminarUsuarios.get(i);
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setInt(1,actividad.getCodActividad());
                    prepStmt.setString(2,actividad.getUsuario());
                    
                    this.numUsuariosEliminados += prepStmt.executeUpdate();
                    prepStmt.close();
                    prepStmt =null;
                }catch(Exception e){
                    e.printStackTrace();
                }finally{
                    cerrarCursor();
                }
            }
        }
    }

    public int getNumUsuariosEliminados() {
        return numUsuariosEliminados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setIndActivoEdicion(String indActivoEdicion) {
        this.indActivoEdicion = indActivoEdicion;
    }

    public String getIndActivoEdicion() {
        return indActivoEdicion;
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
