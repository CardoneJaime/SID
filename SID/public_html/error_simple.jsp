<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ page contentType="text/html;charset=windows-1252" isErrorPage="true"
         import="java.io.CharArrayWriter, java.io.PrintWriter"%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=windows-1252"/>
        <title>SID - Notificaci&oacute;n de error</title>
        <link href="css/SID.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <br/>
        <table id="infoKpi" class="msj_alert" width="100%" cellpadding="2">
            <tr>
                <td valign="middle" height="20px">
                    <b>HA OCURRIDO UN ERROR. CONTACTE AL ADMINISTRADOR</b><br/>
                </td>
            </tr>
             
            <tr>
                <td>
                    ERROR:
                    <br/>
                    <div class="contenido_scroll" style="width:700px">
                        <pre>
                    <%
                      if (exception != null) 
                      { 
                        out.println(exception.getMessage());
                        CharArrayWriter charArrayWriter = new CharArrayWriter(); 
                        PrintWriter printWriter = new PrintWriter(charArrayWriter, true); 
                        exception.printStackTrace(printWriter); 
                        out.println(charArrayWriter.toString()); 
                      } 
                    %>
                 </pre>
                    </div>
                </td>
            </tr>
        </table>
    </body>
</html>