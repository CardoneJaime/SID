
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadnombrecompleto;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.getadnombrecompleto package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.getadnombrecompleto
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadnombrecompleto.ResponseGADNC}
     *
     */
    public ResponseGADNC createResponseGADNC() {
        return new ResponseGADNC();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadnombrecompleto.RequestGADNC}
     *
     */
    public RequestGADNC createRequestGADNC() {
        return new RequestGADNC();
    }

    /**
     * Create an instance of {@link ResponseGADNC.Message }
     *
     */
    public ResponseGADNC.Message createResponseGADNCMessage() {
        return new ResponseGADNC.Message();
    }

}
