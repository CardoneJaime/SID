
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciadivisionempleado;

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
 *         &lt;element name="scedula" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *         &lt;element name="suser" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *       &lt;/sequence&gt;
 *     &lt;/restriction&gt;
 *   &lt;/complexContent&gt;
 * &lt;/complexType&gt;
 * </pre>
 *
 *
 */
@XmlAccessorType(XmlAccessType.FIELD)
@XmlType(name = "", propOrder = { "scedula", "suser" })
@XmlRootElement(name = "requestCSDE")
public class RequestCSDE {

    protected String scedula;
    protected String suser;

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
