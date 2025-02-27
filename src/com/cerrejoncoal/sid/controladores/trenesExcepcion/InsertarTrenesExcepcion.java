package com.cerrejoncoal.sid.controladores.trenesExcepcion;

import com.cerrejoncoal.sid.beans.homogenizacionBuques.HomogenizacionBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Enumeration;

import javax.servlet.ServletRequest;

public class InsertarTrenesExcepcion {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private ServletRequest nuevosTrenes;
    private String msjError;
    private int numTrenesInsertados;
    private String usrCreacion;
    
    public InsertarTrenesExcepcion() {
    }
    
    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }
    
    public void setNuevosTrenes(ServletRequest nuevosTrenes) {
        this.nuevosTrenes = nuevosTrenes;
        this.msjError = null;
        this.numTrenesInsertados = 0;
        
        try{
            if ((nuevosTrenes != null)&&(!conexion.isCerrada())){
                
                consulta = conexion.getVariableEntorno("sql/insertarTrenExcepcion");
                
                String auxIndex = "";
                Enumeration e;
                String parametro = "";
                for(e = nuevosTrenes.getParameterNames();e.hasMoreElements();){
                    parametro=(String)e.nextElement();
                    if(parametro.startsWith("ind_excepcion_")&&(vton(nuevosTrenes.getParameter(parametro))!=null)){
                        auxIndex = parametro.replaceFirst("ind_excepcion_","");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        prepStmt.setString(1,vton(nuevosTrenes.getParameter(parametro)));
                        prepStmt.setString(2,vton(nuevosTrenes.getParameter("com_"+parametro)));
                        prepStmt.setString(3,getUsrCreacion());
                        numTrenesInsertados += prepStmt.executeUpdate();
                        cerrarCursor();
                    }
                }
            }
        }catch(Exception e){
            msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }
    
    public String getMsjError() {
        return msjError;
    }

    public int getNumTrenesInsertados() {
        return numTrenesInsertados;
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
    
    private String vton(String str){
        if(str!=null){
            if(str.equalsIgnoreCase("null")||str.trim().length()==0){
                str = null;
            }else{
                str = (str.trim().replace('\'',' '));
            }
        }
        return str; 
    }

    public void setUsrCreacion(String usrCreacion) {
        this.usrCreacion = usrCreacion;
    }

    public String getUsrCreacion() {
        return usrCreacion;
    }

    public ServletRequest getNuevosTrenes() {
        return nuevosTrenes;
    }
}
