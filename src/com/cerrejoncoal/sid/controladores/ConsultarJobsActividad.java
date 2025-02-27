package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.JobActividadBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarJobsActividad {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private Vector jobsActividad;
    private int codActividadBusqueda;
    private int numJobsConsultados;
    private String nombreJobBusqueda;
    private JobActividadBean jobActividad;
    
    public ConsultarJobsActividad() {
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

    public Vector getJobsActividad() {
        this.jobsActividad = new Vector();
        
        this.numJobsConsultados = 0;
        
        try{
            rs = null;
            /*if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaJobs");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones() + " ORDER BY SECUENCIA");
                 
                rs = prepStmt.executeQuery();
                
                JobActividadBean job = null;
                
                while(rs.next()){
                    job = new JobActividadBean();
                    job.setIdJob(rs.getString("ID_JOB"));
                    job.setNombreJob(rs.getString("NOMBRE_JOB"));
                    job.setCodActividad(rs.getInt("COD_ACTIVIDAD"));
                    job.setDesActividad(rs.getString("DES_ACTIVIDAD"));
                    job.setUltEjecucion(rs.getString("ULT_EJECUCION"));
                    job.setSigEjecucion(rs.getString("SIG_EJECUCION"));
                    job.setDbJob(rs.getString("DB_JOB"));
                    job.setEstado(rs.getString("ESTADO"));
                    job.setFallos(rs.getInt("FALLOS"));
                    
                    this.jobsActividad.add(job);
                }
                
                this.numJobsConsultados = this.jobsActividad.size();
            }*/
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return jobsActividad;
    }

    public void setCodActividadBusqueda(int codActividadBusqueda) {
        this.codActividadBusqueda = codActividadBusqueda;
        
        setCondiciones(" WHERE COD_ACTIVIDAD = " + this.codActividadBusqueda);
    }

    public int getCodActividadBusqueda() {
        return codActividadBusqueda;
    }

    public int getNumJobsConsultados() {
        return numJobsConsultados;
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


    public void setNombreJobBusqueda(String nombreJobBusqueda) {
        this.nombreJobBusqueda = nombreJobBusqueda;
    }

    public String getNombreJobBusqueda() {
        return nombreJobBusqueda;
    }

    public JobActividadBean getJobActividad() {
       setCondiciones(" WHERE ID_JOB = '" + getNombreJobBusqueda()+"'");
       
       if(getJobsActividad()!=null){
           if(this.jobsActividad.size()>0){
               jobActividad = (JobActividadBean)this.jobsActividad.get(0);
           }
       }
       return jobActividad;
    }
}
