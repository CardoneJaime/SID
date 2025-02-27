package com.cerrejoncoal.sid.controladores.trenesExcepcion;

import com.cerrejoncoal.sid.beans.homogenizacionBuques.HomogenizacionBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.SortedMap;
import java.util.Vector;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarTrenesExcepcion {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String fechaBusqueda;
    private SortedMap[] trenesExcepcion;
    private SortedMap[] trenesCarboneros;
    private SortedMap[] trenesSuministro;
    private String trenBusqueda;
    private String fechaDesde;
    private String fechaHasta;
    private int numConsultados;
    
    public ConsultarTrenesExcepcion() {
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

    public int getNumConsultados() {
        return numConsultados;
    }

    public SortedMap[] getTrenesExcepcion() {
        trenesExcepcion = null;
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultarTrenesExcepcionC");
                if(getFechaDesde() != null){condiciones += " AND CAST(DRP.ATD AS DATE) >= CAST('"+getFechaDesde()+" AS DATE)";};
                if(getFechaHasta() != null){condiciones += " AND TRUNC(DRP.ATD) <= CAST('"+getFechaHasta()+"AS DATE)";};
                if(getTrenBusqueda() != null){condiciones += " AND TRENES.COD_TREN = TRIM(UPPER('"+getTrenBusqueda()+"'))";};
                
                consulta += " GROUP BY CONCAT(CONVERT(VARCHAR(10),DRP.ATD,101),' ',CONVERT(VARCHAR(5),DRP.ATD,24)), TRENES.COD_TREN, TRENES.COMENTARIOS, TRENES.USR_CREACION,TRENES.FEC_CREACION \n";
                consulta += " UNION \n";
                
                consulta += conexion.getVariableEntorno("sql/consultarTrenesExcepcionS");
                if(getFechaDesde() != null){condiciones += " AND CAST(SRP.ATD AS DATE) >= CAST('"+getFechaDesde()+" AS DATE)";};
                if(getFechaHasta() != null){condiciones += " AND CAST(SRP.ATD AS DATE) <= CAST('"+getFechaHasta()+" AS DATE)";};
                if(getTrenBusqueda() != null){condiciones += " AND TRENES.COD_TREN = TRIM(UPPER('"+getTrenBusqueda()+"'))";};
                
                consulta += " GROUP BY CONCAT(CONVERT(VARCHAR(10),SRP.ATD,101),' ',CONVERT(VARCHAR(5),SRP.ATD,24)), TRENES.COD_TREN, TRENES.COMENTARIOS, TRENES.USR_CREACION,TRENES.FEC_CREACION";
                
                prepStmt = conexion.getPreparedStatement(consulta);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                trenesExcepcion = rsJstl.getRows();
                if(trenesExcepcion != null){
                    numConsultados = trenesExcepcion.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return trenesExcepcion;
    }

    public void setTrenBusqueda(String trenBusqueda) {
        this.trenBusqueda = trenBusqueda;
    }

    public String getTrenBusqueda() {
        return trenBusqueda;
    }

    public void setFechaDesde(String fechaDesde) {
        this.fechaDesde = fechaDesde;
    }

    public String getFechaDesde() {
        return fechaDesde;
    }

    public void setFechaHasta(String fechaHasta) {
        this.fechaHasta = fechaHasta;
    }

    public String getFechaHasta() {
        return fechaHasta;
    }

    public void setTrenesCarboneros(SortedMap[] trenesCarboneros) {
        this.trenesCarboneros = trenesCarboneros;
    }

    public SortedMap[] getTrenesCarboneros() {
        trenesCarboneros = null;
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                /*consulta = conexion.getVariableEntorno("sql/consultarTrenesCarbonerosMinetrak");
                condiciones = "";
                if(getFechaDesde() != null){condiciones += " AND TRUNC(DRP.ATD) >= TO_DATE('"+getFechaDesde()+"','MM/DD/YYYY')";};
                if(getFechaHasta() != null){condiciones += " AND TRUNC(DRP.ATD) <= TO_DATE('"+getFechaHasta()+"','MM/DD/YYYY')";};
                if(getTrenBusqueda() != null){condiciones += " AND SUBSTR(TO_CHAR(D.NAME),1,50) = TRIM(UPPER('"+getTrenBusqueda()+"'))";};
                
                condiciones += " GROUP BY DRP.ATD, SUBSTR(TO_CHAR(D.NAME),1,50) ORDER BY DRP.ATD";
                prepStmt = conexion.getPreparedStatement(consulta + condiciones);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                trenesCarboneros = rsJstl.getRows();
                if(trenesCarboneros != null){
                    numConsultados = trenesCarboneros.length;
                }*/
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return trenesCarboneros;
    }

    public void setTrenesSuministro(SortedMap[] trenesSuministro) {
        this.trenesSuministro = trenesSuministro;
    }

    public SortedMap[] getTrenesSuministro() {
        trenesSuministro = null;
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                /*condiciones = "";
                consulta = conexion.getVariableEntorno("sql/consultarTrenesSuministroMinetrak");
                if(getFechaDesde() != null){condiciones += " AND TRUNC(SRP.ATD) >= TO_DATE('"+getFechaDesde()+"','MM/DD/YYYY')";};
                if(getFechaHasta() != null){condiciones += " AND TRUNC(SRP.ATD) <= TO_DATE('"+getFechaHasta()+"','MM/DD/YYYY')";};
                if(getTrenBusqueda() != null){condiciones += " AND SUBSTR(TO_CHAR(S.NAME),1,50) = TRIM(UPPER('"+getTrenBusqueda()+"'))";};
                
                condiciones += " GROUP BY SRP.ATD, SUBSTR(TO_CHAR(S.NAME),1,50) ORDER BY SRP.ATD";
                
                prepStmt = conexion.getPreparedStatement(consulta + condiciones);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                trenesSuministro = rsJstl.getRows();
                if(trenesSuministro != null){
                    numConsultados = trenesSuministro.length;
                }*/
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return trenesSuministro;
    }
}
