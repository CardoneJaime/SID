
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciasdivisionesdepto;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.consultarsuperintendenciasdivisionesdepto package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.consultarsuperintendenciasdivisionesdepto
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciasdivisionesdepto.ResponseCSDD}
     *
     */
    public ResponseCSDD createResponseCSDD() {
        return new ResponseCSDD();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciasdivisionesdepto.RequestCSDD}
     *
     */
    public RequestCSDD createRequestCSDD() {
        return new RequestCSDD();
    }

    /**
     * Create an instance of {@link ResponseCSDD.Superintendenciasdivisiones }
     *
     */
    public ResponseCSDD.Superintendenciasdivisiones createResponseCSDDSuperintendenciasdivisiones() {
        return new ResponseCSDD.Superintendenciasdivisiones();
    }

    /**
     * Create an instance of {@link ResponseCSDD.Message }
     *
     */
    public ResponseCSDD.Message createResponseCSDDMessage() {
        return new ResponseCSDD.Message();
    }

}
