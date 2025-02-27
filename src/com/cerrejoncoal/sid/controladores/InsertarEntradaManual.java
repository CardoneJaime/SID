package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.sql.SQLException;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.DetalleEntradaManualBean;
import com.cerrejoncoal.sid.beans.EntradaManualBean;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarEntradaManual {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private EntradaManualBean nuevaEntrada;
    private Vector nuevosDetallesEntrada;
    private int numEntradasInsertadas;
    private String msjError;
    private int ultimoCodEntrada;
    
    public InsertarEntradaManual() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setNuevaEntrada(EntradaManualBean nuevaEntrada) {
        this.nuevaEntrada = nuevaEntrada;
        this.numEntradasInsertadas = 0;
        this.msjError = "";
        
        if(this.nuevaEntrada!=null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarEntradaManual");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setInt(1,this.nuevaEntrada.getCodEntradaManual());
                    prepStmt.setString(2,this.nuevaEntrada.getTipo());
                    prepStmt.setString(3,this.nuevaEntrada.getJustificacion());
                    prepStmt.setString(4,this.nuevaEntrada.getUsrRegistro());
                    
                    this.numEntradasInsertadas = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public int getNumEntradasInsertadas() {
        return numEntradasInsertadas;
    }

    public String getMsjError() {
        return msjError;
    }
   
    public int getUltimoCodEntrada() {
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaUltCodEntradaManual");
                prepStmt = conexion.getPreparedStatement(consulta);
                 
                rs = prepStmt.executeQuery();
                if(rs.next()){
                    ultimoCodEntrada = rs.getInt("ULT_COD");
                }else{
                    ultimoCodEntrada = 0;
                }
            }
        }catch(Exception e){
            ultimoCodEntrada = -1;
            this.msjError = e.getMessage();
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }

        return ultimoCodEntrada;
    }

    public void setNuevosDetallesEntrada(Vector nuevosDetallesEntrada) {
        this.nuevosDetallesEntrada = nuevosDetallesEntrada;
        
        if(this.nuevosDetallesEntrada != null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarDetalleEntradaManual");
                    
                    int i, n = this.nuevosDetallesEntrada.size();
                    DetalleEntradaManualBean detalle = null;
                    for(i =0;i<n;i++){
                        try{
                            detalle = (DetalleEntradaManualBean)this.nuevosDetallesEntrada.get(i);
                            prepStmt = conexion.getPreparedStatement(consulta);
                            prepStmt.setInt(1,detalle.getCodEntradaManual());
                            prepStmt.setInt(2,detalle.getIdKpi());
                            prepStmt.setString(3,detalle.getDesKpi());
                            prepStmt.setDouble(4,detalle.getValorAnt());
                            prepStmt.setDouble(5,detalle.getNuevoValor());
                            prepStmt.executeUpdate();
                            
                            prepStmt.close();
                            prepStmt = null;
                        }catch(SQLException ex){
                            ex.printStackTrace();
                        }
                    }
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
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
