package com.cerrejoncoal.sid.controladores.planesMDC;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Enumeration;

import javax.servlet.http.HttpServletRequest;

public class EditarPlanesMDC {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private int numEditados;
    private String msjError;
    private HttpServletRequest editarPlanesDiarios;
    private String usrEdicion;
    private String desLog;
    
    public EditarPlanesMDC() {
        super();
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public int getNumEditados() {
        return numEditados;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setEditarPlanesDiarios(HttpServletRequest editarPlanesDiarios) {
        this.editarPlanesDiarios = editarPlanesDiarios;
        this.numEditados = 0;
        this.msjError = "";
        String auxIndex = "";
        String consultaI = conexion.getVariableEntorno("sql/insertarPlanesDiariosAjustadosMDC");
        String consultaE = conexion.getVariableEntorno("sql/editarPlanesDiariosAjustadosMDC");
        
        String consultaLog = conexion.getVariableEntorno("sql/insertarPlanesDiariosAjustadosMDCLog");
        
        try{
            Enumeration e;
            String parametro = "";
            for(e = editarPlanesDiarios.getParameterNames();e.hasMoreElements();){
                parametro=(String)e.nextElement();
                if(parametro.startsWith("vlr_plan_")&&(vton(editarPlanesDiarios.getParameter(parametro))!=null)){
                    auxIndex = parametro.replaceFirst("vlr_plan_","");
                    if(parametro != null){
                        if(editarPlanesDiarios.getParameter("material_"+auxIndex)!=null){
                            //EDITAR
                            
                            prepStmt = conexion.getPreparedStatement(consultaE);
                            prepStmt.setString(1,vton(editarPlanesDiarios.getParameter(parametro)));
                            prepStmt.setString(2,vton(editarPlanesDiarios.getParameter("tipoPlan")));
                            prepStmt.setString(3,vton(auxIndex));
                            prepStmt.setString(4,vton(editarPlanesDiarios.getParameter("fechaPlan")));
                            prepStmt.setString(5,vton(editarPlanesDiarios.getParameter(parametro)));
                            if(prepStmt.executeUpdate() > 0){
                                numEditados ++;
                                //Insertar log de edicion
                                try{
                                    cerrarCursor();
                                    prepStmt = conexion.getPreparedStatement(consultaLog);
                                    prepStmt.setString(1, getUsrEdicion());
                                    prepStmt.setString(2, "Cambio a " + editarPlanesDiarios.getParameter(parametro));
                                    prepStmt.setString(3, "EDICION");
                                    prepStmt.setString(4, vton(editarPlanesDiarios.getParameter("fechaPlan")));
                                    prepStmt.setString(5, editarPlanesDiarios.getParameter("tipoPlan"));
                                    prepStmt.setString(6, auxIndex);
                                    prepStmt.executeUpdate();
                                }catch(Exception ex){
                                    ex.printStackTrace();
                                }finally{
                                    cerrarCursor();
                                }
                            }
                        }else{
                            //INSERTAR
                            prepStmt = conexion.getPreparedStatement(consultaI);
                            prepStmt.setString(1,vton(editarPlanesDiarios.getParameter("fechaPlan")));
                            prepStmt.setString(2,vton(editarPlanesDiarios.getParameter("tipoPlan")));
                            prepStmt.setString(3,vton(editarPlanesDiarios.getParameter("fechaPlan")));
                            prepStmt.setString(4,vton(auxIndex));
                            prepStmt.setString(5,vton(editarPlanesDiarios.getParameter(parametro)));
                            prepStmt.setString(6,vton(editarPlanesDiarios.getParameter("fechaPlan")));
                            prepStmt.setString(7,vton(editarPlanesDiarios.getParameter("fechaPlan")));
                            if(prepStmt.executeUpdate() > 0){
                                numEditados ++;
                                //Insertar log de insercion
                                try{
                                    cerrarCursor();
                                    prepStmt = conexion.getPreparedStatement(consultaLog);
                                    prepStmt.setString(1, getUsrEdicion());
                                    prepStmt.setString(2, "Registro " + editarPlanesDiarios.getParameter(parametro));
                                    prepStmt.setString(3, "INSERCION");
                                    prepStmt.setString(4, vton(editarPlanesDiarios.getParameter("fechaPlan")));
                                    prepStmt.setString(5, editarPlanesDiarios.getParameter("tipoPlan"));
                                    prepStmt.setString(6, auxIndex);
                                    prepStmt.executeUpdate();
                                }catch(Exception ex){
                                    ex.printStackTrace();
                                }finally{
                                    cerrarCursor();
                                }
                            }
                        }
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

    public HttpServletRequest getEditarPlanesDiarios() {
        return editarPlanesDiarios;
    }

    public void setUsrEdicion(String usrEdicion) {
        this.usrEdicion = usrEdicion;
    }

    public String getUsrEdicion() {
        return usrEdicion;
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
