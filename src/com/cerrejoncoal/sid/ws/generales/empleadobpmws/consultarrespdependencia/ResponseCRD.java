
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarrespdependencia;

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
 *         &lt;element name="dependencia" minOccurs="0"&gt;
 *           &lt;complexType&gt;
 *             &lt;complexContent&gt;
 *               &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *                 &lt;sequence&gt;
 *                   &lt;element name="sdocumento" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="snombre" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="semail" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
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
@XmlType(name = "", propOrder = { "dependencia", "message" })
@XmlRootElement(name = "responseCRD")
public class ResponseCRD {

    protected ResponseCRD.Dependencia dependencia;
    @XmlElement(required = true)
    protected ResponseCRD.Message message;

    /**
     * Gets the value of the dependencia property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCRD.Dependencia }
     *
     */
    public ResponseCRD.Dependencia getDependencia() {
        return dependencia;
    }

    /**
     * Sets the value of the dependencia property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCRD.Dependencia }
     *
     */
    public void setDependencia(ResponseCRD.Dependencia value) {
        this.dependencia = value;
    }

    /**
     * Gets the value of the message property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCRD.Message }
     *
     */
    public ResponseCRD.Message getMessage() {
        return message;
    }

    /**
     * Sets the value of the message property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCRD.Message }
     *
     */
    public void setMessage(ResponseCRD.Message value) {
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
     *         &lt;element name="sdocumento" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="snombre" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="semail" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *       &lt;/sequence&gt;
     *     &lt;/restriction&gt;
     *   &lt;/complexContent&gt;
     * &lt;/complexType&gt;
     * </pre>
     *
     *
     */
    @XmlAccessorType(XmlAccessType.FIELD)
    @XmlType(name = "", propOrder = { "sdocumento", "snombre", "semail" })
    public static class Dependencia {

        protected String sdocumento;
        protected String snombre;
        protected String semail;

        /**
         * Gets the value of the sdocumento property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSdocumento() {
            return sdocumento;
        }

        /**
         * Sets the value of the sdocumento property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSdocumento(String value) {
            this.sdocumento = value;
        }

        /**
         * Gets the value of the snombre property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSnombre() {
            return snombre;
        }

        /**
         * Sets the value of the snombre property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSnombre(String value) {
            this.snombre = value;
        }

        /**
         * Gets the value of the semail property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSemail() {
            return semail;
        }

        /**
         * Sets the value of the semail property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSemail(String value) {
            this.semail = value;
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
