
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadlugar;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.getadlugar package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.getadlugar
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadlugar.ResponseGADLG}
     *
     */
    public ResponseGADLG createResponseGADLG() {
        return new ResponseGADLG();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadlugar.RequestGADLG}
     *
     */
    public RequestGADLG createRequestGADLG() {
        return new RequestGADLG();
    }

    /**
     * Create an instance of {@link ResponseGADLG.Message }
     *
     */
    public ResponseGADLG.Message createResponseGADLGMessage() {
        return new ResponseGADLG.Message();
    }

}
