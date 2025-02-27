
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefeempleado;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.consultarjefeempleado package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.consultarjefeempleado
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefeempleado.ResponseCJE}
     *
     */
    public ResponseCJE createResponseCJE() {
        return new ResponseCJE();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefeempleado.RequestCJE}
     *
     */
    public RequestCJE createRequestCJE() {
        return new RequestCJE();
    }

    /**
     * Create an instance of {@link ResponseCJE.Data }
     *
     */
    public ResponseCJE.Data createResponseCJEData() {
        return new ResponseCJE.Data();
    }

    /**
     * Create an instance of {@link ResponseCJE.Message }
     *
     */
    public ResponseCJE.Message createResponseCJEMessage() {
        return new ResponseCJE.Message();
    }

}
