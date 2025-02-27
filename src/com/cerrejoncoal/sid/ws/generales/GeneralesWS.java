package com.cerrejoncoal.sid.ws.generales;


import com.cerrejoncoal.sid.ws.generales.generalerpws.GeneralERPWebService;
import com.cerrejoncoal.sid.ws.generales.generalerpws.GeneralERPWebService_Service;
import com.cerrejoncoal.sid.ws.generales.generalerpws.enviarcorreoadjuntos.Request;

import com.cerrejoncoal.sid.ws.generales.generalerpws.enviarcorreoadjuntos.Response;

import weblogic.xml.crypto.wss.WSSecurityContext;

import java.io.BufferedReader;
import java.io.File;

import java.io.FileInputStream;

import java.io.FileReader;

import java.io.InputStream;
import java.io.InputStreamReader;

import java.net.URL;

import java.security.cert.X509Certificate;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Enumeration;

import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.ResourceBundle;

import javax.servlet.ServletRequest;

import javax.xml.ws.BindingProvider;

import javax.xml.ws.soap.AddressingFeature;

import org.apache.commons.io.IOUtils;

import weblogic.security.SSL.TrustManager;

import weblogic.wsee.jws.jaxws.owsm.SecurityPoliciesFeature;
import weblogic.wsee.security.unt.ClientUNTCredentialProvider;

import weblogic.xml.crypto.wss.provider.CredentialProvider;

public class GeneralesWS {
    
    private String mailRemitente;
    private String mailAsunto;
    private String mailMensaje;
    private List<String> mailPara;
    private String para;
    private String cc;
    private List<String> mailCc;
    private ServletRequest parametrosMail;
    private GeneralERPWebService generalERPWebService;
    
    private boolean enviarMail;
    private String msjError;
    private String rutaAdjunto;
    private InputStream archivoAdjunto;
    private InputStream archivoContenido;
    private String rutaContenido;
    private String htmlContenido;
    private String mimeTypeAdjunto;
    private String nombreAdjunto;
    private List<String> rutaAdjuntoL;
    private List<String> mimeTypeAdjuntoL;
    private List<String> nombreAdjuntoL;
    private List<InputStream> archivoAdjuntoL;
    private List<InputStream> archivoContenidoL;
    private List<String> rutaContenidoL;
    private int importancia;
    
    public GeneralesWS() throws Exception{
        setMailRemitente("");
        setMailAsunto("");
        setMailMensaje("");
        setImportancia(3);
        mimeTypeAdjuntoL = new LinkedList<String>();
        rutaAdjuntoL = new LinkedList<String>();
        nombreAdjuntoL = new LinkedList<String>();
        archivoAdjuntoL = new LinkedList<InputStream>();
        archivoContenidoL = new LinkedList<InputStream>();
        rutaContenidoL = new LinkedList<String>();
        
        //ResourceBundle res = ResourceBundle.getBundle("parametrosgrales");
        //String usuariorWS = res.getString("UsernameWSSid");
        //String passwordWS = res.getString("PasswordWSSid");
        
        //String usuariorWS = "JSUARE4";
        //String passwordWS = "loRA261@";
        
      /*  GeneralERPWebService_Service generalERPWebService_Service = new GeneralERPWebService_Service();
        generalERPWebService = generalERPWebService_Service.getGeneralERP();*/
        
        //ResourceBundle res = ResourceBundle.getBundle("parametrosgrales");
        AddressingFeature feature = new AddressingFeature(true, false);
        GeneralERPWebService_Service generalERPWebService_Service = new GeneralERPWebService_Service();
        generalERPWebService = generalERPWebService_Service.getGeneralERP(feature);
        List<CredentialProvider> credProviders = new ArrayList<CredentialProvider>(); 
        //String userName=res.getString("UsernameWSSid");
        //String userPswd=res.getString("PasswordWSSid") ;
        String userName="JSUARE4";
        String userPswd="loRA261@" ;
        CredentialProvider  cp = new ClientUNTCredentialProvider(userName.getBytes(), userPswd.getBytes()); 
        credProviders.add(cp); 
        Map<String, Object> requestContext = ((BindingProvider) generalERPWebService).getRequestContext();
        requestContext.put(WSSecurityContext.CREDENTIAL_PROVIDER_LIST, credProviders);
        requestContext.put(WSSecurityContext.TRUST_MANAGER, new TrustManager() {
            public boolean certificateCallback(X509Certificate[] chain, int validateErr) {return true;}
        });
        
    }
    
