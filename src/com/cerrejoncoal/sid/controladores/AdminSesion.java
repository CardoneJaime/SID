package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.http.HttpSession;
import javax.servlet.http.*;

import com.cerrejoncoal.sid.db.Conexion;

public class AdminSesion {
    private HttpServletRequest request;
    private int codActividadBusqueda;
    private boolean usuarioActividad;
    private boolean actividadActiva;
    private String usuario;
    
    private Conexion conexion;
    private ResultSet rs;
    private PreparedStatement prepStmt;
    private String consulta;
        
    public AdminSesion() {
    }
   
    public void setRequest(HttpServletRequest request) {
        this.request = request;
        HttpSession sesion = request.getSession(true);
        this.usuario = (String)sesion.getAttribute("usuario");
        
        if(this.usuario == null){
            //this.usuario = request.getRemoteUser();
            this.usuario = "JSUARE4";
            if(this.usuario != null){
                if(this.usuario.trim().length()>0){
                    this.usuario = usuario.substring(usuario.lastIndexOf("\\") + 1, usuario.length()).toUpperCase();
                    sesion.setAttribute("usuario",this.usuario);
                }
            }
        }
    }

    public HttpServletRequest getRequest() {
        return request;
    }

    public void setCodActividadBusqueda(int codActividadBusqueda) {
        this.codActividadBusqueda = codActividadBusqueda;
    }

    public int getCodActividadBusqueda() {
        return codActividadBusqueda;
    }

    public boolean isUsuarioActividad() {
        this.usuarioActividad = false;
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaUsuarioActividad");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,this.usuario);
                prepStmt.setInt(2,getCodActividadBusqueda());
                 
                rs = prepStmt.executeQuery();
                
                if(rs.next()){
                    this.usuarioActividad = true;
                    this.actividadActiva = (("S").equalsIgnoreCase(rs.getString("IND_ACTIVO")));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return usuarioActividad;
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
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

    public boolean isActividadActiva() {
        return actividadActiva;
    }
}
