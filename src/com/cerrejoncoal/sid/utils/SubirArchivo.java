package com.cerrejoncoal.sid.utils;

import java.io.InputStream;

import java.util.Iterator;
import java.util.List;
import java.util.SortedMap;
import java.util.TreeMap;

import javax.servlet.http.HttpServletRequest;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileItemFactory;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

public class SubirArchivo {
    private HttpServletRequest request;
    private SortedMap parametrosFrm;
    private String msjError;
    private int numArchivosGrabados;
    private FileItemFactory factory;
    private ServletFileUpload upload;
    private String nomParametro;
    private String valorParametro;
    private List items;
    private String extAdjunto;
    
    public SubirArchivo() {
        factory = new DiskFileItemFactory();
        upload = new ServletFileUpload(factory);
    }

    public HttpServletRequest getRequest() {
        return request;
    }

    public void setRequest(HttpServletRequest request) {
        this.request = request;
        
        if(this.request != null){
            
            parametrosFrm = new TreeMap();
            this.msjError = "";
            
            if(ServletFileUpload.isMultipartContent(request)){
                try {
                    items = upload.parseRequest(request);
                    Iterator iter = items.iterator();
                    String nomArchivo = "";
                    String ext;
                    numArchivosGrabados = 0;
                    
                    while (iter.hasNext()) {
                        FileItem item = (FileItem) iter.next();
                        
                        if (!item.isFormField()){
                            try {
                                if(item.getName() != null){
                                    if(item.getName().trim().length() > 0){
                                        getParametrosFrm().put(item.getFieldName(), item.getInputStream());
                                        numArchivosGrabados++;
                                    }
                                }
                            } catch (Exception e) {
                                this.msjError += e.getMessage();
                                e.printStackTrace();
                            }
                        } else{
                            getParametrosFrm().put(item.getFieldName(), item.getString());
                        }
                    }
                } catch (FileUploadException e) {
                    this.msjError += e.getMessage();
                    e.printStackTrace();
                }
            }
        }
    }
    /*
    public String getDirectorio() {
        return directorio;
    }

    public void setDirectorio(String directorio) {
        this.directorio = directorio;

        this.directorio = this.directorio.replace('\\', '/');
        if (this.directorio.charAt(this.directorio.length() - 1) != '/')
            this.directorio += "/";
    }

    public String getPrefijo() {
        return prefijo;
    }

    public void setPrefijo(String prefijo) {
        this.prefijo = prefijo;
    }

    public boolean isNombresAleatorios() {
        return nombresAleatorios;
    }

    public void setNombresAleatorios(boolean nombresAleatorios) {
        this.nombresAleatorios = nombresAleatorios;
    }
    */
    public String getMsjError() {
        return msjError;
    }
    
    public int getNumArchivosGrabados() {
        return numArchivosGrabados;
    }

    public SortedMap getParametrosFrm() {
        return parametrosFrm;
    }

    public String getNomParametro() {
        return nomParametro;
    }

    public String getValorParametro() {
        valorParametro = null;
        
        if((nomParametro != null) && (parametrosFrm != null)){
            valorParametro = (String)parametrosFrm.get(nomParametro);
        }
        return valorParametro;
    }
    
    public InputStream getInputStreamParametro() {
        valorParametro = null;
        
        if((nomParametro != null) && (parametrosFrm != null)){
            return (InputStream)parametrosFrm.get(nomParametro);
        }
        return null;
    }

    public void setNomParametro(String nomParametro) {
        this.nomParametro = nomParametro;
    }
   
    public void setExtAdjunto(String extAdjunto) {
        this.extAdjunto = extAdjunto;
    }

    public String getExtAdjunto() {
        return extAdjunto;
    }
}
