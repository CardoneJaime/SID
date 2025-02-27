package com.cerrejoncoal.sid.controladores.planesPlantas;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.planesPlantas.PlantaMimsBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarPlantasMims {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private PreparedStatement prepStmt;
    private String fechaInicioBusqueda;
    private String fechaFinBusqueda;
    private Vector plantasTrituracionMims;
    private Vector plantaLavadoMims;
    
    public ConsultarPlantasMims() {
    }

    public void setConexion(Conexion conexion) {
        this.conexion = conexion;
    }

    public Conexion getConexion() {
        return conexion;
    }

    public void setFechaInicioBusqueda(String fechaInicioBusqueda) {
        this.fechaInicioBusqueda = fechaInicioBusqueda;
    }

    public String getFechaInicioBusqueda() {
        return fechaInicioBusqueda;
    }

    public void setFechaFinBusqueda(String fechaFinBusqueda) {
        this.fechaFinBusqueda = fechaFinBusqueda;
    }

    public String getFechaFinBusqueda() {
        return fechaFinBusqueda;
    }

    public Vector getPlantasTrituracionMims() {
        this.plantasTrituracionMims = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()) {
                
               /* consulta = conexion.getVariableEntorno("sql/consultaPlantasTrituracionMims");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaInicioBusqueda());
                prepStmt.setString(2,getFechaFinBusqueda());
                prepStmt.setString(3,getFechaInicioBusqueda());
                prepStmt.setString(4,getFechaFinBusqueda());
                PlantaMimsBean planta = null;
                
                rs = prepStmt.executeQuery();
                
                while(rs.next()){
                    planta = new PlantaMimsBean();
                    planta.setEquipo(rs.getString("EQUIPO"));
                    planta.setDesEquipo(rs.getString("DES_EQUIPO"));
                    planta.setFecha(rs.getString("FECHA"));
                    planta.setTurno(rs.getString("TURNO"));
                    planta.setTonsTrituradas(rs.getString("TONS_TRITURADAS"));
                    planta.setRata(rs.getString("RATA"));
                    
                    this.plantasTrituracionMims.add(planta);
                }*/
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return plantasTrituracionMims;
    }

    public Vector getPlantaLavadoMims() {
        this.plantaLavadoMims = new Vector();
        
        try{
            rs = null;
            /*if (!conexion.isCerrada()) {
                consulta = conexion.getVariableEntorno("sql/consultaPlantaLavadoMims");
                prepStmt = conexion.getPreparedStatement(consulta);
                prepStmt.setString(1,getFechaInicioBusqueda());
                prepStmt.setString(2,getFechaFinBusqueda());
                
                PlantaMimsBean planta = null;
                
                rs = prepStmt.executeQuery();
                
                while(rs.next()){
                    planta = new PlantaMimsBean();
                    planta.setEquipo(rs.getString("EQUIPO"));
                    planta.setDesEquipo(rs.getString("DES_EQUIPO"));
                    planta.setFecha(rs.getString("FECHA"));
                    planta.setTurno(rs.getString("TURNO"));
                    planta.setTonsAlimentadas(rs.getString("TONS_ALIMENTADAS"));
                    planta.setPorcRecuperacion(rs.getString("PORC_RECUPERACION"));
                    planta.setTonsLavadas(rs.getString("TONS_LAVADAS"));
                    planta.setRata(rs.getString("RATA"));
                    
                    this.plantaLavadoMims.add(planta);
                }
            }*/
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return plantaLavadoMims;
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
