package com.cerrejoncoal.sid.controladores.planesMDC;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Enumeration;

import java.util.SortedMap;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class InsertarPlanesPilasAR {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numInsertados;
    private String msjError;
    private HttpServletRequest nuevoPlanesPilasAR;
    private String usrDigitador;
    private String desLog;
    
    public InsertarPlanesPilasAR() {
        super();
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumInsertados() {
        return numInsertados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setNuevoPlanesPilasAR(HttpServletRequest nuevoPlanesPilasAR) {
        this.nuevoPlanesPilasAR = nuevoPlanesPilasAR;
        this.numInsertados = 0;
        this.msjError = "";
                
        try{
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/insertarPlanesPilasAR");
                String consultaLog = conexion.getVariableEntorno("sql/insertarPlanesPilasARLog");
                Enumeration e = nuevoPlanesPilasAR.getParameterNames();
                String parametro,index;
                while(e.hasMoreElements()){
                    parametro = (String)e.nextElement();
                    
                    if(parametro.startsWith("plan_")){
                        index = parametro.replace("plan_", "");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        prepStmt.setString(1, vton(nuevoPlanesPilasAR.getParameter("pila_"+index)));
                        prepStmt.setString(2, vton(nuevoPlanesPilasAR.getParameter("fec_plan_"+index)));
                        prepStmt.setString(3, vton(nuevoPlanesPilasAR.getParameter("embarque_"+index)));
                        prepStmt.setString(4, vton(nuevoPlanesPilasAR.getParameter(parametro)));
                        prepStmt.setString(5, vton(nuevoPlanesPilasAR.getParameter("nom_embarque_"+index)));
                        prepStmt.setString(6, vton(nuevoPlanesPilasAR.getParameter("orden_"+index)));
                        prepStmt.setString(7, getUsrDigitador());
                        prepStmt.setString(8, vton(nuevoPlanesPilasAR.getParameter("pila_"+index)));
                        prepStmt.setString(9, vton(nuevoPlanesPilasAR.getParameter("fec_plan"+index)));
                        prepStmt.setString(10, vton(nuevoPlanesPilasAR.getParameter("embarque_"+index)));
                      
                        this.numInsertados = prepStmt.executeUpdate();
                        prepStmt.close();
                        if(this.numInsertados>0){
                            prepStmt = conexion.getPreparedStatement(consultaLog);
                            prepStmt.setString(1, vton(nuevoPlanesPilasAR.getParameter("pila_"+index)));
                            prepStmt.setString(2, vton(nuevoPlanesPilasAR.getParameter("embarque_"+index)));
                            prepStmt.setString(3, vton(nuevoPlanesPilasAR.getParameter("fec_plan_"+index)));
                            prepStmt.setString(4, "REGISTRO EL PLAN " + vton(nuevoPlanesPilasAR.getParameter(parametro)));
                            prepStmt.setString(5, getUsrDigitador());
                            prepStmt.executeUpdate();
                            prepStmt.close();
                        }
                    }
                }
                
                
                /*consulta = conexion.getVariableEntorno("sql/consultaPlanesPilasAR");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, vton(nuevoPlanesPilasAR.getParameter("fec_plan")));
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                SortedMap[] planesBuques = rsJstl.getRows();
                prepStmt.close();
                
                consulta = conexion.getVariableEntorno("sql/insertarPlanesPilasAR");
                String consultaEditar = conexion.getVariableEntorno("sql/editarPlanesPilasAR");
                String consultaEliminar = conexion.getVariableEntorno("sql/eliminarPlanesPilasAR");
                String consultaLog = conexion.getVariableEntorno("sql/insertarPlanesPilasARLog");
                
                Enumeration e = nuevoPlanesPilasAR.getParameterNames();
                String parametro;
                boolean b;
                while(e.hasMoreElements()){
                    parametro = (String)e.nextElement();
                    if(parametro.startsWith("plan_")){
                        String buque = parametro.split("_")[1];
                        String pila = parametro.split("_")[2];
                        String orden = parametro.split("_")[3];
                        b = true;
                        for(SortedMap m:planesBuques){
                            
                            if((m.get("pila").toString().equalsIgnoreCase(vton(nuevoPlanesPilasAR.getParameter("pila_"+pila))))&&
                               (m.get("embarque").toString().equalsIgnoreCase(vton(nuevoPlanesPilasAR.getParameter("embarque_"+buque))))){
                                
                                b = false;//No registrar nuevamente
                                
                                if((vton(nuevoPlanesPilasAR.getParameter(parametro)) != null)){
                                    if((!(vton(nuevoPlanesPilasAR.getParameter(parametro)).equalsIgnoreCase(m.get("tons_plan").toString())))||
                                       (!(m.get("orden").toString().equalsIgnoreCase(orden)))){
                                        prepStmt = conexion.getPreparedStatement(consultaEditar);
                                        prepStmt.setString(1, vton(nuevoPlanesPilasAR.getParameter(parametro)));
                                        prepStmt.setString(2, getUsrDigitador());
                                        prepStmt.setString(3, vton(orden));
                                        prepStmt.setString(4, vton(nuevoPlanesPilasAR.getParameter("pila_"+pila)));
                                        prepStmt.setString(5, vton(nuevoPlanesPilasAR.getParameter("fec_plan")));
                                        prepStmt.setString(6, vton(nuevoPlanesPilasAR.getParameter("embarque_"+buque)));
                                        this.numInsertados += prepStmt.executeUpdate();
                                        prepStmt.close();
                                        
                                        prepStmt = conexion.getPreparedStatement(consultaLog);
                                        prepStmt.setString(1, vton(nuevoPlanesPilasAR.getParameter("pila_"+pila)));
                                        prepStmt.setString(2, vton(nuevoPlanesPilasAR.getParameter("embarque_"+buque)));
                                        prepStmt.setString(3, vton(nuevoPlanesPilasAR.getParameter("fec_plan")));
                                        prepStmt.setString(4, "MODIFICO EL PLAN DE " +m.get("tons_plan").toString()+" A "+ vton(nuevoPlanesPilasAR.getParameter(parametro)));
                                        prepStmt.setString(5, getUsrDigitador());
                                        prepStmt.executeUpdate();
                                        prepStmt.close();
                                    }
                                }else{
                                    prepStmt = conexion.getPreparedStatement(consultaEliminar);
                                    prepStmt.setString(1, vton(nuevoPlanesPilasAR.getParameter("pila_"+pila)));
                                    prepStmt.setString(2, vton(nuevoPlanesPilasAR.getParameter("fec_plan")));
                                    prepStmt.setString(3, vton(nuevoPlanesPilasAR.getParameter("embarque_"+buque)));
                                    this.numInsertados += prepStmt.executeUpdate();
                                    prepStmt.close();
                                    
                                    prepStmt = conexion.getPreparedStatement(consultaLog);
                                    prepStmt.setString(1, vton(nuevoPlanesPilasAR.getParameter("pila_"+pila)));
                                    prepStmt.setString(2, vton(nuevoPlanesPilasAR.getParameter("embarque_"+buque)));
                                    prepStmt.setString(3, vton(nuevoPlanesPilasAR.getParameter("fec_plan")));
                                    prepStmt.setString(4, "ELIMINO EL PLAN " + m.get("tons_plan").toString());
                                    prepStmt.setString(5, getUsrDigitador());
                                    prepStmt.executeUpdate();
                                    prepStmt.close();
                                }
                            }
                        }
                        if(b && (vton(nuevoPlanesPilasAR.getParameter(parametro))!=null)){
                            prepStmt = conexion.getPreparedStatement(consulta);
                            prepStmt.setString(1, vton(nuevoPlanesPilasAR.getParameter("pila_"+pila)));
                            prepStmt.setString(2, vton(nuevoPlanesPilasAR.getParameter("fec_plan")));
                            prepStmt.setString(3, vton(nuevoPlanesPilasAR.getParameter("embarque_"+buque)));
                            prepStmt.setString(4, vton(nuevoPlanesPilasAR.getParameter(parametro)));
                            prepStmt.setString(5, vton(nuevoPlanesPilasAR.getParameter("nom_embarque_"+buque)));
                            prepStmt.setString(6, vton(orden));
                            prepStmt.setString(7, getUsrDigitador());
                            this.numInsertados += prepStmt.executeUpdate();
                            prepStmt.close();
                            
                            prepStmt = conexion.getPreparedStatement(consultaLog);
                            prepStmt.setString(1, vton(nuevoPlanesPilasAR.getParameter("pila_"+pila)));
                            prepStmt.setString(2, vton(nuevoPlanesPilasAR.getParameter("embarque_"+buque)));
                            prepStmt.setString(3, vton(nuevoPlanesPilasAR.getParameter("fec_plan")));
                            prepStmt.setString(4, "REGISTRO EL PLAN " + vton(nuevoPlanesPilasAR.getParameter(parametro)));
                            prepStmt.setString(5, getUsrDigitador());
                            prepStmt.executeUpdate();
                            prepStmt.close();
                        }
                    }
                }
                
                for(SortedMap m:planesBuques){                    
                    if(vton(nuevoPlanesPilasAR.getParameter("embarque_"+m.get("embarque").toString())) == null){
                        prepStmt = conexion.getPreparedStatement(consultaEliminar);
                        prepStmt.setString(1, m.get("pila").toString());
                        prepStmt.setString(2, vton(nuevoPlanesPilasAR.getParameter("fec_plan")));
                        prepStmt.setString(3, m.get("embarque").toString());
                        this.numInsertados += prepStmt.executeUpdate();
                        prepStmt.close();
                        
                        prepStmt = conexion.getPreparedStatement(consultaLog);
                        prepStmt.setString(1, m.get("pila").toString());
                        prepStmt.setString(2, m.get("embarque").toString());
                        prepStmt.setString(3, vton(nuevoPlanesPilasAR.getParameter("fec_plan")));
                        prepStmt.setString(4, "ELIMINO EL PLAN " + m.get("tons_plan").toString());
                        prepStmt.setString(5, getUsrDigitador());
                        prepStmt.executeUpdate();
                        prepStmt.close();
                    }
                }
                */
            }
        }catch(Exception e){
            this.msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public HttpServletRequest getNuevoPlanesPilasAR() {
        return nuevoPlanesPilasAR;
    }

    public void setUsrDigitador(String usrDigitador) {
        this.usrDigitador = usrDigitador;
    }

    public String getUsrDigitador() {
        return usrDigitador;
    }

    public void setDesLog(String desLog) {
        this.desLog = desLog;
    }

    public String getDesLog() {
        return desLog;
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
