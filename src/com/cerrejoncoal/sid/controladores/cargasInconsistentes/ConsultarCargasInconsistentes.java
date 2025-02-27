package com.cerrejoncoal.sid.controladores.cargasInconsistentes;

import com.cerrejoncoal.sid.db.Conexion;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarCargasInconsistentes {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private SortedMap[] carbonHaciaBotaderos; //Cargas de carbón hacia botaderos
    private SortedMap[] cargasOrigenPilsue; //Cargas de (1 y 6)  con origen PILSUE
    private SortedMap[] esterilPstpl; //Esteril hacia pilas, silos, trituradoras y planta de lavado
    private SortedMap[] esteril23Ptplanlava; //Cargas de estéril código de material (2 y 3)  con localización origen pilas o TPLANLAVA
    private SortedMap[] duplicadosIntransit; // Registros duplicados en la tabla intransit de PowerView
    private SortedMap[] cargasIntercar; // consulta las cargas de intercar
    private SortedMap[] rechazoNoPlantaLavado; // cargas de rechazo en ubicaciones diferentes a planta de lavado
    private SortedMap[] carbonCamiones320; // cargas de de carbon por camiones 320
    private SortedMap[] carbonerosConEsteril; // cargas de de esteril por camiones carboneros
    private SortedMap[] palasCargandoEnPilas; // cargas de palas cargando en Pilas
    private int numConsultados;
    private long shiftIndexIni,shiftIndexFin;
    
    public ConsultarCargasInconsistentes() {
        super();
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
        consulta = conexion.getVariableEntorno("sql/consultaShiftIndexProdS");
        prepStmt = conexion.getPreparedStatement(consulta);
        shiftIndexIni = 0;
        shiftIndexFin = 0;
        try{
            rs = prepStmt.executeQuery();
            if(rs.next()){
                shiftIndexIni = rs.getLong("SHIFTINDEX_INI");
                shiftIndexFin = rs.getLong("SHIFTINDEX_FIN");
            }
            rs.close();
            prepStmt.close();
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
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

    public SortedMap[] getCarbonHaciaBotaderos() {
        carbonHaciaBotaderos = null;
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaCarbonHaciaBotaderos");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1, shiftIndexIni);
                prepStmt.setLong(2, shiftIndexFin);
                prepStmt.setLong(3, shiftIndexIni);
                prepStmt.setLong(4, shiftIndexFin);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                carbonHaciaBotaderos = rsJstl.getRows();
                if(carbonHaciaBotaderos != null){
                    numConsultados = carbonHaciaBotaderos.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return carbonHaciaBotaderos;
    }

    public SortedMap[] getCargasOrigenPilsue() {
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaCargasOrigenPilsue");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1, shiftIndexIni);
                prepStmt.setLong(2, shiftIndexFin);
                prepStmt.setLong(3, shiftIndexIni);
                prepStmt.setLong(4, shiftIndexFin);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                cargasOrigenPilsue = rsJstl.getRows();
                if(cargasOrigenPilsue != null){
                    numConsultados = cargasOrigenPilsue.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return cargasOrigenPilsue;
    }

    public SortedMap[] getEsterilPstpl() {
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                /*consulta = conexion.getVariableEntorno("sql/consultaEsterilPstpl");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1, shiftIndexIni);
                prepStmt.setLong(2, shiftIndexFin);
                prepStmt.setLong(3, shiftIndexIni);
                prepStmt.setLong(4, shiftIndexFin);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                esterilPstpl = rsJstl.getRows();
                if(esterilPstpl != null){
                    numConsultados = esterilPstpl.length;
                }*/
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return esterilPstpl;
    }

    public SortedMap[] getEsteril23Ptplanlava() {
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaEsteril23Ptplanlava");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1, shiftIndexIni);
                prepStmt.setLong(2, shiftIndexFin);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                esteril23Ptplanlava = rsJstl.getRows();
                if(esteril23Ptplanlava != null){
                    numConsultados = esteril23Ptplanlava.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return esteril23Ptplanlava;
    }

    public SortedMap[] getDuplicadosIntransit() {
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaDuplicadosIntransit");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1, shiftIndexIni);
                prepStmt.setLong(2, shiftIndexFin);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                duplicadosIntransit = rsJstl.getRows();
                if(duplicadosIntransit != null){
                    numConsultados = duplicadosIntransit.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return duplicadosIntransit;
    }

    public SortedMap[] getCargasIntercar() {
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaCargasIntercar");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1, shiftIndexIni);
                prepStmt.setLong(2, shiftIndexFin);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                cargasIntercar = rsJstl.getRows();
                if(cargasIntercar != null){
                    numConsultados = cargasIntercar.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return cargasIntercar;
    }
    
    public SortedMap[] getRechazoNoPlantaLavado() {
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaRechazoNoPlantaLavado");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1, shiftIndexIni);
                prepStmt.setLong(2, shiftIndexFin);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                rechazoNoPlantaLavado = rsJstl.getRows();
                if(rechazoNoPlantaLavado != null){
                    numConsultados = rechazoNoPlantaLavado.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return rechazoNoPlantaLavado;
    }

    public SortedMap[] getCarbonCamiones320() {
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaCarbonCamiones320");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1, shiftIndexIni);
                prepStmt.setLong(2, shiftIndexFin);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                carbonCamiones320 = rsJstl.getRows();
                if(carbonCamiones320 != null){
                    numConsultados = carbonCamiones320.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return carbonCamiones320;
    }
    
    public SortedMap[] getPalasCargandoEnPilas() {
        numConsultados = 0;
        try{
            if (!conexion.isCerrada()){
                /*consulta = conexion.getVariableEntorno("sql/consultaPalasCargandoEnPilas");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1, shiftIndexIni);
                prepStmt.setLong(2, shiftIndexFin);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                palasCargandoEnPilas = rsJstl.getRows();
                if(palasCargandoEnPilas != null){
                    numConsultados = palasCargandoEnPilas.length;
                }*/
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return palasCargandoEnPilas;
    }
    
    public SortedMap[] getCarbonerosConEsteril() {
        numConsultados = 0;
        try{
            /*if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaCarbonerosConEsteril");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setLong(1, shiftIndexIni);
                prepStmt.setLong(2, shiftIndexFin);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                carbonerosConEsteril = rsJstl.getRows();
                if(carbonerosConEsteril != null){
                    numConsultados = carbonerosConEsteril.length;
                }
            }*/
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return carbonerosConEsteril;
    }
    
    
    public int getNumConsultados() {
        return numConsultados;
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
