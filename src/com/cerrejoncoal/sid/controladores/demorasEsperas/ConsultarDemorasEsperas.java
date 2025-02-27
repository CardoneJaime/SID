package com.cerrejoncoal.sid.controladores.demorasEsperas;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;


import com.cerrejoncoal.sid.beans.demorasEsperas.DemoraEsperaBean;

import com.cerrejoncoal.sid.beans.demorasEsperas.VagonBean;
import com.cerrejoncoal.sid.db.Conexion;

import java.util.SortedMap;

import javax.servlet.jsp.jstl.sql.Result;
import javax.servlet.jsp.jstl.sql.ResultSupport;

public class ConsultarDemorasEsperas {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private String fechaBusqueda;
    private DemoraEsperaBean demoraEspera;
    private Vector demorasEsperas;
    private Vector demorasEsperasDia;
    private Vector vagonesEsperasDia;
    private String codigoEquipoBusqueda;
    private String tipoBusqueda;
    private String nroVagonBusqueda;
    private SortedMap[] log;
    private SortedMap[] listadoCausasVagon;
    private SortedMap[] fallasVagon;
    private SortedMap[] vagonesFallaApertura;
    private SortedMap[] locomotorasMtk;
    private SortedMap[] fallasVagonFallaApertura;
    private SortedMap[] paretoVagones;
    private int numVagonesConsultados;
    private int numConsultados;
    
