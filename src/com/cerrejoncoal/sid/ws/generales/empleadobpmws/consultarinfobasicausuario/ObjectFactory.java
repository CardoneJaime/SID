
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfobasicausuario;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.consultarinfobasicausuario package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.consultarinfobasicausuario
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfobasicausuario.ResponseCIBU}
     *
     */
    public ResponseCIBU createResponseCIBU() {
        return new ResponseCIBU();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfobasicausuario.RequestCIBU}
     *
     */
    public RequestCIBU createRequestCIBU() {
        return new RequestCIBU();
    }

    /**
     * Create an instance of {@link ResponseCIBU.Empleado }
     *
     */
    public ResponseCIBU.Empleado createResponseCIBUEmpleado() {
        return new ResponseCIBU.Empleado();
    }

    /**
     * Create an instance of {@link ResponseCIBU.Message }
     *
     */
    public ResponseCIBU.Message createResponseCIBUMessage() {
        return new ResponseCIBU.Message();
    }

}
