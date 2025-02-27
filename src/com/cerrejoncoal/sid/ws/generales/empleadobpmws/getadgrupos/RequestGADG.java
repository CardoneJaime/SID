
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadgrupos;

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
 *         &lt;element name="semplid" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *       &lt;/sequence&gt;
 *     &lt;/restriction&gt;
 *   &lt;/complexContent&gt;
 * &lt;/complexType&gt;
 * </pre>
 *
 *
 */
@XmlAccessorType(XmlAccessType.FIELD)
@XmlType(name = "", propOrder = { "semplid" })
@XmlRootElement(name = "requestGADG")
public class RequestGADG {

    @XmlElement(required = true)
    protected String semplid;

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

}
