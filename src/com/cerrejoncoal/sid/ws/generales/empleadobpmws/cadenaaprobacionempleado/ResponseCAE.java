
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.cadenaaprobacionempleado;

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
 *         &lt;element name="jefe" maxOccurs="unbounded" minOccurs="0"&gt;
 *           &lt;complexType&gt;
 *             &lt;complexContent&gt;
 *               &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *                 &lt;sequence&gt;
 *                   &lt;element name="susername" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="scedula" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="snombrecompleto" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="scodcargo" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sdesccargo" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="scoddivision" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sdescdivision" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="scoddepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sdescripciondepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="semail" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sjobfamily" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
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
@XmlType(name = "", propOrder = { "jefe", "message" })
@XmlRootElement(name = "responseCAE")
public class ResponseCAE {

    protected List<ResponseCAE.Jefe> jefe;
    protected ResponseCAE.Message message;

    /**
     * Gets the value of the jefe property.
     *
     * <p>
     * This accessor method returns a reference to the live list,
     * not a snapshot. Therefore any modification you make to the
     * returned list will be present inside the JAXB object.
     * This is why there is not a <CODE>set</CODE> method for the jefe property.
     *
     * <p>
     * For example, to add a new item, do as follows:
     * <pre>
     *    getJefe().add(newItem);
     * </pre>
     *
     *
     * <p>
     * Objects of the following type(s) are allowed in the list
     * {@link ResponseCAE.Jefe }
     *
     *
     */
    public List<ResponseCAE.Jefe> getJefe() {
        if (jefe == null) {
            jefe = new ArrayList<ResponseCAE.Jefe>();
        }
        return this.jefe;
    }

    /**
     * Gets the value of the message property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCAE.Message }
     *
     */
    public ResponseCAE.Message getMessage() {
        return message;
    }

    /**
     * Sets the value of the message property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCAE.Message }
     *
     */
    public void setMessage(ResponseCAE.Message value) {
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
     *         &lt;element name="susername" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="scedula" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="snombrecompleto" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="scodcargo" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sdesccargo" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="scoddivision" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sdescdivision" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="scoddepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sdescripciondepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="semail" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sjobfamily" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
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
             { "susername", "scedula", "snombrecompleto", "scodcargo", "sdesccargo", "scoddivision", "sdescdivision",
               "scoddepartamento", "sdescripciondepartamento", "semail", "sjobfamily"
        })
    public static class Jefe {

        protected String susername;
        @XmlElement(required = true)
        protected String scedula;
        @XmlElement(required = true)
        protected String snombrecompleto;
        @XmlElement(required = true)
        protected String scodcargo;
        @XmlElement(required = true)
        protected String sdesccargo;
        @XmlElement(required = true)
        protected String scoddivision;
        @XmlElement(required = true)
        protected String sdescdivision;
        @XmlElement(required = true)
        protected String scoddepartamento;
        @XmlElement(required = true)
        protected String sdescripciondepartamento;
        @XmlElement(required = true)
        protected String semail;
        @XmlElement(required = true)
        protected String sjobfamily;

        /**
         * Gets the value of the susername property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSusername() {
            return susername;
        }

        /**
         * Sets the value of the susername property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSusername(String value) {
            this.susername = value;
        }

        /**
         * Gets the value of the scedula property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScedula() {
            return scedula;
        }

        /**
         * Sets the value of the scedula property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScedula(String value) {
            this.scedula = value;
        }

        /**
         * Gets the value of the snombrecompleto property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSnombrecompleto() {
            return snombrecompleto;
        }

        /**
         * Sets the value of the snombrecompleto property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSnombrecompleto(String value) {
            this.snombrecompleto = value;
        }

        /**
         * Gets the value of the scodcargo property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScodcargo() {
            return scodcargo;
        }

        /**
         * Sets the value of the scodcargo property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScodcargo(String value) {
            this.scodcargo = value;
        }

        /**
         * Gets the value of the sdesccargo property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSdesccargo() {
            return sdesccargo;
        }

        /**
         * Sets the value of the sdesccargo property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSdesccargo(String value) {
            this.sdesccargo = value;
        }

        /**
         * Gets the value of the scoddivision property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScoddivision() {
            return scoddivision;
        }

        /**
         * Sets the value of the scoddivision property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScoddivision(String value) {
            this.scoddivision = value;
        }

        /**
         * Gets the value of the sdescdivision property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSdescdivision() {
            return sdescdivision;
        }

        /**
         * Sets the value of the sdescdivision property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSdescdivision(String value) {
            this.sdescdivision = value;
        }

        /**
         * Gets the value of the scoddepartamento property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScoddepartamento() {
            return scoddepartamento;
        }

        /**
         * Sets the value of the scoddepartamento property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScoddepartamento(String value) {
            this.scoddepartamento = value;
        }

        /**
         * Gets the value of the sdescripciondepartamento property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSdescripciondepartamento() {
            return sdescripciondepartamento;
        }

        /**
         * Sets the value of the sdescripciondepartamento property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSdescripciondepartamento(String value) {
            this.sdescripciondepartamento = value;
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

        /**
         * Gets the value of the sjobfamily property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSjobfamily() {
            return sjobfamily;
        }

        /**
         * Sets the value of the sjobfamily property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSjobfamily(String value) {
            this.sjobfamily = value;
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
