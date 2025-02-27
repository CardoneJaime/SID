
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciasdivisionesdepto;

import java.math.BigInteger;

import java.util.ArrayList;
import java.util.List;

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
 *         &lt;element name="superintendenciasdivisiones" maxOccurs="unbounded" minOccurs="0"&gt;
 *           &lt;complexType&gt;
 *             &lt;complexContent&gt;
 *               &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *                 &lt;sequence&gt;
 *                   &lt;element name="scodigo" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="snombre" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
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
@XmlType(name = "", propOrder = { "superintendenciasdivisiones", "message" })
@XmlRootElement(name = "responseCSDD")
public class ResponseCSDD {

    protected List<ResponseCSDD.Superintendenciasdivisiones> superintendenciasdivisiones;
    protected ResponseCSDD.Message message;

    /**
     * Gets the value of the superintendenciasdivisiones property.
     *
     * <p>
     * This accessor method returns a reference to the live list,
     * not a snapshot. Therefore any modification you make to the
     * returned list will be present inside the JAXB object.
     * This is why there is not a <CODE>set</CODE> method for the superintendenciasdivisiones property.
     *
     * <p>
     * For example, to add a new item, do as follows:
     * <pre>
     *    getSuperintendenciasdivisiones().add(newItem);
     * </pre>
     *
     *
     * <p>
     * Objects of the following type(s) are allowed in the list
     * {@link ResponseCSDD.Superintendenciasdivisiones }
     *
     *
     */
    public List<ResponseCSDD.Superintendenciasdivisiones> getSuperintendenciasdivisiones() {
        if (superintendenciasdivisiones == null) {
            superintendenciasdivisiones = new ArrayList<ResponseCSDD.Superintendenciasdivisiones>();
        }
        return this.superintendenciasdivisiones;
    }

    /**
     * Gets the value of the message property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCSDD.Message }
     *
     */
    public ResponseCSDD.Message getMessage() {
        return message;
    }

    /**
     * Sets the value of the message property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCSDD.Message }
     *
     */
    public void setMessage(ResponseCSDD.Message value) {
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
     *         &lt;element name="scodigo" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="snombre" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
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
    @XmlType(name = "", propOrder = { "scodigo", "snombre", "bactivo" })
    public static class Superintendenciasdivisiones {

        @XmlElement(required = true)
        protected String scodigo;
        @XmlElement(required = true)
        protected String snombre;
        protected boolean bactivo;

        /**
         * Gets the value of the scodigo property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScodigo() {
            return scodigo;
        }

        /**
         * Sets the value of the scodigo property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScodigo(String value) {
            this.scodigo = value;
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

}
