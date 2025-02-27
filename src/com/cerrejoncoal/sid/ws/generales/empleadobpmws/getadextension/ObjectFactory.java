
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadextension;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.getadextension package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.getadextension
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadextension.ResponseGADEX}
     *
     */
    public ResponseGADEX createResponseGADEX() {
        return new ResponseGADEX();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadextension.RequestGADEX}
     *
     */
    public RequestGADEX createRequestGADEX() {
        return new RequestGADEX();
    }

    /**
     * Create an instance of {@link ResponseGADEX.Message }
     *
     */
    public ResponseGADEX.Message createResponseGADEXMessage() {
        return new ResponseGADEX.Message();
    }

}