    public ConsultarDemorasEsperas() {
        setCondiciones("");
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setFechaBusqueda(String fechaBusqueda) {
        this.fechaBusqueda = fechaBusqueda;
    }

    public String getFechaBusqueda() {
        return fechaBusqueda;
    }

    public DemoraEsperaBean getDemoraEspera() {
        return demoraEspera;
    }

    public Vector getDemorasEsperas() {
        this.demorasEsperas = new Vector();
        numConsultados = 0;
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaDemorasEsperas");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones()+ " ORDER BY DES_EVNT");
                
                rs = prepStmt.executeQuery();
                
                DemoraEsperaBean demora = null;
                
                while(rs.next()){
                    demora = new DemoraEsperaBean();
                    demora.setCodigo(rs.getString("CODIGO"));
                    demora.setDescripcion(rs.getString("DESCRIPCION"));
                    demora.setTipo(rs.getString("TIPO"));
                    demora.setDesEquipo(rs.getString("DES_EQUIPO"));
                    demora.setCodigoEquipo(rs.getString("CODIGO_EQUIPO"));
                    demora.setIndAfectaCargue(rs.getString("IND_AFECTA_CARGUE"));
                    demora.setIndAfectaDescargue(rs.getString("IND_AFECTA_DESCARGUE"));
                    demora.setIndActivo(rs.getString("IND_ACTIVO"));
                    this.demorasEsperas.add(demora);
                }
                this.numConsultados = this.demorasEsperas.size();
                
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return demorasEsperas;
    }

    public void setCodigoEquipoBusqueda(String codigoEquipoBusqueda) {
        this.codigoEquipoBusqueda = codigoEquipoBusqueda;
    }

    public String getCodigoEquipoBusqueda() {
        return codigoEquipoBusqueda;
    }

    public Vector getDemorasEsperasDia() {
        this.demorasEsperasDia = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaDemorasEsperasDia");
                
                if(getFechaBusqueda()!=null){
                    setCondiciones(" AND EVENTOS.FEC_INICIAL BETWEEN CAST('"+getFechaBusqueda()+" 06:00:00' AS DATETIME) AND (CAST('"+getFechaBusqueda()+ " 05:59:59' AS DATETIME ) + 1)"
                                  + getCondiciones());  
                }
                
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones() + " ORDER BY EVENTOS.FEC_INICIAL,EVENTOS.FEC_FINAL ASC");
                
                rs = prepStmt.executeQuery();
                
                DemoraEsperaBean demora = null;
                
                while(rs.next()){
                    demora = new DemoraEsperaBean();
                    demora.setCodigo(rs.getString("CODIGO"));
                    demora.setDescripcion(rs.getString("DESCRIPCION"));
                    demora.setFechaInicial(rs.getString("FECHA_INICIAL"));
                    demora.setFechaFinal(rs.getString("FECHA_FINAL"));
                    demora.setComentario(rs.getString("COMENTARIO"));
                    demora.setTipo(rs.getString("TIPO"));
                    demora.setMinAfectaCargue(rs.getInt("MIN_AFECTA_CARGUE"));
                    demora.setMinAfectaDescargue(rs.getInt("MIN_AFECTA_DESCARGUE"));
                    demora.setMinAfectaPredescargue(rs.getInt("MIN_AFECTA_PREDESCARGUE"));
                    demora.setMinAfectaMto(rs.getInt("MIN_AFECTA_MTO"));
                    demora.setEmbarque(rs.getString("EMBARQUE"));
                    demora.setNomEmbarque(rs.getString("NOM_EMBARQUE"));
                    demora.setNroTren(rs.getString("NRO_TREN"));
                    demora.setCodigoEquipo(rs.getString("COD_EQUIPO"));
                    demora.setDesEquipo(rs.getString("DES_EQUIPO"));
                    demora.setLocomotoras(rs.getString("LOCOMOTORAS"));
                    demora.setNroMuelle(rs.getString("NRO_MUELLE"));
                    demora.setGrupo(rs.getString("GRUPO"));
                    this.demorasEsperasDia.add(demora);
                }
                this.numConsultados = this.demorasEsperasDia.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return demorasEsperasDia;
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

    public void setCondiciones(String condiciones) {
        this.condiciones = condiciones;
    }

    public String getCondiciones() {
        return condiciones;
    }

    public void setTipoBusqueda(String tipoBusqueda) {
        this.tipoBusqueda = tipoBusqueda;
    }

    public String getTipoBusqueda() {
        return tipoBusqueda;
    }

    public Vector getVagonesEsperasDia() {
        try{
            rs = null;
            vagonesEsperasDia = new Vector();
            this.numConsultados = 0;
            if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaVagonesEsperasDia");
                if(getFechaBusqueda() != null){
                    setCondiciones(" AND FEC_EVENTO = CAST('"+getFechaBusqueda()+"' AS DATETIME)" + getCondiciones());  
                }
                if(getCodigoEquipoBusqueda() != null){
                 //   setCondiciones(" AND FEC_EQUIPO = '"+getFechaBusqueda()+"' " + getCondiciones());  
                }
                
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                
                rs = prepStmt.executeQuery();
                
                VagonBean vagon = null;
                
                while(rs.next()){
                    vagon = new VagonBean();
                    vagon.setCodVagon(rs.getString("COD_VAGON"));
                    vagon.setFechaEvento(rs.getString("FEC_EVENTO"));
                    vagon.setCodEquipo(rs.getString("COD_EQUIPO"));
                    vagon.setNroVagon(rs.getInt("NRO_VAGON"));
                    vagon.setUsrDigitador(rs.getString("USR_DIGITADOR"));
                    vagon.setFecDigitacion(rs.getString("FEC_DIGITACION"));
                    vagon.setComentarios(rs.getString("COMENTARIOS"));
                    
                    this.vagonesEsperasDia.add(vagon);
                }
                
                this.numConsultados = this.vagonesEsperasDia.size();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return vagonesEsperasDia;
    }

    public int getNumVagonesConsultados() {
        return numVagonesConsultados;
    }

    public SortedMap[] getLog() {
        this.log = null;
        
        try{
            rs = null;
            if (!conexion.isCerrada()&&(this.getFechaBusqueda() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaLogDemoraEsperas");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaBusqueda());
                
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                log = rsJstl.getRows();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return log;
    }
    
    public SortedMap[] getListadoCausasVagon() {
        this.listadoCausasVagon = null;
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaListadoFallasVagon");
                prepStmt = conexion.getPreparedStatement(consulta);
                
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                listadoCausasVagon = rsJstl.getRows();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return listadoCausasVagon;
    }
    
    public SortedMap[] getFallasVagon() {
        this.fallasVagon = null;
        
        try{
            rs = null;
            if (!conexion.isCerrada()&&(this.getNroVagonBusqueda() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaFallasVagonesEsperasDia");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, this.getNroVagonBusqueda());
                
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                fallasVagon = rsJstl.getRows();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return fallasVagon;
    }

    public void setNroVagonBusqueda(String nroVagonBusqueda) {
        this.nroVagonBusqueda = nroVagonBusqueda;
    }

    public String getNroVagonBusqueda() {
        return nroVagonBusqueda;
    }

    public int getNumConsultados() {
        return numConsultados;
    }

    public SortedMap[] getVagonesFallaApertura() {
        try{
            rs = null;
            numConsultados = 0;
            vagonesFallaApertura = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultarVagonesFallaApertura");
                
                if(getFechaBusqueda() != null){
                    condiciones += (" AND CAST(FEC_EVENTO AS DATE) = CAST('"+getFechaBusqueda()+"','MM/DD/YYYY')");  
                }
                if(getCodigoEquipoBusqueda() != null){
                    condiciones += (" AND LOCOMOTORA = '"+getFechaBusqueda()+"'");  
                }
                if(getNroVagonBusqueda() != null){
                    condiciones += (" AND COD_VAGON = "+getNroVagonBusqueda());  
                }
                prepStmt = conexion.getPreparedStatement(consulta + condiciones);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                vagonesFallaApertura = rsJstl.getRows();
                if(vagonesFallaApertura != null){
                    numConsultados = vagonesFallaApertura.length;
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return vagonesFallaApertura;
    }

    public void setLog(SortedMap[] log) {
        this.log = log;
    }

    public SortedMap[] getLocomotorasMtk() {
        try{
            rs = null;
            if (!conexion.isCerrada()&&(getFechaBusqueda() != null)){
                consulta = conexion.getVariableEntorno("sql/consultarTrenesCarbonerosMinetrak");
                if(getFechaBusqueda().length()==10){
                    condiciones = " AND CAST(DRP.ATD AS DATE) = CAST('"+getFechaBusqueda()+" AS DATE')";
                }else{ 
                    condiciones = " AND TRUNC(DRP.ATD) >= (TRUNC(SYSDATE) - " + getFechaBusqueda() + ") ";
                }
                condiciones += " GROUP BY DRP.ATD, SUBSTRIG(TO_CHAR(D.NAME),1,50) ORDER BY DRP.ATD";
                prepStmt = conexion.getPreparedStatement(consulta + condiciones);
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                
                /*consulta = conexion.getVariableEntorno("sql/consultaLocomotorasMtk");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaBusqueda());
                prepStmt.setString(2, getFechaBusqueda());
                
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());*/
                
                locomotorasMtk = rsJstl.getRows();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return locomotorasMtk;
    }

    public SortedMap[] getFallasVagonFallaApertura() {
        this.fallasVagonFallaApertura = null;
        try{
            rs = null;
            if (!conexion.isCerrada()&&(this.getNroVagonBusqueda() != null)){
                consulta = conexion.getVariableEntorno("sql/consultaFallasVagonesFallaDescargue");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, this.getNroVagonBusqueda());
                
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                fallasVagonFallaApertura = rsJstl.getRows();
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return fallasVagonFallaApertura;
    }

    public SortedMap[] getParetoVagones() {
        this.paretoVagones = null;
        try{
            rs = null;
            if (!conexion.isCerrada()){
                /*consulta = conexion.getVariableEntorno("sql/consultarParetoVagones");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1, getFechaBusqueda());
                prepStmt.setString(2,getCodigoEquipoBusqueda());
                prepStmt.setString(3, getFechaBusqueda());
                prepStmt.setString(4,getCodigoEquipoBusqueda());
                
                Result rsJstl = ResultSupport.toResult(prepStmt.executeQuery());
                paretoVagones = rsJstl.getRows();
                if(paretoVagones != null){
                    this.numConsultados = paretoVagones.length;
                }*/
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        return paretoVagones;
    }
}
