
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultalistadoempleados;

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
 *         &lt;element name="empleado" maxOccurs="unbounded" minOccurs="0"&gt;
 *           &lt;complexType&gt;
 *             &lt;complexContent&gt;
 *               &lt;restriction base="{http://www.w3.org/2001/XMLSchema}anyType"&gt;
 *                 &lt;sequence&gt;
 *                   &lt;element name="snombrecompleto" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="lcedula" type="{http://www.w3.org/2001/XMLSchema}long"/&gt;
 *                   &lt;element name="scoddepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sdescripciondepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="ssuperintendenciadivision" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sgrupo" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sseccion" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="srol" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="scargo" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="semail" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="sextension" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="suserid" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *                   &lt;element name="stelefono" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="slugar" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="sccosto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="stipocontrato" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="sjobfamily" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="snumeroarchivo" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="sciudadresidencia" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *                   &lt;element name="scodsindicato" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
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
@XmlType(name = "", propOrder = { "empleado", "message" })
@XmlRootElement(name = "responseCLE")
public class ResponseCLE {

    protected List<ResponseCLE.Empleado> empleado;
    protected ResponseCLE.Message message;

    /**
     * Gets the value of the empleado property.
     *
     * <p>
     * This accessor method returns a reference to the live list,
     * not a snapshot. Therefore any modification you make to the
     * returned list will be present inside the JAXB object.
     * This is why there is not a <CODE>set</CODE> method for the empleado property.
     *
     * <p>
     * For example, to add a new item, do as follows:
     * <pre>
     *    getEmpleado().add(newItem);
     * </pre>
     *
     *
     * <p>
     * Objects of the following type(s) are allowed in the list
     * {@link ResponseCLE.Empleado }
     *
     *
     */
    public List<ResponseCLE.Empleado> getEmpleado() {
        if (empleado == null) {
            empleado = new ArrayList<ResponseCLE.Empleado>();
        }
        return this.empleado;
    }

    /**
     * Gets the value of the message property.
     *
     * @return
     *     possible object is
     *     {@link ResponseCLE.Message }
     *
     */
    public ResponseCLE.Message getMessage() {
        return message;
    }

    /**
     * Sets the value of the message property.
     *
     * @param value
     *     allowed object is
     *     {@link ResponseCLE.Message }
     *
     */
    public void setMessage(ResponseCLE.Message value) {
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
     *         &lt;element name="snombrecompleto" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="lcedula" type="{http://www.w3.org/2001/XMLSchema}long"/&gt;
     *         &lt;element name="scoddepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sdescripciondepartamento" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="ssuperintendenciadivision" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sgrupo" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sseccion" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="srol" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="scargo" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="semail" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="sextension" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="suserid" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
     *         &lt;element name="stelefono" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="slugar" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="sccosto" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="stipocontrato" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="sjobfamily" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="snumeroarchivo" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="sciudadresidencia" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
     *         &lt;element name="scodsindicato" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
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
             { "snombrecompleto", "lcedula", "scoddepartamento", "sdescripciondepartamento",
               "ssuperintendenciadivision", "sgrupo", "sseccion", "srol", "scargo", "semail", "sextension", "suserid",
               "stelefono", "slugar", "sccosto", "stipocontrato", "sjobfamily", "snumeroarchivo", "sciudadresidencia",
               "scodsindicato"
        })
    public static class Empleado {

        @XmlElement(required = true)
        protected String snombrecompleto;
        protected long lcedula;
        @XmlElement(required = true)
        protected String scoddepartamento;
        @XmlElement(required = true)
        protected String sdescripciondepartamento;
        @XmlElement(required = true)
        protected String ssuperintendenciadivision;
        @XmlElement(required = true)
        protected String sgrupo;
        @XmlElement(required = true)
        protected String sseccion;
        @XmlElement(required = true)
        protected String srol;
        @XmlElement(required = true)
        protected String scargo;
        @XmlElement(required = true)
        protected String semail;
        @XmlElement(required = true)
        protected String sextension;
        @XmlElement(required = true)
        protected String suserid;
        protected String stelefono;
        protected String slugar;
        protected String sccosto;
        protected String stipocontrato;
        protected String sjobfamily;
        protected String snumeroarchivo;
        protected String sciudadresidencia;
        protected String scodsindicato;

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
         * Gets the value of the lcedula property.
         *
         */
        public long getLcedula() {
            return lcedula;
        }

        /**
         * Sets the value of the lcedula property.
         *
         */
        public void setLcedula(long value) {
            this.lcedula = value;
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
         * Gets the value of the ssuperintendenciadivision property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSsuperintendenciadivision() {
            return ssuperintendenciadivision;
        }

        /**
         * Sets the value of the ssuperintendenciadivision property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSsuperintendenciadivision(String value) {
            this.ssuperintendenciadivision = value;
        }

        /**
         * Gets the value of the sgrupo property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSgrupo() {
            return sgrupo;
        }

        /**
         * Sets the value of the sgrupo property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSgrupo(String value) {
            this.sgrupo = value;
        }

        /**
         * Gets the value of the sseccion property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSseccion() {
            return sseccion;
        }

        /**
         * Sets the value of the sseccion property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSseccion(String value) {
            this.sseccion = value;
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
         * Gets the value of the stelefono property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getStelefono() {
            return stelefono;
        }

        /**
         * Sets the value of the stelefono property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setStelefono(String value) {
            this.stelefono = value;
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
         * Gets the value of the sccosto property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSccosto() {
            return sccosto;
        }

        /**
         * Sets the value of the sccosto property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSccosto(String value) {
            this.sccosto = value;
        }

        /**
         * Gets the value of the stipocontrato property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getStipocontrato() {
            return stipocontrato;
        }

        /**
         * Sets the value of the stipocontrato property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setStipocontrato(String value) {
            this.stipocontrato = value;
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
         * Gets the value of the snumeroarchivo property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSnumeroarchivo() {
            return snumeroarchivo;
        }

        /**
         * Sets the value of the snumeroarchivo property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSnumeroarchivo(String value) {
            this.snumeroarchivo = value;
        }

        /**
         * Gets the value of the sciudadresidencia property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getSciudadresidencia() {
            return sciudadresidencia;
        }

        /**
         * Sets the value of the sciudadresidencia property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setSciudadresidencia(String value) {
            this.sciudadresidencia = value;
        }

        /**
         * Gets the value of the scodsindicato property.
         *
         * @return
         *     possible object is
         *     {@link String }
         *
         */
        public String getScodsindicato() {
            return scodsindicato;
        }

        /**
         * Sets the value of the scodsindicato property.
         *
         * @param value
         *     allowed object is
         *     {@link String }
         *
         */
        public void setScodsindicato(String value) {
            this.scodsindicato = value;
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
