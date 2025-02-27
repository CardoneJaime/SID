package com.cerrejoncoal.sid.db;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import java.util.Date;

import javax.naming.InitialContext;
import javax.sql.DataSource;

public class Conexion {

    private Connection con;
    private String nombreDb;
    private boolean cerrarConexion;
    private String variableEntorno;
    private boolean cerrada;
    private boolean conectar;
    private String msjError;
    private String usuario;
    private String url;
    
    public Conexion() {
        this.setNombreDb("DBSID");
    }
    
    public void setConectar(boolean conectar) {
        this.conectar = conectar;
        if (conectar){
            setCerrarConexion(true);
            InitialContext ic = null;
            
            try {
                ic = new InitialContext();
                DataSource ds = (DataSource)ic.lookup(this.getNombreDb());
                con = ds.getConnection();
                //System.out.println("El usuario "+getUsuario()+" genero una conexion a las " + (new Date()).toString()+". Url: " + getUrl());
            } catch (Exception e) {
                this.msjError = e.getMessage();
                e.printStackTrace();
            } finally {
                try {
                    if (ic != null)
                        ic.close();
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
        }
    }
        
    public Statement getStatement() {
        try {
            return con.createStatement();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public String getVariableEntorno(String nombreVariable) {

        InitialContext ic = null;
        variableEntorno = null;
        
        try {
            ic = new InitialContext();
            variableEntorno = (String)ic.lookup("java:comp/env/"+nombreVariable);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (ic != null)
                    ic.close();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
        return variableEntorno;
    }

    public PreparedStatement getPreparedStatement(String sentencia) {
        if(!isCerrada()){
            try {
                //System.out.println("El usuario "+getUsuario()+" genero un cursor (pstmt) a las " + (new Date()).toString()+". Url: " + getUrl());
                return con.prepareStatement(sentencia);
            } catch (Exception sqlex) {
                System.err.println("Error Preparando Sentencia: " + sqlex.getCause()+". Consulta: "+sentencia);
            }
        }
        return null;
    }
    
    public PreparedStatement getPreparedStatementScroll(String sentencia) {
        if(!isCerrada()){
            try {
                //System.out.println("El usuario "+getUsuario()+" genero un cursor (scroll) a las " + (new Date()).toString()+". Url: " + getUrl());
                return con.prepareStatement(sentencia,ResultSet.TYPE_SCROLL_SENSITIVE);
            } catch (SQLException sqlex) {
                System.err.println("Error Preparando Sentencia: " + sqlex.getCause());
            }
        }
        return null;
    }
    
    public CallableStatement getCallableStatement(String sentencia) {
        if(!isCerrada()){
            try {
                //System.out.println("El usuario "+getUsuario()+" genero un cursor (stmt) a las " + (new Date()).toString()+". Url: " + getUrl());
                return con.prepareCall(sentencia);
            } catch (SQLException sqlex) {
                System.err.println("Error Preparando Sentencia: " + sqlex.getCause());
            }
        }
        return null;
    }
    
    public boolean isCerrada() {
        try {
            cerrada = con.isClosed();
        } catch (Exception e) {
            e.printStackTrace();
            cerrada = false;
        }
        return  cerrada;
    }

    public void setCerrarConexion(boolean cerrarConexion) {
        this.cerrarConexion = cerrarConexion;
        if (this.cerrarConexion){
            try {
                if(this.con!=null){
                    if(!this.con.isClosed()){
                        this.con.close();
                        //System.out.println("El usuario "+getUsuario()+" cerro la conexion a las " + (new Date()).toString()+". Url: " + getUrl());
                        this.con = null;
                    }
                }    
            } catch (Exception e) {    
                System.out.println("Error: " + e.getMessage());
            }
        }
    }

    public boolean isCerrarConexion() {
        try {
            cerrarConexion = con.isClosed();
        } catch (SQLException e) {
            cerrarConexion = true;
        }
        return cerrarConexion;
    }

    public String getNombreDb() {
        return nombreDb;
    }

    public void setNombreDb(String nombreDb) {
        this.nombreDb = "java:comp/env/jdbc/"+nombreDb+"DS";
    }

    public void setMsjError(String msjError) {
        this.msjError = msjError;
    }

    public void setUsuario(String usuario) {
        this.usuario = usuario;
    }

    public String getUsuario() {
        return usuario;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public String getUrl() {
        return url;
    }
}
