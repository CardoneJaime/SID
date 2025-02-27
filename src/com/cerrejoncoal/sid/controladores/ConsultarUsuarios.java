package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.UsuarioBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarUsuarios {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private UsuarioBean usuario;
    private Vector usuarios;
    private String usuarioBusqueda;
    private int numUsuariosConsultados;
    
    public ConsultarUsuarios() {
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

    public UsuarioBean getUsuario() {
        
        if(this.usuarioBusqueda!=null){
            setCondiciones(" AND USR.USUARIO = '" + getUsuarioBusqueda()+"'");
                        
            if(getUsuarios()!=null){
                if(this.usuarios.size()>0){
                    usuario = (UsuarioBean)this.usuarios.get(0);
                }
            }
        }
        return usuario;
    }

    public Vector getUsuarios() {
        this.usuarios = new Vector();
        this.numUsuariosConsultados = 0;
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaUsuarios");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones()+ " ORDER BY USR.USUARIO");
                 
                rs = prepStmt.executeQuery();
                
                UsuarioBean usuario = null;
                
                while(rs.next()){
                    usuario = new UsuarioBean();
                    usuario.setUsuario(rs.getString("USUARIO"));
                    usuario.setIndActivo(rs.getString("IND_ACTIVO"));
                    usuario.setFecRegistro(rs.getString("FEC_REGISTRO"));
                    usuario.setUsrRegistro(rs.getString("USR_REGISTRO"));
                    usuario.setNumActividades(rs.getInt("NUM_ACTIVIDADES"));
                    usuario.setCodOpcionDefecto(rs.getInt("COD_OPCION_DEFECTO"));
                    usuario.setDesOpcionDefecto(rs.getString("DES_OPCION_DEFECTO"));
                    usuario.setUrlOpcionDefecto(rs.getString("URL_OPCION_DEFECTO"));
                    
                    this.usuarios.add(usuario);
                }
                this.numUsuariosConsultados = this.usuarios.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return usuarios;
    }

    public void setUsuarioBusqueda(String usuarioBusqueda) {
        this.usuarioBusqueda = usuarioBusqueda;
    }

    public String getUsuarioBusqueda() {
        
        return usuarioBusqueda;
    }

    public int getNumUsuariosConsultados() {
        return numUsuariosConsultados;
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