    public void setEnviarMail(boolean enviarMail) {
        this.enviarMail = enviarMail;
        String auxLine = "";
        boolean leer = false;
        
        if((this.enviarMail) && (getMailRemitente().length()>0) && (getMailAsunto().length()>0)){
            if(getMailPara() != null){
                if(getMailPara().size() > 0){
                    try{
                        List<byte[]> bfL = new LinkedList<byte[]>();
                        InputStreamReader isr = null;
                        int swArc = 0;
                        int swHtm = 0;
                        File f = null;
                        byte bf[] = null;
                        for (int i=0;i<archivoAdjuntoL.size();i++){
                            
                            bf = IOUtils.toByteArray(archivoAdjuntoL.get(i));
                            bfL.add(bf);
                            swArc = 1;
                            }  
                        if (swArc == 0){
                            for (int j=0;j<rutaAdjuntoL.size();j++){
                                if(rutaAdjuntoL.get(j) != null){
                                    if(rutaAdjuntoL.get(j).toUpperCase().startsWith("HTTP")){
                                        URL urlAdj = new URL(rutaAdjuntoL.get(j));
                                        InputStream is = urlAdj.openStream();
                                        bf = IOUtils.toByteArray(is);
                                        is.read(bf);
                                        is.close();
                                    }else{
                                        f = new File(rutaAdjuntoL.get(j));
                                        bf = new byte[(int) f.length()];
                                        FileInputStream fis = new FileInputStream(f);
                                        fis.read(bf);
                                        fis.close();
                                    }
                                }
                                bfL.add(bf);
                            }
                        }
                        
                            if(getArchivoContenido() != null){
                                isr = new InputStreamReader(getArchivoContenido(),"UTF-8");
                            }else{
                                if(getRutaContenido() != null){
                                    if(getRutaContenido().toUpperCase().startsWith("HTTP")){
                                        URL urlHtml = new URL(getRutaContenido());
                                        InputStream is = urlHtml.openStream();
                                        isr = new InputStreamReader(is,"UTF-8");
                                    }else{
                                        FileInputStream fishtml = new FileInputStream(new File(getRutaContenido()));
                                        isr = new InputStreamReader(fishtml,"UTF-8");
                                    }
                                }
                            }
                            
                            if(isr != null){
                                BufferedReader br = new BufferedReader(isr);
                                this.mailMensaje="";
                                StringBuilder sb = new StringBuilder("");
                                auxLine = br.readLine();
                                while(br.ready()){
                                    if(auxLine != null){
                                        if(auxLine.toUpperCase().indexOf("<HTML>") >= 0){
                                            leer = true;
                                        }
                                   
                                        if(auxLine.toUpperCase().indexOf("</HTML>") >= 0){
                                            auxLine = auxLine.replaceAll("á", "&aacute;").replaceAll("é", "&eacute;").replaceAll("í", "&iacute;").replaceAll("ó", "&oacute;").replaceAll("ú", "&uacute;");
                                            auxLine = auxLine.replaceAll("Á", "&Aacute;").replaceAll("É", "&Eacute;").replaceAll("Í", "&Iacute;").replaceAll("Ó", "&Oacute;").replaceAll("Ú", "&Uacute;");
                                            auxLine = auxLine.replaceAll("Ñ", "&Ntilde;").replaceAll("ñ", "&ntilde;");
                                            auxLine = auxLine.replaceAll("=3D", "=").replaceAll("=EF=BB=BF", "").replaceAll("=C3=B3", "&oacute;").replaceAll("=C3=AD", "&iacute;").replaceAll("=C3=A9", "&eacute;");
                                            auxLine = auxLine.replaceAll("=C3=93", "&Oacute;").replaceAll("=C3=A1", "&aacute;").replaceAll("=C3=BA", "&uacute;").replaceAll("=C3=B1", "&ntilde;");
                                            sb.append(auxLine);
                                            if(auxLine.toUpperCase().indexOf("<IMG") >= 0){
                                                int ini = sb.indexOf("<IMG");
                                                int fin = sb.indexOf(">",ini)+1;
                                                
                                                sb.delete(ini, fin);
                                            }
                                            
                                            //this.mailMensaje += auxLine;
                                            leer = false;
                                        }
                                        if(leer){
                                            auxLine = auxLine.replaceAll("á", "&aacute;").replaceAll("é", "&eacute;").replaceAll("í", "&iacute;").replaceAll("ó", "&oacute;").replaceAll("ú", "&uacute;");
                                            auxLine = auxLine.replaceAll("Á", "&Aacute;").replaceAll("É", "&Eacute;").replaceAll("Í", "&Iacute;").replaceAll("Ó", "&Oacute;").replaceAll("Ú", "&Uacute;");
                                            auxLine = auxLine.replaceAll("Ñ", "&Ntilde;").replaceAll("ñ", "&ntilde;");
                                            auxLine = auxLine.replaceAll("=3D", "").replaceAll("=EF=BB=BF", "").replaceAll("=C3=B3", "&oacute;").replaceAll("=C3=AD", "&iacute;").replaceAll("=C3=A9", "&eacute;");
                                            sb.append(auxLine);
                                            if(auxLine.toUpperCase().indexOf("<IMG") >= 0){
                                                int ini = sb.indexOf("<IMG");
                                                int fin = sb.indexOf(">",ini)+1;
                                                
//                                                sb.delete(ini, fin);
                                            }
                                        }
                                    }
                                    auxLine = br.readLine();
                                }
                                
                                this.mailMensaje = sb.toString();
                                System.out.println(this.mailMensaje);
                                br.close();
                                //fr.close();
                                isr.close();
                            }else{
                                this.mailMensaje = getHtmlContenido();
                            }  
                        
                            
                                Request payload = new Request();
                                payload.setSremitente(getMailRemitente());
                                payload.setSasuntocorreo(getMailAsunto());
                                payload.setScontenido(getMailMensaje());
                                payload.getSdestinatariospara().addAll(getMailPara());
                                //payload.setSmimetypeAdjunto(getMimeTypeAdjunto());
                                payload.getSmimetypeAdjunto().addAll(getMimeTypeAdjuntoL());
                                //payload.setSnombreAdjunto(getNombreAdjunto());
                                payload.getSnombreAdjunto().addAll(getNombreAdjuntoL());
                                payload.setSimportancia(getImportancia());
                            
                                payload.getBinombreAdjunto().addAll(bfL);
                            
                                if(getMailCc() != null){
                                    payload.getSdestinatarioscopia().addAll(getMailCc());
                                }
                                Response r = generalERPWebService.enviarCorreoAdjuntos(payload);
                                System.out.println(r.getMessage().getIcodigoerror() + ": "+r.getMessage().getSmensajeerror());
                                //msjError = getMailMensaje();
                            //}
                    
                        }catch(Exception e){
                        msjError = e.getMessage();
                        e.printStackTrace();
                    }
                }
            }
        }
    }
    
