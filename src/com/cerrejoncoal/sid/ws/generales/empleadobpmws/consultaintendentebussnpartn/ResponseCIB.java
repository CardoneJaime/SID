
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultaintendentebussnpartn;

import javax.xml.bind.annotation.XmlAccessType;
import javax.xml.bind.annotation.XmlAccessorType;
import javax.xml.bind.annotation.XmlElement;
import javax.xml.bind.annotation.XmlRootElement;
import javax.xml.bind.annotation.XmlType;


/**
 * <p>Java class for anonymous complex type.
 *
 * <p>The following schema fragment specifies the expected content contained within this class.
 *
 * <pre>
 * &lt;complexType&gt;
 *   &lt;complexContent&gt;
 *     &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *       &lt;sequence&gt;
 *         &lt;element name="data" minOccurs="0"&gt;
 *           &lt;complexType&gt;
 *             &lt;complexContent&gt;
 *               &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *                 &lt;sequence&gt;
 *                   &lt;element name="sidsuperintendente" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sidbusinesspartner" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                 &lt;/sequence&gt;
 *               &lt;/restriction&gt;
 *             &lt;/complexContent&gt;
 *           &lt;/complexType&gt;
 *         &lt;/element&gt;
 *         &lt;element name="message" minOccurs="0"&gt;
 *           &lt;complexType&gt;
 *             &lt;complexContent&gt;
 *               &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *                 &lt;sequence&gt;
 *                   &lt;element name="icodigoerror" type="{http://www.w3.org/2001/XMLSchema}int"/&gt;
 *                   &lt;element name="smensajeerror" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                 &lt;/sequence&gt;
 *               &lt;/restriction&gt;
 *             &lt;/complexContent&gt;
 *           &lt;/complexType&gt;
 *         &lt;/element&gt;
 *       &lt;/sequence&gt;
 *     &lt;/restriction&gt;
 *   &lt;/complexContent&gt;
 * &lt;/complexType&gt;
 * </pre>
 *
 *
 */
@XmlAccessorType(XmlAccessType.FIELD)
@XmlType(name = "", propOrder = { "data", "message" })
@XmlRootElement(name = "responseCIB")
public class ResponseCIB {

    protected ResponseCIB.Data data;
    protected ResponseCIB.Message message;

    /**
     * Gets the value of the data property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCIB.Data }
     *
     */
    public ResponseCIB.Data getData() {
        return data;
    }

    /**
     * Sets the value of the data property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCIB.Data }
     *
     */
    public void setData(ResponseCIB.Data value) {
        this.data = value;
    }

    /**
     * Gets the value of the message property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCIB.Message }
     *
     */
    public ResponseCIB.Message getMessage() {
        return message;
    }

    /**
     * Sets the value of the message property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCIB.Message }
     *
     */
    public void setMessage(ResponseCIB.Message value) {
        this.message = value;
    }


    /**
     * <p>Java class for anonymous complex type.
     *
     * <p>The following schema fragment specifies the expected content contained within this class.
     *
     * <pre>
     * &lt;complexType&gt;
     *   &lt;complexContent&gt;
     *     &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
     *       &lt;sequence&gt;
     *         &lt;element name="sidsuperintendente" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sidbusinesspartner" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *       &lt;/sequence&gt;
     *     &lt;/restriction&gt;
     *   &lt;/complexContent&gt;
     * &lt;/complexType&gt;
     * </pre>
     *
     *
     */
    @XmlAccessorType(XmlAccessType.FIELD)
    @XmlType(name = "", propOrder = { "sidsuperintendente", "sidbusinesspartner" })
    public static class Data {

        @XmlElement(required = true)
        protected String sidsuperintendente;
        @XmlElement(required = true)
        protected String sidbusinesspartner;

        /**
         * Gets the value of the sidsuperintendente property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSidsuperintendente() {
            return sidsuperintendente;
        }

        /**
         * Sets the value of the sidsuperintendente property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSidsuperintendente(String value) {
            this.sidsuperintendente = value;
        }

        /**
         * Gets the value of the sidbusinesspartner property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSidbusinesspartner() {
            return sidbusinesspartner;
        }

        /**
         * Sets the value of the sidbusinesspartner property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSidbusinesspartner(String value) {
            this.sidbusinesspartner = value;
        }

    }


    /**
     * <p>Java class for anonymous complex type.
     *
     * <p>The following schema fragment specifies the expected content contained within this class.
     *
     * <pre>
     * &lt;complexType&gt;
     *   &lt;complexContent&gt;
     *     &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
     *       &lt;sequence&gt;
     *         &lt;element name="icodigoerror" type="{http://www.w3.org/2001/XMLSchema}int"/&gt;
     *         &lt;element name="smensajeerror" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *       &lt;/sequence&gt;
     *     &lt;/restriction&gt;
     *   &lt;/complexContent&gt;
     * &lt;/complexType&gt;
     * </pre>
     *
     *
     */
    @XmlAccessorType(XmlAccessType.FIELD)
    @XmlType(name = "", propOrder = { "icodigoerror", "smensajeerror" })
    public static class Message {

        protected int icodigoerror;
        protected String smensajeerror;

        /**
         * Gets the value of the icodigoerror property.
         *
         */
        public int getIcodigoerror() {
            return icodigoerror;
        }

        /**
         * Sets the value of the icodigoerror property.
         *
         */
        public void setIcodigoerror(int value) {
            this.icodigoerror = value;
        }

        /**
         * Gets the value of the smensajeerror property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSmensajeerror() {
            return smensajeerror;
        }

        /**
         * Sets the value of the smensajeerror property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSmensajeerror(String value) {
            this.smensajeerror = value;
        }

    }

}
