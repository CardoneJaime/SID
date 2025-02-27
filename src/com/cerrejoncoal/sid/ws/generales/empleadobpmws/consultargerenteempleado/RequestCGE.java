
package com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultargerenteempleado;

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
 *         &lt;element name="scedulaempleado" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *         &lt;element name="scoddepartamento" type="{http://www.w3.org/2001/XMLSchema}string" minOccurs="0"/&gt;
 *       &lt;/sequence&gt;
 *     &lt;/restriction&gt;
 *   &lt;/complexContent&gt;
 * &lt;/complexType&gt;
 * </pre>
 *
 *
 */
@XmlAccessorType(XmlAccessType.FIELD)
@XmlType(name = "", propOrder = { "scedulaempleado", "scoddepartamento" })
@XmlRootElement(name = "requestCGE")
public class RequestCGE {

    protected String scedulaempleado;
    protected String scoddepartamento;

    /**
     * Gets the value of the scedulaempleado property.
     *
     * @return
     *     possible object is
     *     {@link String }
     *
     */
    public String getScedulaempleado() {
        return scedulaempleado;
    }

    /**
     * Sets the value of the scedulaempleado property.
     *
     * @param value
     *     allowed object is
     *     {@link String }
     *
     */
    public void setScedulaempleado(String value) {
        this.scedulaempleado = value;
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

}
