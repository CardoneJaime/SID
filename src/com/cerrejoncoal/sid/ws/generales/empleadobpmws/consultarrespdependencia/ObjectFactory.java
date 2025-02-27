
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarrespdependencia;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.consultarrespdependencia package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.consultarrespdependencia
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarrespdependencia.ResponseCRD}
     *
     */
    public ResponseCRD createResponseCRD() {
        return new ResponseCRD();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarrespdependencia.RequestCRD}
     *
     */
    public RequestCRD createRequestCRD() {
        return new RequestCRD();
    }

    /**
     * Create an instance of {@link ResponseCRD.Dependencia }
     *
     */
    public ResponseCRD.Dependencia createResponseCRDDependencia() {
        return new ResponseCRD.Dependencia();
    }

    /**
     * Create an instance of {@link ResponseCRD.Message }
     *
     */
    public ResponseCRD.Message createResponseCRDMessage() {
        return new ResponseCRD.Message();
    }

}