    public void setParametrosMail(ServletRequest parametrosMail) {
        this.parametrosMail = parametrosMail;
        
        try{
            if(this.parametrosMail != null){
                if(parametrosMail.getParameter("mail_remitente") != null){
                    setMailRemitente(parametrosMail.getParameter("mail_remitente"));
                }
                
                if(parametrosMail.getParameter("mail_asunto") != null){
                    setMailAsunto(parametrosMail.getParameter("mail_asunto"));
                }
                
                if(parametrosMail.getParameter("mail_mensaje") != null){
                    setMailMensaje(parametrosMail.getParameter("mail_mensaje"));
                }
                
                if(parametrosMail.getParameter("mails_para") != null){
                    setMailPara(Arrays.asList(parametrosMail.getParameter("mails_para").split(";")));
                }
                else{
                    Enumeration e = null;
                    String parametro = "";
                    
                    String para = "";
                    String cc = "";
                    
                    for(e=parametrosMail.getParameterNames();e.hasMoreElements();){
                        parametro=(String)e.nextElement();
                        
                        if(parametro.startsWith("mail_para_")){
                            if(para.length()>0){
                                para = para + ";";
                            }
                            para += parametro.replaceFirst("mail_para_","");
                        }
                        
                        if(parametro.startsWith("mail_cc_")){
                            if(cc.length()>0){
                                cc = cc + ";";
                            }
                            cc += parametro.replaceFirst("mail_para_","");
                        }
                    }
                    
                    if(para.length()>0){
                        setMailPara(Arrays.asList(para.split(";")));
                    }else{
                        setMailPara(null);
                    }
                    
                    if(cc.length()>0){
                        setMailCc(Arrays.asList(cc.split(";")));
                    }else{
                        setMailCc(null);
                    }
                }
            }
        }catch(Exception e){
            e.printStackTrace();
        }
    }

    public ServletRequest getParametrosMail() {
        return parametrosMail;
    }
    
    public void setMailRemitente(String mailRemitente) {
        this.mailRemitente = mailRemitente;
    }

    public String getMailRemitente() {
        if(mailRemitente == null){
            mailRemitente = "";
        }
        return mailRemitente;
    }

    public void setMailAsunto(String mailAsunto) {
        this.mailAsunto = mailAsunto;
    }

    public String getMailAsunto() {
        if(mailAsunto == null){
            mailAsunto = "";
        }
        return mailAsunto;
    }

    public void setMailMensaje(String mailMensaje) {
        this.mailMensaje = mailMensaje;
    }

