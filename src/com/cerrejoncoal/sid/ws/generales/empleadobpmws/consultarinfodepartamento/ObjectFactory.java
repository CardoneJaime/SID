
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfodepartamento;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.consultarinfodepartamento package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.consultarinfodepartamento
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfodepartamento.ResponseCID}
     *
     */
    public ResponseCID createResponseCID() {
        return new ResponseCID();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfodepartamento.RequestCID}
     *
     */
    public RequestCID createRequestCID() {
        return new RequestCID();
    }

    /**
     * Create an instance of {@link ResponseCID.Departamento }
     *
     */
    public ResponseCID.Departamento createResponseCIDDepartamento() {
        return new ResponseCID.Departamento();
    }

    /**
     * Create an instance of {@link ResponseCID.Message }
     *
     */
    public ResponseCID.Message createResponseCIDMessage() {
        return new ResponseCID.Message();
    }

}
