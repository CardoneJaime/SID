
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultaintendentebussnpartn;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.consultaintendentebussnpartn package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.consultaintendentebussnpartn
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultaintendentebussnpartn.ResponseCIB}
     *
     */
    public ResponseCIB createResponseCIB() {
        return new ResponseCIB();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultaintendentebussnpartn.RequestCIB}
     *
     */
    public RequestCIB createRequestCIB() {
        return new RequestCIB();
    }

    /**
     * Create an instance of {@link ResponseCIB.Data }
     *
     */
    public ResponseCIB.Data createResponseCIBData() {
        return new ResponseCIB.Data();
    }

    /**
     * Create an instance of {@link ResponseCIB.Message }
     *
     */
    public ResponseCIB.Message createResponseCIBMessage() {
        return new ResponseCIB.Message();
    }

}
