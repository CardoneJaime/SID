
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefesempleados;

import javax.xml.bind.annotation.XmlAccessType;
import javax.xml.bind.annotation.XmlAccessorType;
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
 *         &lt;element name="scodigo" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *         &lt;element name="snombre" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *         &lt;element name="sdepartamentogerencia" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *         &lt;element name="sgerencia" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *         &lt;element name="sdivision" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *         &lt;element name="sjefedivision" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *         &lt;element name="scedulasupdte" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *         &lt;element name="scedulagerente" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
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
         { "scodigo", "snombre", "sdepartamentogerencia", "sgerencia", "sdivision", "sjefedivision", "scedulasupdte",
           "scedulagerente"
    })
@XmlRootElement(name = "responseCJES")
public class ResponseCJES {

    protected String scodigo;
    protected String snombre;
    protected String sdepartamentogerencia;
    protected String sgerencia;
    protected String sdivision;
    protected String sjefedivision;
    protected String scedulasupdte;
    protected String scedulagerente;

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
     * Gets the value of the sdepartamentogerencia property.
     *
     * @return
     *     possible object is
     *     {@link String }
     *
     */
    public String getSdepartamentogerencia() {
        return sdepartamentogerencia;
    }

    /**
     * Sets the value of the sdepartamentogerencia property.
     *
     * @param value
     *     allowed object is
     *     {@link String }
     *
     */
    public void setSdepartamentogerencia(String value) {
        this.sdepartamentogerencia = value;
    }

    /**
     * Gets the value of the sgerencia property.
     *
     * @return
     *     possible object is
     *     {@link String }
     *
     */
    public String getSgerencia() {
        return sgerencia;
    }

    /**
     * Sets the value of the sgerencia property.
     *
     * @param value
     *     allowed object is
     *     {@link String }
     *
     */
    public void setSgerencia(String value) {
        this.sgerencia = value;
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

    /**
     * Gets the value of the sjefedivision property.
     *
     * @return
     *     possible object is
     *     {@link String }
     *
     */
    public String getSjefedivision() {
        return sjefedivision;
    }

    /**
     * Sets the value of the sjefedivision property.
     *
     * @param value
     *     allowed object is
     *     {@link String }
     *
     */
    public void setSjefedivision(String value) {
        this.sjefedivision = value;
    }

    /**
     * Gets the value of the scedulasupdte property.
     *
     * @return
     *     possible object is
     *     {@link String }
     *
     */
    public String getScedulasupdte() {
        return scedulasupdte;
    }

    /**
     * Sets the value of the scedulasupdte property.
     *
     * @param value
     *     allowed object is
     *     {@link String }
     *
     */
    public void setScedulasupdte(String value) {
        this.scedulasupdte = value;
    }

    /**
     * Gets the value of the scedulagerente property.
     *
     * @return
     *     possible object is
     *     {@link String }
     *
     */
    public String getScedulagerente() {
        return scedulagerente;
    }

    /**
     * Sets the value of the scedulagerente property.
     *
     * @param value
     *     allowed object is
     *     {@link String }
     *
     */
    public void setScedulagerente(String value) {
        this.scedulagerente = value;
    }

}
