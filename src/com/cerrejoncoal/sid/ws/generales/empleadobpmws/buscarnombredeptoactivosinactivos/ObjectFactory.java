
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredeptoactivosinactivos;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.buscarnombredeptoactivosinactivos package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.buscarnombredeptoactivosinactivos
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredeptoactivosinactivos.ResponseBNDAI}
     *
     */
    public ResponseBNDAI createResponseBNDAI() {
        return new ResponseBNDAI();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredeptoactivosinactivos.RequestBNDAI}
     *
     */
    public RequestBNDAI createRequestBNDAI() {
        return new RequestBNDAI();
    }

    /**
     * Create an instance of {@link ResponseBNDAI.Departamento }
     *
     */
    public ResponseBNDAI.Departamento createResponseBNDAIDepartamento() {
        return new ResponseBNDAI.Departamento();
    }

    /**
     * Create an instance of {@link ResponseBNDAI.Message }
     *
     */
    public ResponseBNDAI.Message createResponseBNDAIMessage() {
        return new ResponseBNDAI.Message();
    }

}
