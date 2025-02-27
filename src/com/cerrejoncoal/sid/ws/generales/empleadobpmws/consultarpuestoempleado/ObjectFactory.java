
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpuestoempleado;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.consultarpuestoempleado package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.consultarpuestoempleado
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpuestoempleado.ResponseCPE}
     *
     */
    public ResponseCPE createResponseCPE() {
        return new ResponseCPE();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpuestoempleado.RequestCPE}
     *
     */
    public RequestCPE createRequestCPE() {
        return new RequestCPE();
    }

    /**
     * Create an instance of {@link ResponseCPE.Empleado }
     *
     */
    public ResponseCPE.Empleado createResponseCPEEmpleado() {
        return new ResponseCPE.Empleado();
    }

    /**
     * Create an instance of {@link ResponseCPE.Message }
     *
     */
    public ResponseCPE.Message createResponseCPEMessage() {
        return new ResponseCPE.Message();
    }

}
