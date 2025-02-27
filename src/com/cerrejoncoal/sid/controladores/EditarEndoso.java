package com.cerrejoncoal.sid.controladores;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.http.HttpServletRequest;

public class EditarEndoso {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int codEndosoEdicion;
    private String fecEndosoAnterior;
    private String horaEndosoAnterior;
    private String horaEndosoEdicion;
    private int codJustificacionEdicion;
    private int numEndososEditados;
    private String msjError;
    private String usrEdicion;
    private boolean editar;
    private HttpServletRequest corregirDetalleEndoso;
        
    public EditarEndoso() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setCodEndosoEdicion(int codEndosoEdicion) {
        this.codEndosoEdicion = codEndosoEdicion;
    }

    public int getCodEndosoEdicion() {
        return codEndosoEdicion;
    }

    public void setHoraEndosoEdicion(String horaEndosoEdicion) {
        this.horaEndosoEdicion = horaEndosoEdicion;
    }

    public String getHoraEndosoEdicion() {
        return horaEndosoEdicion;
    }

    public int getNumEndososEditados() {
        return numEndososEditados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEditar(boolean editar) {
        this.editar = editar;
        
        this.numEndososEditados = 0;
        this.msjError = "";
        
        if(this.editar){
            try{
                rs = null;
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/editarHoraEndoso");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,getHoraEndosoEdicion());
                    prepStmt.setString(2,getUsrEdicion());
                    prepStmt.setInt(3,getCodEndosoEdicion());
                    
                    this.numEndososEditados = prepStmt.executeUpdate();
                    
                    if (this.numEndososEditados > 0){
                        cerrarCursor();
                        consulta = conexion.getVariableEntorno("sql/insertarEdicionEndoso");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        prepStmt.setInt(1,getCodEndosoEdicion());
                        prepStmt.setString(2,getFecEndosoAnterior() + " " + getHoraEndosoAnterior());
                        prepStmt.setString(3,getFecEndosoAnterior() + " " + getHoraEndosoEdicion());
                        prepStmt.setInt(4,getCodJustificacionEdicion());
                        prepStmt.setString(5,getUsrEdicion());
                        this.numEndososEditados = prepStmt.executeUpdate();
                    }
                }
            
            }catch(Exception e){
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public boolean isEditar() {
        return editar;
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

    public void setUsrEdicion(String usrEdicion) {
        this.usrEdicion = usrEdicion;
    }

    public String getUsrEdicion() {
        return usrEdicion;
    }

    public void setCodJustificacionEdicion(int codJustificacionEdicion) {
        this.codJustificacionEdicion = codJustificacionEdicion;
    }

    public int getCodJustificacionEdicion() {
        return codJustificacionEdicion;
    }

    public void setFecEndosoAnterior(String fecEndosoAnterior) {
        this.fecEndosoAnterior = fecEndosoAnterior;
    }

    public String getFecEndosoAnterior() {
        return fecEndosoAnterior;
    }

    public void setHoraEndosoAnterior(String horaEndosoAnterior) {
        this.horaEndosoAnterior = horaEndosoAnterior;
    }

    public String getHoraEndosoAnterior() {
        return horaEndosoAnterior;
    }

    public void setCorregirDetalleEndoso(HttpServletRequest corregirDetalleEndoso) {
        this.corregirDetalleEndoso = corregirDetalleEndoso;
        this.numEndososEditados = 0;
        this.msjError = "";
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/editarDetalleEndoso");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,corregirDetalleEndoso.getParameter("vlr_corregido"));
                prepStmt.setString(2,getUsrEdicion());
                prepStmt.setString(3,corregirDetalleEndoso.getParameter("com_correccion"));
                prepStmt.setString(4,corregirDetalleEndoso.getParameter("cod_endoso"));
                prepStmt.setString(5,corregirDetalleEndoso.getParameter("id_kpi"));
                this.numEndososEditados = prepStmt.executeUpdate();
            }
        
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public HttpServletRequest getCorregirDetalleEndoso() {
        return corregirDetalleEndoso;
    }
}
