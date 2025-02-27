package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.sql.SQLException;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.DetalleEndosoBean;
import com.cerrejoncoal.sid.beans.EndosoBean;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarEndoso {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private EndosoBean nuevoEndoso;
    private int numEndososInsertados;
    private Vector nuevosDetallesEndoso;
    private String msjError;
    private int ultimoCodEndoso;
    
    public InsertarEndoso() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setNuevoEndoso(EndosoBean nuevoEndoso) {
        this.nuevoEndoso = nuevoEndoso;
        
        this.numEndososInsertados = 0;
        this.msjError = "";
        
        if(this.nuevoEndoso!=null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarEndoso");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setInt(1,this.nuevoEndoso.getCodEndoso());
                    prepStmt.setInt(2,this.nuevoEndoso.getCodActividad());
                    prepStmt.setString(3,this.nuevoEndoso.getComentarios());
                    prepStmt.setString(4,this.nuevoEndoso.getIndValido());
                    prepStmt.setString(5,this.nuevoEndoso.getUsrEndoso());
                    
                    this.numEndososInsertados = prepStmt.executeUpdate(); 
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public int getNumEndososInsertados() {
        return numEndososInsertados;
    }
    
    public int getUltimoCodEndoso() {
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaUltCodEndoso");
                prepStmt = conexion.getPreparedStatement(consulta);
                 
                rs = prepStmt.executeQuery();
                if(rs.next()){
                    ultimoCodEndoso = rs.getInt("ULT_COD");
                }else{
                    ultimoCodEndoso = 0;
                }
            }
        }catch(Exception e){
            ultimoCodEndoso = -1;
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }

        return ultimoCodEndoso;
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

    public String getMsjError() {
        return msjError;
    }


    public void setNuevosDetallesEndoso(Vector nuevosDetallesEndoso) {
        this.nuevosDetallesEndoso = nuevosDetallesEndoso;
        
        if(this.nuevosDetallesEndoso != null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/insertarDetalleEndoso");
                    int i, n = this.nuevosDetallesEndoso.size();
                    DetalleEndosoBean detalle = null;
                    for(i =0;i<n;i++){
                        try{
                            detalle = (DetalleEndosoBean)this.nuevosDetallesEndoso.get(i); 
                            prepStmt = conexion.getPreparedStatement(consulta);
                            prepStmt.setInt(1,detalle.getCodEndoso());
                            prepStmt.setInt(2,detalle.getIdKpi());
                            prepStmt.setString(3,detalle.getDesKpi());
                            prepStmt.setDouble(4,detalle.getValorKpi());
                            prepStmt.setString(5,detalle.getIdKpi2());
                            
                            prepStmt.executeUpdate();
                            
                            prepStmt.close();
                            prepStmt = null;
                        }catch(SQLException ex){
                            ex.printStackTrace();
                        }
                    }
                }
            }catch(Exception e){
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }
}