    public String getMailMensaje() {
        if(mailMensaje == null){
            mailMensaje = "";
        }
        return mailMensaje;
    }

    public void setMailPara(List<String> mailPara) {
        this.mailPara = mailPara;
    }

    public List<String> getMailPara() {
        return mailPara;
    }

    public void setMailCc(List<String> mailCc) {
        this.mailCc = mailCc;
    }

    public List<String> getMailCc() {
        return mailCc;
    }

    public String getMsjError() {
        return msjError;
    }

    public void setPara(String para) {
        this.para = para;
        mailPara = new LinkedList<String>();
        if(para.indexOf(";")>-1){
            setMailPara(Arrays.asList(para.split(";")));
        }else{
            mailPara.add(para);
        }
    }

    public String getPara() {
        return para;
    }
    
    public void setCc(String cc) {
        this.cc = cc;
        mailCc = new LinkedList<String>();
        mailCc.add(cc);
    }

    public String getCc() {
        return cc;
    }

    public void setRutaAdjunto(String rutaAdjunto) {
        this.rutaAdjunto = rutaAdjunto;
        
        rutaAdjuntoL.add(rutaAdjunto);
    }

    public String getRutaAdjunto() {
        if(rutaAdjunto != null)
            if(rutaAdjunto.trim().length()==0)
                rutaAdjunto = null; 
        return rutaAdjunto;
    }

    public void setRutaContenido(String rutaContenido) {
        this.rutaContenido = rutaContenido;
        
        rutaContenidoL.add(rutaContenido);
    }

    public String getRutaContenido() {
        if(rutaContenido != null)
            if(rutaContenido.trim().length()==0)
                rutaContenido = null;
        return rutaContenido;
    }

    public void setImportancia(int importancia) {
        this.importancia = importancia;
    }

    public int getImportancia() {
        return importancia;
    }

    public void setArchivoAdjunto(InputStream archivoAdjunto) {
        this.archivoAdjunto = archivoAdjunto;
        
        archivoAdjuntoL.add(archivoAdjunto);
    }

    public InputStream getArchivoAdjunto() {
        return archivoAdjunto;
    }

    public void setArchivoContenido(InputStream archivoContenido) {
        this.archivoContenido = archivoContenido;
        
        archivoContenidoL.add(archivoContenido);
    }

    public InputStream getArchivoContenido() {
        return archivoContenido;
    }

    public void setHtmlContenido(String htmlContenido) {
        this.htmlContenido = htmlContenido;
    }

    public String getHtmlContenido() {
        return htmlContenido;
    }

    public void setMimeTypeAdjunto(String mimeTypeAdjunto) {
        this.mimeTypeAdjunto = mimeTypeAdjunto;
        
        mimeTypeAdjuntoL.add(mimeTypeAdjunto);
    }

    public String getMimeTypeAdjunto() {
        return mimeTypeAdjunto; 
    }

    public void setNombreAdjunto(String nombreAdjunto) {
        this.nombreAdjunto = nombreAdjunto;
        
        nombreAdjuntoL.add(nombreAdjunto);
    }

    public String getNombreAdjunto() {
        return nombreAdjunto;
    }


    public void setRutaAdjuntoL(List<String> rutaAdjuntoL) {
        this.rutaAdjuntoL = rutaAdjuntoL;
    }

    public List<String> getRutaAdjuntoL() {
        return rutaAdjuntoL;
    }

    public void setMimeTypeAdjuntoL(List<String> mimeTypeAdjuntoL) {
        this.mimeTypeAdjuntoL = mimeTypeAdjuntoL;
    }

    public List<String> getMimeTypeAdjuntoL() {
        return mimeTypeAdjuntoL;
    }

    public void setNombreAdjuntoL(List<String> nombreAdjuntoL) {
        this.nombreAdjuntoL = nombreAdjuntoL;
    }

    public List<String> getNombreAdjuntoL() {
        return nombreAdjuntoL;
    }


    public void setArchivoAdjuntoL(List<InputStream> archivoAdjuntoL) {
        this.archivoAdjuntoL = archivoAdjuntoL;
    }

    public List<InputStream> getArchivoAdjuntoL() {
        return archivoAdjuntoL;
    }


    public void setArchivoContenidoL(List<InputStream> archivoContenidoL) {
        this.archivoContenidoL = archivoContenidoL;
    }

    public List<InputStream> getArchivoContenidoL() {
        return archivoContenidoL;
    }

    public void setRutaContenidoL(List<String> rutaContenidoL) {
        this.rutaContenidoL = rutaContenidoL;
    }

    public List<String> getRutaContenidoL() {
        return rutaContenidoL;
    }
}
