
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.listadeptosactivosinactivos;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.listadeptosactivosinactivos package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.listadeptosactivosinactivos
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.listadeptosactivosinactivos.ResponseLDAI}
     *
     */
    public ResponseLDAI createResponseLDAI() {
        return new ResponseLDAI();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.listadeptosactivosinactivos.RequestLDAI}
     *
     */
    public RequestLDAI createRequestLDAI() {
        return new RequestLDAI();
    }

    /**
     * Create an instance of {@link ResponseLDAI.Departamento }
     *
     */
    public ResponseLDAI.Departamento createResponseLDAIDepartamento() {
        return new ResponseLDAI.Departamento();
    }

    /**
     * Create an instance of {@link ResponseLDAI.Message }
     *
     */
    public ResponseLDAI.Message createResponseLDAIMessage() {
        return new ResponseLDAI.Message();
    }

}
