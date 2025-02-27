
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerdepartamento;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.obtenerdepartamento package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.obtenerdepartamento
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerdepartamento.ResponseOD}
     *
     */
    public ResponseOD createResponseOD() {
        return new ResponseOD();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerdepartamento.RequestOD}
     *
     */
    public RequestOD createRequestOD() {
        return new RequestOD();
    }

    /**
     * Create an instance of {@link ResponseOD.Departamento }
     *
     */
    public ResponseOD.Departamento createResponseODDepartamento() {
        return new ResponseOD.Departamento();
    }

    /**
     * Create an instance of {@link ResponseOD.Message }
     *
     */
    public ResponseOD.Message createResponseODMessage() {
        return new ResponseOD.Message();
    }

}
