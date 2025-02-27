
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultardepartamentos;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.consultardepartamentos package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.consultardepartamentos
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultardepartamentos.ResponseCD}
     *
     */
    public ResponseCD createResponseCD() {
        return new ResponseCD();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultardepartamentos.RequestCD}
     *
     */
    public RequestCD createRequestCD() {
        return new RequestCD();
    }

    /**
     * Create an instance of {@link ResponseCD.Departamento }
     *
     */
    public ResponseCD.Departamento createResponseCDDepartamento() {
        return new ResponseCD.Departamento();
    }

    /**
     * Create an instance of {@link ResponseCD.Message }
     *
     */
    public ResponseCD.Message createResponseCDMessage() {
        return new ResponseCD.Message();
    }

}
