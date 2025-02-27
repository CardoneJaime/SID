
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadcedula;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.getadcedula package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.getadcedula
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadcedula.ResponseGADCED}
     *
     */
    public ResponseGADCED createResponseGADCED() {
        return new ResponseGADCED();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadcedula.RequestGADCED}
     *
     */
    public RequestGADCED createRequestGADCED() {
        return new RequestGADCED();
    }

    /**
     * Create an instance of {@link ResponseGADCED.Message }
     *
     */
    public ResponseGADCED.Message createResponseGADCEDMessage() {
        return new ResponseGADCED.Message();
    }

}
