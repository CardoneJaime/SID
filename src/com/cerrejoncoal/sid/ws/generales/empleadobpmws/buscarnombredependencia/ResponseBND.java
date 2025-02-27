
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredependencia;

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
 *                   &lt;element name="scodigodependencia" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sdescripcion" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="bactivo" type="{http://www.w3.org/2001/XMLSchema}boolean"/&gt;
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
@XmlType(name = "", propOrder = { "dependencia", "message" })
@XmlRootElement(name = "responseBND")
public class ResponseBND {

    protected ResponseBND.Dependencia dependencia;
    protected ResponseBND.Message message;

    /**
     * Gets the value of the dependencia property.
     *
     * @return
     *     possible object is
     *     {@link ResponseBND.Dependencia }
     *
     */
    public ResponseBND.Dependencia getDependencia() {
        return dependencia;
    }

    /**
     * Sets the value of the dependencia property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseBND.Dependencia }
     *
     */
    public void setDependencia(ResponseBND.Dependencia value) {
        this.dependencia = value;
    }

    /**
     * Gets the value of the message property.
     *
     * @return
     *     possible object is
     *     {@link ResponseBND.Message }
     *
     */
    public ResponseBND.Message getMessage() {
        return message;
    }

    /**
     * Sets the value of the message property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseBND.Message }
     *
     */
    public void setMessage(ResponseBND.Message value) {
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
     *         &lt;element name="scodigodependencia" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sdescripcion" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="bactivo" type="{http://www.w3.org/2001/XMLSchema}boolean"/&gt;
     *       &lt;/sequence&gt;
     *     &lt;/restriction&gt;
     *   &lt;/complexContent&gt;
     * &lt;/complexType&gt;
     * </pre>
     *
     *
     */
    @XmlAccessorType(XmlAccessType.FIELD)
    @XmlType(name = "", propOrder = { "scodigodependencia", "sdescripcion", "bactivo" })
    public static class Dependencia {

        @XmlElement(required = true)
        protected String scodigodependencia;
        @XmlElement(required = true)
        protected String sdescripcion;
        protected boolean bactivo;

        /**
         * Gets the value of the scodigodependencia property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScodigodependencia() {
            return scodigodependencia;
        }

        /**
         * Sets the value of the scodigodependencia property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScodigodependencia(String value) {
            this.scodigodependencia = value;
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
         * Gets the value of the bactivo property.
         *
         */
        public boolean isBactivo() {
            return bactivo;
        }

        /**
         * Sets the value of the bactivo property.
         *
         */
        public void setBactivo(boolean value) {
            this.bactivo = value;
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
