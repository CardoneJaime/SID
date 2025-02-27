
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.cadenaaprobacionempleado;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.cadenaaprobacionempleado package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.cadenaaprobacionempleado
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.cadenaaprobacionempleado.ResponseCAE}
     *
     */
    public ResponseCAE createResponseCAE() {
        return new ResponseCAE();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.cadenaaprobacionempleado.RequestCAE}
     *
     */
    public RequestCAE createRequestCAE() {
        return new RequestCAE();
    }

    /**
     * Create an instance of {@link ResponseCAE.Jefe }
     *
     */
    public ResponseCAE.Jefe createResponseCAEJefe() {
        return new ResponseCAE.Jefe();
    }

    /**
     * Create an instance of {@link ResponseCAE.Message }
     *
     */
    public ResponseCAE.Message createResponseCAEMessage() {
        return new ResponseCAE.Message();
    }

}
