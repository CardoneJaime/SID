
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
 *         &lt;element name="semplid" type="{http://www.w3.org/2001/XMLSchema}string" maxOccurs="unbounded" minOccurs="0"/&gt;
 *         &lt;element name="sdependencia" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *         &lt;element name="sfechadesde" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *         &lt;element name="sfechahasta" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *       &lt;/sequence&gt;
 *     &lt;/restriction&gt;
 *   &lt;/complexContent&gt;
 * &lt;/complexType&gt;
 * </pre>
 *
 *
 */
@XmlAccessorType(XmlAccessType.FIELD)
@XmlType(name = "", propOrder = { "semplid", "sdependencia", "sfechadesde", "sfechahasta" })
@XmlRootElement(name = "requestOTDT")
public class RequestOTDT {

    protected List<String> semplid;
    protected String sdependencia;
    @XmlElement(required = true)
    protected String sfechadesde;
    @XmlElement(required = true)
    protected String sfechahasta;

    /**
     * Gets the value of the semplid property.
     *
     * <p>
     * This accessor method returns a reference to the live list,
     * not a snapshot. Therefore any modification you make to the
     * returned list will be present inside the JAXB object.
     * This is why there is not a <CODE>set</CODE> method for the semplid property.
     *
     * <p>
     * For example, to add a new item, do as follows:
     * <pre>
     *    getSemplid().add(newItem);
     * </pre>
     *
     *
     * <p>
     * Objects of the following type(s) are allowed in the list
     * {@link String }
     *
     *
     */
    public List<String> getSemplid() {
        if (semplid == null) {
            semplid = new ArrayList<String>();
        }
        return this.semplid;
    }

    /**
     * Gets the value of the sdependencia property.
     *
     * @return
     *     possible object is
     *     {@link String }
     *
     */
    public String getSdependencia() {
        return sdependencia;
    }

    /**
     * Sets the value of the sdependencia property.
     *
     * @param value
     *     allowed object is
     *     {@link String }
     *
     */
    public void setSdependencia(String value) {
        this.sdependencia = value;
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

}
