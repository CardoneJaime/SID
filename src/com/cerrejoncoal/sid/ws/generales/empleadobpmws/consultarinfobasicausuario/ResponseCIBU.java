
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfobasicausuario;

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
 *         &lt;element name="empleado" minOccurs="0"&gt;
 *           &lt;complexType&gt;
 *             &lt;complexContent&gt;
 *               &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *                 &lt;sequence&gt;
 *                   &lt;element name="snombrecompleto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="semail" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="slugar" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="scedula" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="scelular" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="sextension" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="sdepartamento" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="sempleado" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="scargo" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="sdescripcion" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="suserid" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="scentrocosto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="srol" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="sjobfamily" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="sdivision" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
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
@XmlType(name = "", propOrder = { "empleado", "message" })
@XmlRootElement(name = "responseCIBU")
public class ResponseCIBU {

    protected ResponseCIBU.Empleado empleado;
    protected ResponseCIBU.Message message;

    /**
     * Gets the value of the empleado property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCIBU.Empleado }
     *
     */
    public ResponseCIBU.Empleado getEmpleado() {
        return empleado;
    }

    /**
     * Sets the value of the empleado property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCIBU.Empleado }
     *
     */
    public void setEmpleado(ResponseCIBU.Empleado value) {
        this.empleado = value;
    }

    /**
     * Gets the value of the message property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCIBU.Message }
     *
     */
    public ResponseCIBU.Message getMessage() {
        return message;
    }

    /**
     * Sets the value of the message property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCIBU.Message }
     *
     */
    public void setMessage(ResponseCIBU.Message value) {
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
     *         &lt;element name="snombrecompleto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="semail" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="slugar" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="scedula" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="scelular" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="sextension" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="sdepartamento" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="sempleado" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="scargo" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="sdescripcion" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="suserid" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="scentrocosto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="srol" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="sjobfamily" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="sdivision" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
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
             { "snombrecompleto", "semail", "slugar", "scedula", "scelular", "sextension", "sdepartamento", "sempleado",
               "scargo", "sdescripcion", "suserid", "scentrocosto", "srol", "sjobfamily", "sdivision"
        })
    public static class Empleado {

        protected String snombrecompleto;
        protected String semail;
        protected String slugar;
        protected String scedula;
        protected String scelular;
        protected String sextension;
        protected String sdepartamento;
        protected String sempleado;
        protected String scargo;
        protected String sdescripcion;
        protected String suserid;
        protected String scentrocosto;
        protected String srol;
        protected String sjobfamily;
        protected String sdivision;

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
         * Gets the value of the slugar property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSlugar() {
            return slugar;
        }

        /**
         * Sets the value of the slugar property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSlugar(String value) {
            this.slugar = value;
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
         * Gets the value of the scelular property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScelular() {
            return scelular;
        }

        /**
         * Sets the value of the scelular property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScelular(String value) {
            this.scelular = value;
        }

        /**
         * Gets the value of the sextension property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSextension() {
            return sextension;
        }

        /**
         * Sets the value of the sextension property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSextension(String value) {
            this.sextension = value;
        }

        /**
         * Gets the value of the sdepartamento property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSdepartamento() {
            return sdepartamento;
        }

        /**
         * Sets the value of the sdepartamento property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSdepartamento(String value) {
            this.sdepartamento = value;
        }

        /**
         * Gets the value of the sempleado property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSempleado() {
            return sempleado;
        }

        /**
         * Sets the value of the sempleado property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSempleado(String value) {
            this.sempleado = value;
        }

        /**
         * Gets the value of the scargo property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScargo() {
            return scargo;
        }

        /**
         * Sets the value of the scargo property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScargo(String value) {
            this.scargo = value;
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
         * Gets the value of the suserid property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSuserid() {
            return suserid;
        }

        /**
         * Sets the value of the suserid property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSuserid(String value) {
            this.suserid = value;
        }

        /**
         * Gets the value of the scentrocosto property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScentrocosto() {
            return scentrocosto;
        }

        /**
         * Sets the value of the scentrocosto property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScentrocosto(String value) {
            this.scentrocosto = value;
        }

        /**
         * Gets the value of the srol property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSrol() {
            return srol;
        }

        /**
         * Sets the value of the srol property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSrol(String value) {
            this.srol = value;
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

        /**
         * Gets the value of the sdivision property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSdivision() {
            return sdivision;
        }

        /**
         * Sets the value of the sdivision property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSdivision(String value) {
            this.sdivision = value;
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
