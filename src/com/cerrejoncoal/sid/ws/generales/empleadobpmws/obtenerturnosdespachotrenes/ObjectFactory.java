
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerturnosdespachotrenes;

import javax.xml.bind.annotation.XmlRegistry;


/**
 * This object contains factory methods for each
 * Java content interface and Java element interface
 * generated in the empleadobpmws.obtenerturnosdespachotrenes package.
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
     * Create a new ObjectFactory that can be used to create new instances of schema derived classes for package: empleadobpmws.obtenerturnosdespachotrenes
     *
     */
    public ObjectFactory() {
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerturnosdespachotrenes.ResponseOTDT}
     *
     */
    public ResponseOTDT createResponseOTDT() {
        return new ResponseOTDT();
    }

    /**
     * Create an instance of {@link com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerturnosdespachotrenes.RequestOTDT}
     *
     */
    public RequestOTDT createRequestOTDT() {
        return new RequestOTDT();
    }

    /**
     * Create an instance of {@link ResponseOTDT.Turnos }
     *
     */
    public ResponseOTDT.Turnos createResponseOTDTTurnos() {
        return new ResponseOTDT.Turnos();
    }

    /**
     * Create an instance of {@link ResponseOTDT.Message }
     *
     */
    public ResponseOTDT.Message createResponseOTDTMessage() {
        return new ResponseOTDT.Message();
    }

}
