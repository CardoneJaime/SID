
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciadivisionempleado;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.consultarsuperintendenciadivisionempleado package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.consultarsuperintendenciadivisionempleado
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciadivisionempleado.ResponseCSDE}
     *
     */
    public ResponseCSDE createResponseCSDE() {
        return new ResponseCSDE();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciadivisionempleado.RequestCSDE}
     *
     */
    public RequestCSDE createRequestCSDE() {
        return new RequestCSDE();
    }

    /**
     * Create an instance of {@link ResponseCSDE.Departamento }
     *
     */
    public ResponseCSDE.Departamento createResponseCSDEDepartamento() {
        return new ResponseCSDE.Departamento();
    }

    /**
     * Create an instance of {@link ResponseCSDE.Message }
     *
     */
    public ResponseCSDE.Message createResponseCSDEMessage() {
        return new ResponseCSDE.Message();
    }

}
