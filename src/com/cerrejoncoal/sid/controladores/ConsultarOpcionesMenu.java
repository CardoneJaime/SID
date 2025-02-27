package com.cerrejoncoal.sid.controladores;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.Vector;

import com.cerrejoncoal.sid.beans.OpcionMenuBean;

import com.cerrejoncoal.sid.db.Conexion;

public class ConsultarOpcionesMenu {
    private Conexion conexion;
    private ResultSet rs;
    private String consulta;
    private String condiciones;
    private PreparedStatement prepStmt;
    private Vector opcionesMenu;
    private Vector allOpcionesMenu;
    private String htmlMenu;
    private String usuarioBusqueda;
    
    public ConsultarOpcionesMenu() {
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

    public Vector getOpcionesMenu() {
        this.opcionesMenu = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaOpcionesMenu");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                prepStmt.setString(1,getUsuarioBusqueda());
                
                rs = prepStmt.executeQuery();
                OpcionMenuBean opcion = null;
                
                while(rs.next()){
                    opcion = new OpcionMenuBean();
                    
                    opcion.setCodOpcion(rs.getInt("COD_OPCION"));
                    opcion.setCodOpcionSup(rs.getInt("COD_OPCION_SUP"));
                    opcion.setDesOpcion1(rs.getString("DES_OPCION1"));
                    opcion.setDesOpcion2(rs.getString("DES_OPCION2"));
                    opcion.setDesOpcion3(rs.getString("DES_OPCION3"));
                    opcion.setCodActividad(rs.getInt("COD_ACTIVIDAD"));
                    opcion.setUrlDestino(rs.getString("URL_DESTINO"));
                    opcion.setPos(rs.getInt("POS"));
                    opcion.setActivo(rs.getString("ACTIVO"));
                    opcion.setPublico(rs.getString("PUBLICO"));
                    
                    opcionesMenu.add(opcion);
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return opcionesMenu;
    }
    
    public Vector getAllOpcionesMenu() {
        this.allOpcionesMenu = new Vector();
        
        try{
            rs = null;
            if (!conexion.isCerrada()){
                consulta = conexion.getVariableEntorno("sql/consultaAllOpcionesMenu");
                prepStmt = conexion.getPreparedStatement(consulta + getCondiciones());
                
                rs = prepStmt.executeQuery();
                OpcionMenuBean opcion = null;
                
                while(rs.next()){
                    opcion = new OpcionMenuBean();
                    
                    opcion.setCodOpcion(rs.getInt("COD_OPCION"));
                    opcion.setCodOpcionSup(rs.getInt("COD_OPCION_SUP"));
                    opcion.setDesOpcion1(rs.getString("DES_OPCION1"));
                    opcion.setDesOpcion2(rs.getString("DES_OPCION2"));
                    opcion.setDesOpcion3(rs.getString("DES_OPCION3"));
                    opcion.setCodActividad(rs.getInt("COD_ACTIVIDAD"));
                    opcion.setUrlDestino(rs.getString("URL_DESTINO"));
                    opcion.setPos(rs.getInt("POS"));
                    opcion.setActivo(rs.getString("ACTIVO"));
                    opcion.setPublico(rs.getString("PUBLICO"));
                    
                    allOpcionesMenu.add(opcion);
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            cerrarCursor();
        }
        
        return allOpcionesMenu;
    }

    public String getHtmlMenu() {
        if(this.opcionesMenu == null){
            this.getOpcionesMenu();
        }

        this.htmlMenu="";

        if(opcionesMenu!=null){
            int i,n=this.opcionesMenu.size();

            OpcionMenuBean opc=null;
            String auxClase = "";
            for(i=0;i<n;i++){
                opc=(OpcionMenuBean)opcionesMenu.get(i);
                if(opc.getCodOpcion()==opc.getCodOpcionSup()){
                   if(this.htmlMenu.length()==0){
                       auxClase = " class = 'first'";
                   }else{
                       auxClase = " class = 'MenuBarItemSubmenu'";
                   }
                   this.htmlMenu+="<li>"+
                                    "<a href=\""+opc.getUrlDestino()+"\" id=\"opc"+opc.getCodOpcion()+"\" " +auxClase+ ">"+
                                       opc.getDesOpcion1()+
                                    "</a>"+
                                    getHtmlSubMenu(opcionesMenu, opc.getCodOpcion())+
                                   "</li>";
                }
            }
            
            if(this.htmlMenu.length()>0){
               this.htmlMenu=""  +
                             "" +
                             "" +
                             "" +
                             "" +
                             "           <ul id=\"menu\" class=\"MenuBarHorizontal\">" +
                                             htmlMenu +
                             "           </ul>" +
                             "" +
                             "" +
                             "" +
                             "";
                this.htmlMenu = this.htmlMenu + " <script type=\"text/javascript\">"+ 
                        "var MenuBar1 = new Spry.Widget.MenuBar(\"menu\", {imgDown:\"SpryMenuBarDownHover.gif\", imgRight:\"SpryMenuBarRightHover.gif\"});"+
                        "</script>" ;
            }
        }
        
        return htmlMenu;
    }

    public void setUsuarioBusqueda(String usuarioBusqueda) {
        this.usuarioBusqueda = usuarioBusqueda;
    }

    public String getUsuarioBusqueda() {
        return usuarioBusqueda;
    }
    
    private String getHtmlSubMenu(Vector opciones,int codOpcionSup){
        String subMenu="";
        if(opciones!=null){

            int i,n=opciones.size();
            
            OpcionMenuBean opc=null;

            for(i=0;i<n;i++){
                opc=(OpcionMenuBean)opciones.get(i);
                if((opc.getCodOpcionSup()==codOpcionSup)&&(opc.getCodOpcion()!=codOpcionSup)){
                    subMenu+="<li><a href=\""+opc.getUrlDestino()+"\">"+opc.getDesOpcion1()+"</a></li> ";
                }
            }
            if(subMenu.length()>0){
                subMenu="<ul>"+subMenu+"</ul>";
            }
        }
        return subMenu;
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
