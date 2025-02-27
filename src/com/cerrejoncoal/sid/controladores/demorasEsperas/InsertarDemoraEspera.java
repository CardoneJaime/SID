package com.cerrejoncoal.sid.controladores.demorasEsperas;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.demorasEsperas.DemoraEsperaBean;

import com.cerrejoncoal.sid.beans.demorasEsperas.VagonBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.util.Enumeration;

import javax.servlet.http.HttpServletRequest;

public class InsertarDemoraEspera {
    
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private String msjError;
    private int numInsertadas;
    private DemoraEsperaBean nuevaDemoraEsperaDia;
    private DemoraEsperaBean nuevaDemoraEspera;
    private HttpServletRequest nuevosVagonesFallaApertura;
    private VagonBean nuevoVagonEspera;
    private String nuevoCodVagon;
    private String nuevaCodFalla;
    private String usrDigitador;
    
    public InsertarDemoraEspera() {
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

    public int getNumInsertadas() {
        return numInsertadas;
    }

    public void setNuevaDemoraEsperaDia(DemoraEsperaBean nuevaDemoraEsperaDia) {
        this.nuevaDemoraEsperaDia = nuevaDemoraEsperaDia;
        String auxDescripcionLog = "";
        if(this.nuevaDemoraEsperaDia != null){
            try{
                if (!conexion.isCerrada()) {
                    
                    consulta = conexion.getVariableEntorno("sql/insertarDemoraEsperaDia");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,nuevaDemoraEsperaDia.getCodigo());
                    prepStmt.setString(2,nuevaDemoraEsperaDia.getDescripcion());
                    prepStmt.setString(3,nuevaDemoraEsperaDia.getFechaInicial());
                    prepStmt.setString(4,nuevaDemoraEsperaDia.getFechaFinal());
                    
                    if((nuevaDemoraEsperaDia.getComentario() != null) && !("").equals(nuevaDemoraEsperaDia.getComentario())){
                        prepStmt.setString(5,nuevaDemoraEsperaDia.getComentario());    
                    }else{
                        prepStmt.setString(5,null);    
                    }
                    
                    prepStmt.setString(6,nuevaDemoraEsperaDia.getTipo());
                    prepStmt.setInt(7,nuevaDemoraEsperaDia.getMinAfectaCargue());
                    prepStmt.setInt(8,nuevaDemoraEsperaDia.getMinAfectaDescargue());
                    prepStmt.setInt(9,nuevaDemoraEsperaDia.getMinAfectaPredescargue());
                   
                    //Por defecto el nombre del embarque en NULL
                    prepStmt.setString(13,null);
                    if((nuevaDemoraEsperaDia.getEmbarque()!=null)&&!("").equals(nuevaDemoraEsperaDia.getEmbarque())){
                        String auxSplit[] = nuevaDemoraEsperaDia.getEmbarque().split(" - ");
                        
                        if(auxSplit !=null){                            
                            prepStmt.setString(10,auxSplit[0]);
                            
                            //Se verifica si se dispone del embarque
                            if(auxSplit.length > 1){
                                prepStmt.setString(13,auxSplit[1]);        
                            }
                        }
                    }else{
                        prepStmt.setString(10,null);
                    }
                                        
                    if((nuevaDemoraEsperaDia.getNroTren() != null) && !("").equals(nuevaDemoraEsperaDia.getNroTren())){
                        prepStmt.setString(11,nuevaDemoraEsperaDia.getNroTren());    
                    }else{
                        prepStmt.setString(11,null);    
                    }
                    prepStmt.setString(12,nuevaDemoraEsperaDia.getCodigoEquipo());
                    prepStmt.setString(14,nuevaDemoraEsperaDia.getNroMuelle());
                    prepStmt.setInt(15,nuevaDemoraEsperaDia.getMinAfectaMto());
                    prepStmt.setString(16,nuevaDemoraEsperaDia.getGrupo());
                                        
                    this.numInsertadas = prepStmt.executeUpdate();
                    
                    if(this.numInsertadas > 0){
                        prepStmt.close();
                        consulta = conexion.getVariableEntorno("sql/insertarLogDemoraEsperaDia");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        prepStmt.setString(1,nuevaDemoraEsperaDia.getUsrDigitador());
                        auxDescripcionLog += "Evento:" + nuevaDemoraEsperaDia.getCodigo() + ",";
                        auxDescripcionLog += "Tipo:" + nuevaDemoraEsperaDia.getTipo() + ",";
                        auxDescripcionLog += "Fecha inicial:" + nuevaDemoraEsperaDia.getFechaInicial() + ",";
                        auxDescripcionLog += "Fecha final:" + nuevaDemoraEsperaDia.getFechaFinal() + ",";
                        auxDescripcionLog += "Min afecta cargue:" + nuevaDemoraEsperaDia.getMinAfectaCargue() + ",";
                        auxDescripcionLog += "Min afecta descargue:" + nuevaDemoraEsperaDia.getMinAfectaDescargue() + ",";
                        auxDescripcionLog += "Min afecta predescargue:" + nuevaDemoraEsperaDia.getMinAfectaPredescargue() + ",";
                        auxDescripcionLog += "Min afecta mantenimiento:" + nuevaDemoraEsperaDia.getMinAfectaMto() + ",";
                        auxDescripcionLog += "Embarque:" + nuevaDemoraEsperaDia.getEmbarque() + ",";
                        auxDescripcionLog += "Tren:" + nuevaDemoraEsperaDia.getNroTren() + ",";
                        auxDescripcionLog += "Equipo:" + nuevaDemoraEsperaDia.getCodigoEquipo() + ",";
                        auxDescripcionLog += "Muelle:" + nuevaDemoraEsperaDia.getNroMuelle() + ",";
                        auxDescripcionLog += "Grupo:" + nuevaDemoraEsperaDia.getGrupo();
                        prepStmt.setString(2,auxDescripcionLog);
                        prepStmt.setString(3,nuevaDemoraEsperaDia.getCodigo());
                        prepStmt.setString(4,nuevaDemoraEsperaDia.getTipo());
                        prepStmt.setString(5,nuevaDemoraEsperaDia.getFechaInicial());
                        prepStmt.setString(6,nuevaDemoraEsperaDia.getCodigoEquipo());
                        prepStmt.setString(7,"INSERCION");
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

    public void setNuevaDemoraEspera(DemoraEsperaBean nuevaDemoraEspera) {
        this.nuevaDemoraEspera = nuevaDemoraEspera;
        
        if(this.nuevaDemoraEspera != null){
            try{
                if (!conexion.isCerrada()) {
                    
                    consulta = conexion.getVariableEntorno("sql/insertarDemoraEspera");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    prepStmt.setString(1,nuevaDemoraEspera.getCodigo());
                    prepStmt.setString(2,nuevaDemoraEspera.getDescripcion());
                    prepStmt.setString(3,nuevaDemoraEspera.getTipo());
                    prepStmt.setString(4,nuevaDemoraEspera.getCodigoEquipo());
                    prepStmt.setString(5,nuevaDemoraEspera.getIndAfectaCargue());
                    prepStmt.setString(6,nuevaDemoraEspera.getIndAfectaDescargue());                    
                                        
                    this.numInsertadas = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public void setNuevoVagonEspera(VagonBean nuevoVagonEspera) {
        this.nuevoVagonEspera = nuevoVagonEspera;
        this.numInsertadas = 0;
        nuevoCodVagon = "";
        if(this.nuevoVagonEspera != null){
            try{
                if (!conexion.isCerrada()) {
                    consulta = conexion.getVariableEntorno("sql/codVagonEsperaDia");
                    prepStmt = conexion.getPreparedStatement(consulta);
                    rs = prepStmt.executeQuery();
                    while(rs.next()){
                        nuevoCodVagon = rs.getString("COD_VAGON");
                    }
                    rs.close();
                    prepStmt.close();
                    if(nuevoCodVagon.length()>0){
                        consulta = conexion.getVariableEntorno("sql/insertarVagonEsperaDia");
                        prepStmt = conexion.getPreparedStatement(consulta);
                        prepStmt.setString(1,nuevoCodVagon);
                        prepStmt.setString(2,nuevoVagonEspera.getCodEvento());
                        prepStmt.setString(3,nuevoVagonEspera.getFechaEvento());
                        prepStmt.setString(4,nuevoVagonEspera.getCodEquipo());
                        prepStmt.setInt(5,nuevoVagonEspera.getNroVagon());
                        prepStmt.setString(6,nuevoVagonEspera.getComentarios());
                        prepStmt.setString(7,nuevoVagonEspera.getUsrDigitador());
                    }
                    this.numInsertadas = prepStmt.executeUpdate();
                }
            }catch(Exception e){
                this.msjError = e.getMessage();
                //e.printStackTrace();
            }finally{
                cerrarCursor();
            }
        }
    }

    public VagonBean getNuevoVagonEspera() {
        return nuevoVagonEspera;
    }

    public void setNuevoCodVagon(String nuevoCodVagon) {
        this.nuevoCodVagon = nuevoCodVagon;
    }

    public String getNuevoCodVagon() {
        return nuevoCodVagon;
    }

    public void setNuevaCodFalla(String nuevaCodFalla) {
        this.nuevaCodFalla = nuevaCodFalla;
        try{
            if (!conexion.isCerrada()&&(nuevaCodFalla != null)&&(getNuevoCodVagon() != null)) {
                
                consulta = conexion.getVariableEntorno("sql/insertarFallaVagonEsperaDia");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,nuevoCodVagon);
                prepStmt.setString(2,nuevaCodFalla);
                prepStmt.setString(3,nuevoVagonEspera.getUsrDigitador());
                this.numInsertadas = prepStmt.executeUpdate();
            }
        }catch(Exception e){
            this.msjError = e.getMessage();
            //e.printStackTrace();
        }finally{
            cerrarCursor();
        }
    }

    public String getNuevaCodFalla() {
        return nuevaCodFalla;
    }

    public void setNuevosVagonesFallaApertura(HttpServletRequest nuevosVagonesFallaApertura) {
        this.nuevosVagonesFallaApertura = nuevosVagonesFallaApertura;
        this.msjError = null;
        this.numInsertadas = 0;
        
        try{
            if ((nuevosVagonesFallaApertura != null)&&(!conexion.isCerrada())){
                consulta = conexion.getVariableEntorno("sql/codVagonFallaApertura");
                prepStmt = conexion.getPreparedStatement(consulta);
                rs = prepStmt.executeQuery();
                long nuevoCodVagonFalla = 0;
                while(rs.next()){
                    nuevoCodVagonFalla = rs.getLong("COD_VAGON");
                }
                rs.close();
                prepStmt.close();
                if(nuevoCodVagonFalla > 0){
                    consulta = conexion.getVariableEntorno("sql/insertarVagonFallaApertura");
                    String consultaFalla = conexion.getVariableEntorno("sql/insertarFallaVagonFallaApertura");
                    String auxIndex = "";
                    Enumeration e;
                    String parametro = "";
                    for(e = nuevosVagonesFallaApertura.getParameterNames();e.hasMoreElements();){
                        parametro=(String)e.nextElement();
                        if(parametro.startsWith("nro_vagon_")&&(vton(nuevosVagonesFallaApertura.getParameter(parametro))!=null)){
                            auxIndex = parametro.replaceFirst("nro_vagon_","");
                            prepStmt = conexion.getPreparedStatement(consulta);
                            prepStmt.setLong(1,nuevoCodVagonFalla);
                            prepStmt.setString(2,vton(nuevosVagonesFallaApertura.getParameter(parametro)));
                            prepStmt.setString(3,nuevosVagonesFallaApertura.getParameter("fec_evento_" + auxIndex)+" " +nuevosVagonesFallaApertura.getParameter("hor_evento_" + auxIndex));
                            prepStmt.setString(4,nuevosVagonesFallaApertura.getParameter("nro_tren_" + auxIndex));
                            prepStmt.setString(5,nuevosVagonesFallaApertura.getParameter("comentarios_" + auxIndex));
                            prepStmt.setString(6,getUsrDigitador());
                            if(prepStmt.executeUpdate() > 0){
                                cerrarCursor();
                                numInsertadas ++;
                                if(vton(nuevosVagonesFallaApertura.getParameter("causas_" + auxIndex))!=null){
                                    String aux[]= nuevosVagonesFallaApertura.getParameter("causas_" + auxIndex).split(",");
                                    for(String causa:aux){
                                        prepStmt = conexion.getPreparedStatement(consultaFalla);
                                        prepStmt.setLong(1,nuevoCodVagonFalla);
                                        prepStmt.setString(2,causa);
                                        prepStmt.setString(3,getUsrDigitador());
                                        prepStmt.executeUpdate();
                                        cerrarCursor();
                                    }
                                }
                            }
                            cerrarCursor();
                            nuevoCodVagonFalla++;
                        }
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

    public HttpServletRequest getNuevosVagonesFallaApertura() {
        return nuevosVagonesFallaApertura;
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

    public void setUsrDigitador(String usrDigitador) {
        this.usrDigitador = usrDigitador;
    }

    public String getUsrDigitador() {
        return usrDigitador;
    }
}
