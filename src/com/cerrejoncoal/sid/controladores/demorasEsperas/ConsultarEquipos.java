package com.cerrejoncoal.sid.controladores.demorasEsperas;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarEquipos {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private Vector equipos;
    private Vector embarques;
    private Vector trenes;
    private String fechaBusqueda;
    
    public ConsultarEquipos() {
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

    public Vector getEquipos() {
        this.equipos = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaEquiposDemoras");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                rs = prepStmt.executeQuery();
                String aux[];
                while(rs.next()){
                    aux = new String[]{rs.getString("COD_EQUIPO"),rs.getString("DES_EQUIPO")} ;
                    this.equipos.add(aux);
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return equipos;
    }
    
    public Vector getEmbarques() {
        this.embarques = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaEmbarquesDemoras");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                prepStmt.setString(1,getFechaBusqueda());
                prepStmt.setString(2,getFechaBusqueda());
                rs = prepStmt.executeQuery();
                while(rs.next()){
                    embarques.add(rs.getString("EMBARQUE"));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return embarques;
    }
    
    public Vector getTrenes() {
        this.trenes = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaTrenesDemoras");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaBusqueda());
                prepStmt.setString(2,getFechaBusqueda());
                rs = prepStmt.executeQuery();
                while(rs.next()){
                    trenes.add(rs.getString("NRO_TREN"));
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return trenes;
    }

    public void setFechaBusqueda(String fechaBusqueda) {
        this.fechaBusqueda = fechaBusqueda;
    }

    public String getFechaBusqueda() {
        return fechaBusqueda;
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
