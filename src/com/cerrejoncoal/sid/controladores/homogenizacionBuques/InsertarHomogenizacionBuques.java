package com.cerrejoncoal.sid.controladores.homogenizacionBuques;

import com.cerrejoncoal.sid.beans.homogenizacionBuques.HomogenizacionBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Enumeration;

import javax.servlet.ServletRequest;

public class InsertarHomogenizacionBuques {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private ServletRequest nuevoBuque;
    private String msjError;
    private int numBuquesInsertados;
    private String usrCreacion;
    
    public InsertarHomogenizacionBuques() {
    }
    
    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }
    
    public void setNuevoBuque(ServletRequest nuevoBuque) {
        this.nuevoBuque = nuevoBuque;
        this.msjError = null;
        this.numBuquesInsertados = 0;
        
        try{
            if ((nuevoBuque != null)&&(!conexion.isCerrada())){
                
                consulta = conexion.getVariableEntorno("sql/insertarHomogenizacionBuque");
                
                String auxIndex = "";
                Enumeration e;
                String parametro = "";
                for(e = nuevoBuque.getParameterNames();e.hasMoreElements();){
                    parametro=(String)e.nextElement();
                    if(parametro.startsWith("ind_sensible_")&&(vton(nuevoBuque.getParameter(parametro))!=null)){
                        auxIndex = parametro.replaceFirst("ind_sensible_","");
                        if(nuevoBuque.getParameter("ind_limite_rechazo_"+auxIndex)!=null){
                            prepStmt = conexion.getPreparedStatement(consulta);
                            prepStmt.setString(1,vton(nuevoBuque.getParameter("slate_"+auxIndex)));
                            prepStmt.setString(2,vton(nuevoBuque.getParameter("fec_plan_llegada_"+auxIndex)));
                            prepStmt.setString(3,vton(nuevoBuque.getParameter("buque_"+auxIndex)));
                            prepStmt.setString(4,vton(nuevoBuque.getParameter("cliente_"+auxIndex)));
                            prepStmt.setString(5,vton(nuevoBuque.getParameter("producto_"+auxIndex)));
                            prepStmt.setString(6,"Y");
                            prepStmt.setString(7,"Y");
                            prepStmt.setString(8,getUsrCreacion());
                            numBuquesInsertados += prepStmt.executeUpdate();
                            cerrarCursor();
                        }
                    }
                }
                for(e = nuevoBuque.getParameterNames();e.hasMoreElements();){
                    parametro=(String)e.nextElement();
                    if(parametro.startsWith("ind_sensible_")&&(vton(nuevoBuque.getParameter(parametro))!=null)){
                        auxIndex = parametro.replaceFirst("ind_sensible_","");
                        if(nuevoBuque.getParameter("ind_limite_rechazo_"+auxIndex)==null){
                            prepStmt = conexion.getPreparedStatement(consulta);
                            prepStmt.setString(1,vton(nuevoBuque.getParameter("slate_"+auxIndex)));
                            prepStmt.setString(2,vton(nuevoBuque.getParameter("fec_plan_llegada_"+auxIndex)));
                            prepStmt.setString(3,vton(nuevoBuque.getParameter("buque_"+auxIndex)));
                            prepStmt.setString(4,vton(nuevoBuque.getParameter("cliente_"+auxIndex)));
                            prepStmt.setString(5,vton(nuevoBuque.getParameter("producto_"+auxIndex)));
                            prepStmt.setString(6,"Y");
                            prepStmt.setString(7,"N");
                            prepStmt.setString(8,getUsrCreacion());
                            numBuquesInsertados += prepStmt.executeUpdate();
                            cerrarCursor();
                        }
                    }
                }
                for(e = nuevoBuque.getParameterNames();e.hasMoreElements();){
                    parametro=(String)e.nextElement();
                    if(parametro.startsWith("ind_limite_rechazo_")&&(vton(nuevoBuque.getParameter(parametro))!=null)){
                        auxIndex = parametro.replaceFirst("ind_limite_rechazo_","");
                        if(nuevoBuque.getParameter("ind_sensible_"+auxIndex)==null){
                            prepStmt = conexion.getPreparedStatement(consulta);
                            prepStmt.setString(1,vton(nuevoBuque.getParameter("slate_"+auxIndex)));
                            prepStmt.setString(2,vton(nuevoBuque.getParameter("fec_plan_llegada_"+auxIndex)));
                            prepStmt.setString(3,vton(nuevoBuque.getParameter("buque_"+auxIndex)));
                            prepStmt.setString(4,vton(nuevoBuque.getParameter("cliente_"+auxIndex)));
                            prepStmt.setString(5,vton(nuevoBuque.getParameter("producto_"+auxIndex)));
                            prepStmt.setString(6,"N");
                            prepStmt.setString(7,"Y");
                            prepStmt.setString(8,getUsrCreacion());
                            numBuquesInsertados += prepStmt.executeUpdate();
                            cerrarCursor();
                        }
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

    public int getNumBuquesInsertados() {
        return numBuquesInsertados;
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

    public ServletRequest getNuevoBuque() {
        return nuevoBuque;
    }
}
