
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefeempleado;

import java.math.BigInteger;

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
 *         &lt;element name="data"&gt;
 *           &lt;complexType&gt;
 *             &lt;complexContent&gt;
 *               &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *                 &lt;sequence&gt;
 *                   &lt;element name="scedulajefedirecto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="sroljefedirecto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="snombrejefedirecto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="srolempleado" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                 &lt;/sequence&gt;
 *               &lt;/restriction&gt;
 *             &lt;/complexContent&gt;
 *           &lt;/complexType&gt;
 *         &lt;/element&gt;
 *         &lt;element name="message"&gt;
 *           &lt;complexType&gt;
 *             &lt;complexContent&gt;
 *               &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *                 &lt;sequence&gt;
 *                   &lt;element name="icodigoerror" type="{http://www.w3.org/2001/XMLSchema}integer"/&gt;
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
@XmlRootElement(name = "responseCJE")
public class ResponseCJE {

    @XmlElement(required = true)
    protected ResponseCJE.Data data;
    @XmlElement(required = true)
    protected ResponseCJE.Message message;

    /**
     * Gets the value of the data property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCJE.Data }
     *
     */
    public ResponseCJE.Data getData() {
        return data;
    }

    /**
     * Sets the value of the data property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCJE.Data }
     *
     */
    public void setData(ResponseCJE.Data value) {
        this.data = value;
    }

    /**
     * Gets the value of the message property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCJE.Message }
     *
     */
    public ResponseCJE.Message getMessage() {
        return message;
    }

    /**
     * Sets the value of the message property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCJE.Message }
     *
     */
    public void setMessage(ResponseCJE.Message value) {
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
     *         &lt;element name="scedulajefedirecto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="sroljefedirecto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="snombrejefedirecto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="srolempleado" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *       &lt;/sequence&gt;
     *     &lt;/restriction&gt;
     *   &lt;/complexContent&gt;
     * &lt;/complexType&gt;
     * </pre>
     *
     *
     */
    @XmlAccessorType(XmlAccessType.FIELD)
    @XmlType(name = "", propOrder = { "scedulajefedirecto", "sroljefedirecto", "snombrejefedirecto", "srolempleado" })
    public static class Data {

        protected String scedulajefedirecto;
        protected String sroljefedirecto;
        protected String snombrejefedirecto;
        protected String srolempleado;

        /**
         * Gets the value of the scedulajefedirecto property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScedulajefedirecto() {
            return scedulajefedirecto;
        }

        /**
         * Sets the value of the scedulajefedirecto property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScedulajefedirecto(String value) {
            this.scedulajefedirecto = value;
        }

        /**
         * Gets the value of the sroljefedirecto property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSroljefedirecto() {
            return sroljefedirecto;
        }

        /**
         * Sets the value of the sroljefedirecto property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSroljefedirecto(String value) {
            this.sroljefedirecto = value;
        }

        /**
         * Gets the value of the snombrejefedirecto property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSnombrejefedirecto() {
            return snombrejefedirecto;
        }

        /**
         * Sets the value of the snombrejefedirecto property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSnombrejefedirecto(String value) {
            this.snombrejefedirecto = value;
        }

        /**
         * Gets the value of the srolempleado property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSrolempleado() {
            return srolempleado;
        }

        /**
         * Sets the value of the srolempleado property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSrolempleado(String value) {
            this.srolempleado = value;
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
     *         &lt;element name="icodigoerror" type="{http://www.w3.org/2001/XMLSchema}integer"/&gt;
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

        @XmlElement(required = true)
        protected BigInteger icodigoerror;
        protected String smensajeerror;

        /**
         * Gets the value of the icodigoerror property.
         *
         * @return
         *     possible object is
         *     {@link BigInteger }
         *
         */
        public BigInteger getIcodigoerror() {
            return icodigoerror;
        }

        /**
         * Sets the value of the icodigoerror property.
         *
         * @param value
         *     allowed object is
         *     {@link BigInteger }
         *
         */
        public void setIcodigoerror(BigInteger value) {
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
