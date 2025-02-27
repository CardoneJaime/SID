package com.cerrejoncoal.sid.controladores.demorasEsperas;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.cerrejoncoal.sid.beans.demorasEsperas.DemoraEsperaBean;

import com.cerrejoncoal.sid.db.Conexion;

public class EditarDemoraEspera {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private String msjError;
    private int numEditadas;
    private DemoraEsperaBean demoraEsperaDiaEdicion;
    private DemoraEsperaBean demoraEsperaEdicion;
    private String fechaInicialEdicion;
    private String codigoEquipoEdicion;
    
    public EditarDemoraEspera() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public String getMsjError() {
        return msjError;
    }

    public int getNumEditadas() {
        return numEditadas;
    }

    public void setDemoraEsperaDiaEdicion(DemoraEsperaBean demoraEsperaDiaEdicion) {
        this.demoraEsperaDiaEdicion = demoraEsperaDiaEdicion;
        String auxDescripcionLog = "";
        if(this.demoraEsperaDiaEdicion != null){
            try{
                if (!conexion.isCerrada()) {
                    
                    consulta = conexion.getVariableEntorno("sql/editarDemoraEsperaDia");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,demoraEsperaDiaEdicion.getFechaInicial());
                    prepStmt.setString(2,demoraEsperaDiaEdicion.getFechaFinal());
                    
                    if((demoraEsperaDiaEdicion.getComentario() != null) && !("").equals(demoraEsperaDiaEdicion.getComentario())){
                        prepStmt.setString(3,demoraEsperaDiaEdicion.getComentario());    
                    }else{
                        prepStmt.setString(3,null); 
                    }
                    
                    prepStmt.setInt(4,demoraEsperaDiaEdicion.getMinAfectaCargue());
                    prepStmt.setInt(5,demoraEsperaDiaEdicion.getMinAfectaDescargue());
                    prepStmt.setInt(6,demoraEsperaDiaEdicion.getMinAfectaPredescargue());
                    
                    //Por defecto el nombre del embarque en NULL
                    prepStmt.setString(9,null);
                    
                    if((demoraEsperaDiaEdicion.getEmbarque()!=null)&&!("").equals(demoraEsperaDiaEdicion.getEmbarque())){
                        String auxSplit[] = demoraEsperaDiaEdicion.getEmbarque().split(" - ");
                        
                        if(auxSplit !=null){                            
                            prepStmt.setString(7,auxSplit[0]);
                            
                            //Se verifica si se dispone del embarque
                            if(auxSplit.length > 1){
                                prepStmt.setString(9,auxSplit[1]);        
                            }
                        }
                    }else{
                        prepStmt.setString(7,null);
                    }
                    
                    
                    if((demoraEsperaDiaEdicion.getNroTren() != null) && !("").equals(demoraEsperaDiaEdicion.getNroTren())){
                        prepStmt.setString(8,demoraEsperaDiaEdicion.getNroTren());    
                    }else{
                        prepStmt.setString(8,null);    
                    }
                    
                    prepStmt.setString(10,demoraEsperaDiaEdicion.getCodigoEquipo());
                    prepStmt.setString(11,demoraEsperaDiaEdicion.getNroMuelle());
                    prepStmt.setInt(12,demoraEsperaDiaEdicion.getMinAfectaMto());
                    prepStmt.setString(13,demoraEsperaDiaEdicion.getGrupo());
                    
                    prepStmt.setString(14,demoraEsperaDiaEdicion.getCodigo());
                    prepStmt.setString(15,getFechaInicialEdicion());                    
                    prepStmt.setString(16,demoraEsperaDiaEdicion.getTipo());
                    prepStmt.setString(17,getCodigoEquipoEdicion());

                    this.numEditadas = prepStmt.executeUpdate();
                    
                    if(this.numEditadas > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogDemoraEsperaDia");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        prepStmt.setString(1,demoraEsperaDiaEdicion.getUsrDigitador());
                        auxDescripcionLog += "Evento:" + demoraEsperaDiaEdicion.getCodigo() + ",";
                        auxDescripcionLog += "Tipo:" + demoraEsperaDiaEdicion.getTipo() + ",";
                        auxDescripcionLog += "Fecha inicial:" + demoraEsperaDiaEdicion.getFechaInicial() + ",";
                        auxDescripcionLog += "Fecha final:" + demoraEsperaDiaEdicion.getFechaFinal() + ",";
                        auxDescripcionLog += "Min afecta cargue:" + demoraEsperaDiaEdicion.getMinAfectaCargue() + ",";
                        auxDescripcionLog += "Min afecta descargue:" + demoraEsperaDiaEdicion.getMinAfectaDescargue() + ",";
                        auxDescripcionLog += "Min afecta predescargue:" + demoraEsperaDiaEdicion.getMinAfectaPredescargue() + ",";
                        auxDescripcionLog += "Embarque:" + demoraEsperaDiaEdicion.getEmbarque() + ",";
                        auxDescripcionLog += "Tren:" + demoraEsperaDiaEdicion.getNroTren() + ",";
                        auxDescripcionLog += "Equipo:" + demoraEsperaDiaEdicion.getCodigoEquipo() + ",";
                        auxDescripcionLog += "Muelle:" + demoraEsperaDiaEdicion.getNroMuelle() + ",";
                        auxDescripcionLog += "Grupo:" + demoraEsperaDiaEdicion.getGrupo();
                        prepStmt.setString(2,auxDescripcionLog);
                        prepStmt.setString(3,demoraEsperaDiaEdicion.getCodigo());
                        prepStmt.setString(4,demoraEsperaDiaEdicion.getTipo());
                        prepStmt.setString(5,demoraEsperaDiaEdicion.getFechaInicial());
                        prepStmt.setString(6,demoraEsperaDiaEdicion.getCodigoEquipo());
                        prepStmt.setString(7,"EDICION");
                        prepStmt.executeUpdate();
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

    public void setDemoraEsperaEdicion(DemoraEsperaBean demoraEsperaEdicion) {
        this.demoraEsperaEdicion = demoraEsperaEdicion;
        
        if(this.demoraEsperaEdicion != null){
            try{
                if (!conexion.isCerrada()) {
                    
                    consulta = conexion.getVariableEntorno("sql/editarDemoraEspera");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    
                    prepStmt.setString(1,demoraEsperaEdicion.getDescripcion());
                    prepStmt.setString(2,demoraEsperaEdicion.getTipo());
                    prepStmt.setString(3,demoraEsperaEdicion.getCodigoEquipo());
                    prepStmt.setString(4,demoraEsperaEdicion.getIndAfectaCargue());
                    prepStmt.setString(5,demoraEsperaEdicion.getIndAfectaDescargue());   
                    prepStmt.setString(6,demoraEsperaEdicion.getIndActivo());   
                    prepStmt.setString(7,demoraEsperaEdicion.getCodigo());
                    
                    this.numEditadas = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
        
    }

    public void setFechaInicialEdicion(String fechaInicialEdicion) {
        this.fechaInicialEdicion = fechaInicialEdicion;
    }

    public String getFechaInicialEdicion() {
        return fechaInicialEdicion;
    }

    public void setCodigoEquipoEdicion(String codigoEquipoEdicion) {
        this.codigoEquipoEdicion = codigoEquipoEdicion;
    }

    public String getCodigoEquipoEdicion() {
        return codigoEquipoEdicion;
    }
}
