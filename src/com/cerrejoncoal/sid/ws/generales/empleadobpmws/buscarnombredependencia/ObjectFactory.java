
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredependencia;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.buscarnombredependencia package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.buscarnombredependencia
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredependencia.ResponseBND}
     *
     */
    public ResponseBND createResponseBND() {
        return new ResponseBND();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredependencia.RequestBND}
     *
     */
    public RequestBND createRequestBND() {
        return new RequestBND();
    }

    /**
     * Create an instance of {@link ResponseBND.Dependencia }
     *
     */
    public ResponseBND.Dependencia createResponseBNDDependencia() {
        return new ResponseBND.Dependencia();
    }

    /**
     * Create an instance of {@link ResponseBND.Message }
     *
     */
    public ResponseBND.Message createResponseBNDMessage() {
        return new ResponseBND.Message();
    }

}
