package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.UsuarioActividadBean;
import com.cerrejoncoal.sid.beans.UsuarioBean;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarUsuario {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private UsuarioBean nuevoUsuario;
    private int numUsuariosInsertados;
    private Vector nuevasActividades;
    private String msjError;
    private int numActInsertadas;
    
    public InsertarUsuario() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setNuevoUsuario(UsuarioBean nuevoUsuario) {
        this.nuevoUsuario = nuevoUsuario;
        this.numUsuariosInsertados = 0;
        this.msjError = "";
        
        if(this.nuevoUsuario!=null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarUsuario");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,this.nuevoUsuario.getUsuario());
                    prepStmt.setString(2,this.nuevoUsuario.getUsrRegistro());
                    prepStmt.setInt(3,this.nuevoUsuario.getCodOpcionDefecto());
                    
                    this.numUsuariosInsertados = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public UsuarioBean getNuevoUsuario() {
        return nuevoUsuario;
    }

    public int getNumUsuariosInsertados() {
        return numUsuariosInsertados;
    }

    public void setNuevasActividades(Vector nuevasActividades) {
        this.nuevasActividades = nuevasActividades;
        this.numActInsertadas = 0;
        this.msjError = "";
        
        if(this.nuevasActividades != null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarUsuarioActividad");
                    int i, n = this.nuevasActividades.size();
                    UsuarioActividadBean actividad =  null;
                    for(i =0;i<n;i++){
                        try{
                            actividad = (UsuarioActividadBean)this.nuevasActividades.get(i);
                            prepStmt = conexion.getPreparedStatement(consulta);
                            prepStmt.setString(1,actividad.getUsuario());
                            prepStmt.setInt(2,actividad.getCodActividad());
                            prepStmt.setString(3,actividad.getIndActivo());
                            prepStmt.setString(4,actividad.getUsrRegistro());
                            
                            this.numActInsertadas += prepStmt.executeUpdate();
                            prepStmt.close();
                            prepStmt = null;
                        
                        }catch(Exception e){}
                    }
                    
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }
        }
    }

    public Vector getNuevasActividades() {
        return nuevasActividades;
    }

    public String getMsjError() {
        return msjError;
    }

    public int getNumActInsertadas() {
        return numActInsertadas;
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
