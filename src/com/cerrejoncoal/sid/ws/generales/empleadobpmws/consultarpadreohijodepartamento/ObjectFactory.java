
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpadreohijodepartamento;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.consultarpadreohijodepartamento package.
 * <p>An ObjectFactory allows you to programatically
 * construct new instances of the Java representation
 * for XML content. The Java representation of XML
 * content can consist of schema derived interfaces
 * and classes representing the binding of schema
 * type definitions, element declarations and model
 * groups.  Factory methods for each of these are
 * provided in this class.
 *
 */
@XmlRegistry
public class ObjectFactory {


    /**
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.consultarpadreohijodepartamento
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpadreohijodepartamento.ResponseCPOHD}
     *
     */
    public ResponseCPOHD createResponseCPOHD() {
        return new ResponseCPOHD();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpadreohijodepartamento.RequestCPOHD}
     *
     */
    public RequestCPOHD createRequestCPOHD() {
        return new RequestCPOHD();
    }

    /**
     * Create an instance of {@link ResponseCPOHD.Departamento }
     *
     */
    public ResponseCPOHD.Departamento createResponseCPOHDDepartamento() {
        return new ResponseCPOHD.Departamento();
    }

    /**
     * Create an instance of {@link ResponseCPOHD.Message }
     *
     */
    public ResponseCPOHD.Message createResponseCPOHDMessage() {
        return new ResponseCPOHD.Message();
    }

}
