
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadnombrecompleto;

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
 *         &lt;element name="suser" type="{http://www.w3.org/2001/XMLSchema}string"/&gt;
 *       &lt;/sequence&gt;
 *     &lt;/restriction&gt;
 *   &lt;/complexContent&gt;
 * &lt;/complexType&gt;
 * </pre>
 *
 *
 */
@XmlAccessorType(XmlAccessType.FIELD)
@XmlType(name = "", propOrder = { "suser" })
@XmlRootElement(name = "requestGADNC")
public class RequestGADNC {

    @XmlElement(required = true)
    protected String suser;

    /**
     * Gets the value of the suser property.
     *
     * @return
     *     possible object is
     *     {@link String }
     *
     */
    public String getSuser() {
        return suser;
    }

    /**
     * Sets the value of the suser property.
     *
     * @param value
     *     allowed object is
     *     {@link String }
     *
     */
    public void setSuser(String value) {
        this.suser = value;
    }

}
