package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.beans.ExtLimiteEndosoBean;

import com.cerrejoncoal.sid.db.Conexion;

public class InsertarExtLimiteEndoso {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private ExtLimiteEndosoBean nuevaExtLimiteEndoso;
    private int numExtInsertados;
    private int ultimoCodExt;
    private String msjError;
    
    
    public InsertarExtLimiteEndoso() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setNuevaExtLimiteEndoso(ExtLimiteEndosoBean nuevaExtLimiteEndoso) {
        this.nuevaExtLimiteEndoso = nuevaExtLimiteEndoso;
        
        this.numExtInsertados = 0;
        this.msjError = "";
        
        if(this.nuevaExtLimiteEndoso != null){
            try{
                if (!conexion.isCerrada()) {
                    this.nuevaExtLimiteEndoso.setCodExtension(getUltimoCodExt()+1);
                    if(this.nuevaExtLimiteEndoso.getCodExtension()>0){
                        consulta = conexion.getVariableEntorno("sql/insertarExtLimiteEndoso");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        
                        prepStmt.setInt(1,this.nuevaExtLimiteEndoso.getCodExtension());
                        prepStmt.setInt(2,this.nuevaExtLimiteEndoso.getCodLimiteEndoso());
                        prepStmt.setString(3,this.nuevaExtLimiteEndoso.getFechaKpi());
                        prepStmt.setString(4,this.nuevaExtLimiteEndoso.getHoraExtLimite());
                        prepStmt.setString(5,this.nuevaExtLimiteEndoso.getJustificacion());
                        prepStmt.setString(6,this.nuevaExtLimiteEndoso.getUsrRegistro());
                        prepStmt.setInt(7,this.nuevaExtLimiteEndoso.getCodCausa());
                        
                        this.numExtInsertados = prepStmt.executeUpdate();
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

    public ExtLimiteEndosoBean getNuevaExtLimiteEndoso() {
        return nuevaExtLimiteEndoso;
    }

    public int getNumExtInsertados() {
        return numExtInsertados;
    }

    public String getMsjError() {
        return msjError;
    }
    
    public int getUltimoCodExt() {
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaUltCodExtLimite");
                prepStmt = conexion.getPreparedStatement(consulta);
                 
                rs = prepStmt.executeQuery();
                if(rs.next()){
                    ultimoCodExt = rs.getInt("ULT_COD");
                }else{
                    ultimoCodExt = 0;
                }
            }
        }catch(Exception e){
            ultimoCodExt = -1;
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }

        return ultimoCodExt;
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
