package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.DBLinkBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ValidarDBLinks {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private Vector dblinks;
    
    public ValidarDBLinks() {
    }


    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public Vector getDblinks() {
        this.dblinks = new Vector();
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaDBLinks");
                prepStmt = conexion.getPreparedStatement(consulta);
                
                DBLinkBean dblink = null;
                
                rs = prepStmt.executeQuery();
                
                while(rs.next()){
                    dblink = new DBLinkBean();
                    dblink.setNomDBLink(rs.getString("NOM_DBLINK"));
                    dblink.setDesDBLink(rs.getString("DES_DBLINK"));
                    dblink.setTablaTest(rs.getString("TABLA_TEST"));
                    this.dblinks.add(dblink);
                }
                cerrarCursor();
                
                int i, n = this.dblinks.size();
                String auxConsulta = "";
                for(i=0;i<n;i++){
                    dblink = (DBLinkBean)this.dblinks.get(i);
                    try{
                       auxConsulta =  "SELECT * FROM (SELECT ROWNUM AUX FROM " + dblink.getTablaTest() + "@" + dblink.getNomDBLink() + ") WHERE AUX = 1";
                       prepStmt = conexion.getPreparedStatement(auxConsulta) ;
                       rs = prepStmt.executeQuery();
                       dblink.setValidado(true);
                        
                    }catch(Exception ex){
                        dblink.setValidado(false);
                        dblink.setErrorValidacion(ex.getMessage());
                    }finally{
                        cerrarCursor();
                    }
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return dblinks;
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
