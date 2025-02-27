
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfodepartamento;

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
 *         &lt;element name="departamento" minOccurs="0"&gt;
 *           &lt;complexType&gt;
 *             &lt;complexContent&gt;
 *               &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *                 &lt;sequence&gt;
 *                   &lt;element name="siddepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sdescripcion" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sjefedepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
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
@XmlType(name = "", propOrder = { "departamento", "message" })
@XmlRootElement(name = "responseCID")
public class ResponseCID {

    protected ResponseCID.Departamento departamento;
    protected ResponseCID.Message message;

    /**
     * Gets the value of the departamento property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCID.Departamento }
     *
     */
    public ResponseCID.Departamento getDepartamento() {
        return departamento;
    }

    /**
     * Sets the value of the departamento property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCID.Departamento }
     *
     */
    public void setDepartamento(ResponseCID.Departamento value) {
        this.departamento = value;
    }

    /**
     * Gets the value of the message property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCID.Message }
     *
     */
    public ResponseCID.Message getMessage() {
        return message;
    }

    /**
     * Sets the value of the message property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCID.Message }
     *
     */
    public void setMessage(ResponseCID.Message value) {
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
     *         &lt;element name="siddepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sdescripcion" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sjefedepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *       &lt;/sequence&gt;
     *     &lt;/restriction&gt;
     *   &lt;/complexContent&gt;
     * &lt;/complexType&gt;
     * </pre>
     *
     *
     */
    @XmlAccessorType(XmlAccessType.FIELD)
    @XmlType(name = "", propOrder = { "siddepartamento", "sdescripcion", "sjefedepartamento" })
    public static class Departamento {

        @XmlElement(required = true)
        protected String siddepartamento;
        @XmlElement(required = true)
        protected String sdescripcion;
        @XmlElement(required = true)
        protected String sjefedepartamento;

        /**
         * Gets the value of the siddepartamento property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSiddepartamento() {
            return siddepartamento;
        }

        /**
         * Sets the value of the siddepartamento property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSiddepartamento(String value) {
            this.siddepartamento = value;
        }

        /**
         * Gets the value of the sdescripcion property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSdescripcion() {
            return sdescripcion;
        }

        /**
         * Sets the value of the sdescripcion property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSdescripcion(String value) {
            this.sdescripcion = value;
        }

        /**
         * Gets the value of the sjefedepartamento property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSjefedepartamento() {
            return sjefedepartamento;
        }

        /**
         * Sets the value of the sjefedepartamento property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSjefedepartamento(String value) {
            this.sjefedepartamento = value;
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
