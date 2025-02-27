
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefeempleado;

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
 *         &lt;element name="susuariored" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *         &lt;element name="scedula" type="{http://www.w3.org/2001/XMLSchema}long" minOccurs="0"/&gt;
 *       &lt;/sequence&gt;
 *     &lt;/restriction&gt;
 *   &lt;/complexContent&gt;
 * &lt;/complexType&gt;
 * </pre>
 *
 *
 */
@XmlAccessorType(XmlAccessType.FIELD)
@XmlType(name = "", propOrder = { "susuariored", "scedula" })
@XmlRootElement(name = "requestCJE")
public class RequestCJE {

    protected String susuariored;
    protected Long scedula;

    /**
     * Gets the value of the susuariored property.
     *
     * @return
     *     possible object is
     *     {@link String }
     *
     */
    public String getSusuariored() {
        return susuariored;
    }

    /**
     * Sets the value of the susuariored property.
     *
     * @param value
     *     allowed object is
     *     {@link String }
     *
     */
    public void setSusuariored(String value) {
        this.susuariored = value;
    }

    /**
     * Gets the value of the scedula property.
     *
     * @return
     *     possible object is
     *     {@link Long }
     *
     */
    public Long getScedula() {
        return scedula;
    }

    /**
     * Sets the value of the scedula property.
     *
     * @param value
     *     allowed object is
     *     {@link Long }
     *
     */
    public void setScedula(Long value) {
        this.scedula = value;
    }

}
