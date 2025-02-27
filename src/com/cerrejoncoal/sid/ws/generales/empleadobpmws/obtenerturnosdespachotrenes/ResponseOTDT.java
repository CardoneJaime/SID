
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerturnosdespachotrenes;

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
 *         &lt;element name="turnos" maxOccurs="unbounded" minOccurs="0"&gt;
 *           &lt;complexType&gt;
 *             &lt;complexContent&gt;
 *               &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *                 &lt;sequence&gt;
 *                   &lt;element name="semplid" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="semplname" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sidjornada" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sfechadesde" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="shoradesde" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sfechahasta" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="shorahasta" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="scodigonovedad" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="scodigoturno" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sdescripcionturno" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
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
@XmlType(name = "", propOrder = { "turnos", "message" })
@XmlRootElement(name = "responseOTDT")
public class ResponseOTDT {

    protected List<ResponseOTDT.Turnos> turnos;
    @XmlElement(required = true)
    protected ResponseOTDT.Message message;

    /**
     * Gets the value of the turnos property.
     *
     * <p>
     * This accessor method returns a reference to the live list,
     * not a snapshot. Therefore any modification you make to the
     * returned list will be present inside the JAXB object.
     * This is why there is not a <CODE>set</CODE> method for the turnos property.
     *
     * <p>
     * For example, to add a new item, do as follows:
     * <pre>
     *    getTurnos().add(newItem);
     * </pre>
     *
     *
     * <p>
     * Objects of the following type(s) are allowed in the list
     * {@link ResponseOTDT.Turnos }
     *
     *
     */
    public List<ResponseOTDT.Turnos> getTurnos() {
        if (turnos == null) {
            turnos = new ArrayList<ResponseOTDT.Turnos>();
        }
        return this.turnos;
    }

    /**
     * Gets the value of the message property.
     *
     * @return
     *     possible object is
     *     {@link ResponseOTDT.Message }
     *
     */
    public ResponseOTDT.Message getMessage() {
        return message;
    }

    /**
     * Sets the value of the message property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseOTDT.Message }
     *
     */
    public void setMessage(ResponseOTDT.Message value) {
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
     *         &lt;element name="semplid" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="semplname" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sidjornada" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sfechadesde" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="shoradesde" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sfechahasta" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="shorahasta" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="scodigonovedad" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="scodigoturno" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sdescripcionturno" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *       &lt;/sequence&gt;
     *     &lt;/restriction&gt;
     *   &lt;/complexContent&gt;
     * &lt;/complexType&gt;
     * </pre>
     *
     *
     */
    @XmlAccessorType(XmlAccessType.FIELD)
    @XmlType(name = "",
             propOrder =
             { "semplid", "semplname", "sidjornada", "sfechadesde", "shoradesde", "sfechahasta", "shorahasta",
               "scodigonovedad", "scodigoturno", "sdescripcionturno"
        })
    public static class Turnos {

        @XmlElement(required = true)
        protected String semplid;
        @XmlElement(required = true)
        protected String semplname;
        @XmlElement(required = true)
        protected String sidjornada;
        @XmlElement(required = true)
        protected String sfechadesde;
        @XmlElement(required = true)
        protected String shoradesde;
        @XmlElement(required = true)
        protected String sfechahasta;
        @XmlElement(required = true)
        protected String shorahasta;
        @XmlElement(required = true)
        protected String scodigonovedad;
        @XmlElement(required = true)
        protected String scodigoturno;
        @XmlElement(required = true)
        protected String sdescripcionturno;

        /**
         * Gets the value of the semplid property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSemplid() {
            return semplid;
        }

        /**
         * Sets the value of the semplid property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSemplid(String value) {
            this.semplid = value;
        }

        /**
         * Gets the value of the semplname property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSemplname() {
            return semplname;
        }

        /**
         * Sets the value of the semplname property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSemplname(String value) {
            this.semplname = value;
        }

        /**
         * Gets the value of the sidjornada property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSidjornada() {
            return sidjornada;
        }

        /**
         * Sets the value of the sidjornada property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSidjornada(String value) {
            this.sidjornada = value;
        }

        /**
         * Gets the value of the sfechadesde property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSfechadesde() {
            return sfechadesde;
        }

        /**
         * Sets the value of the sfechadesde property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSfechadesde(String value) {
            this.sfechadesde = value;
        }

        /**
         * Gets the value of the shoradesde property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getShoradesde() {
            return shoradesde;
        }

        /**
         * Sets the value of the shoradesde property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setShoradesde(String value) {
            this.shoradesde = value;
        }

        /**
         * Gets the value of the sfechahasta property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSfechahasta() {
            return sfechahasta;
        }

        /**
         * Sets the value of the sfechahasta property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSfechahasta(String value) {
            this.sfechahasta = value;
        }

        /**
         * Gets the value of the shorahasta property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getShorahasta() {
            return shorahasta;
        }

        /**
         * Sets the value of the shorahasta property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setShorahasta(String value) {
            this.shorahasta = value;
        }

        /**
         * Gets the value of the scodigonovedad property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScodigonovedad() {
            return scodigonovedad;
        }

        /**
         * Sets the value of the scodigonovedad property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScodigonovedad(String value) {
            this.scodigonovedad = value;
        }

        /**
         * Gets the value of the scodigoturno property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScodigoturno() {
            return scodigoturno;
        }

        /**
         * Sets the value of the scodigoturno property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScodigoturno(String value) {
            this.scodigoturno = value;
        }

        /**
         * Gets the value of the sdescripcionturno property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSdescripcionturno() {
            return sdescripcionturno;
        }

        /**
         * Sets the value of the sdescripcionturno property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSdescripcionturno(String value) {
            this.sdescripcionturno = value;
        }

    }

}
