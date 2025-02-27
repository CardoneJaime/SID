
package com.cerrejoncoal.sid.ws.generales.empleadobpmws;

import javax.jws.WebMethod;
import javax.jws.WebParam;
import javax.jws.WebResult;
import javax.jws.WebService;
import javax.jws.soap.SOAPBinding;

import javax.xml.bind.annotation.XmlSeeAlso;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredependencia.RequestBND;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredependencia.ResponseBND;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredeptoactivosinactivos.RequestBNDAI;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredeptoactivosinactivos.ResponseBNDAI;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.cadenaaprobacionempleado.RequestCAE;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.cadenaaprobacionempleado.ResponseCAE;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultaintendentebussnpartn.RequestCIB;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultaintendentebussnpartn.ResponseCIB;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultalistadoempleados.RequestCLE;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultalistadoempleados.ResponseCLE;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultardepartamentos.RequestCD;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultardepartamentos.ResponseCD;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultargerenteempleado.RequestCGE;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultargerenteempleado.ResponseCGE;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfobasicausuario.RequestCIBU;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfobasicausuario.ResponseCIBU;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfodepartamento.RequestCID;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfodepartamento.ResponseCID;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefeempleado.RequestCJE;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefeempleado.ResponseCJE;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefesempleados.RequestCJES;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefesempleados.ResponseCJES;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpadreohijodepartamento.RequestCPOHD;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpadreohijodepartamento.ResponseCPOHD;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpuestoempleado.RequestCPE;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpuestoempleado.ResponseCPE;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarrespdependencia.RequestCRD;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarrespdependencia.ResponseCRD;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciadivisionempleado.RequestCSDE;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciadivisionempleado.ResponseCSDE;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciasdivisionesdepto.RequestCSDD;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciasdivisionesdepto.ResponseCSDD;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadcedula.RequestGADCED;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadcedula.ResponseGADCED;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadcelular.RequestGADCEL;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadcelular.ResponseGADCEL;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getademail.RequestGADEM;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getademail.ResponseGADEM;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadextension.RequestGADEX;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadextension.ResponseGADEX;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadgrupos.RequestGADG;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadgrupos.ResponseGADG;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadlugar.RequestGADLG;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadlugar.ResponseGADLG;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadnombrecompleto.RequestGADNC;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadnombrecompleto.ResponseGADNC;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadusername.RequestGADUN;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadusername.ResponseGADUN;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.listadeptosactivosinactivos.RequestLDAI;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.listadeptosactivosinactivos.ResponseLDAI;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerdepartamento.RequestOD;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerdepartamento.ResponseOD;

import com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerturnosdespachotrenes.RequestOTDT;
import com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerturnosdespachotrenes.ResponseOTDT;


/**
 * This class was generated by the JAX-WS RI.
 * JAX-WS RI 2.3.0-b170214.1743
 * Generated source version: 2.2
 *
 */
@WebService(name = "EmpleadoWebService", targetNamespace = "http://empleadobpmws/")
@SOAPBinding(parameterStyle = SOAPBinding.ParameterStyle.BARE)
@XmlSeeAlso({ com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredependencia.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.buscarnombredeptoactivosinactivos.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.cadenaaprobacionempleado.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultaintendentebussnpartn.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultalistadoempleados.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultardepartamentos.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultargerenteempleado.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfobasicausuario.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarinfodepartamento.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefeempleado.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpadreohijodepartamento.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarpuestoempleado.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarrespdependencia.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciadivisionempleado.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarsuperintendenciasdivisionesdepto.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadcedula.ObjectFactory.class, com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadcelular.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.getademail.ObjectFactory.class, com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadextension.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadlugar.ObjectFactory.class, com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadnombrecompleto.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadusername.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.listadeptosactivosinactivos.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerdepartamento.ObjectFactory.class, com.cerrejoncoal.sid.ws.generales.empleadobpmws.getadgrupos.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.obtenerturnosdespachotrenes.ObjectFactory.class,
              com.cerrejoncoal.sid.ws.generales.empleadobpmws.consultarjefesempleados.ObjectFactory.class
    })
public interface EmpleadoWebService {


    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.buscarnombredependencia.ResponseBND
     */
    @WebMethod
    @WebResult(name = "responseBND", targetNamespace = "http://empleadobpmws/buscarNombreDependencia",
               partName = "payload")
    public ResponseBND buscarNombreDependencia(@WebParam(name = "requestBND",
                                                         targetNamespace =
                                                         "http://empleadobpmws/buscarNombreDependencia",
                                                         partName = "payload") RequestBND payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.buscarnombredeptoactivosinactivos.ResponseBNDAI
     */
    @WebMethod
    @WebResult(name = "responseBNDAI", targetNamespace = "http://empleadobpmws/buscarNombreDeptoActivosInactivos",
               partName = "payload")
    public ResponseBNDAI buscarNombreDeptoActivosInactivos(@WebParam(name = "requestBNDAI",
                                                                     targetNamespace =
                                                                     "http://empleadobpmws/buscarNombreDeptoActivosInactivos",
                                                                     partName = "payload") RequestBNDAI payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.cadenaaprobacionempleado.ResponseCAE
     */
    @WebMethod
    @WebResult(name = "responseCAE", targetNamespace = "http://empleadobpmws/cadenaAprobacionEmpleado",
               partName = "payload")
    public ResponseCAE cadenaAprobacionEmpleado(@WebParam(name = "requestCAE",
                                                          targetNamespace =
                                                          "http://empleadobpmws/cadenaAprobacionEmpleado",
                                                          partName = "payload") RequestCAE payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultaintendentebussnpartn.ResponseCIB
     */
    @WebMethod
    @WebResult(name = "responseCIB", targetNamespace = "http://empleadobpmws/consultaIntendenteBussnpartn",
               partName = "payload")
    public ResponseCIB consultaIntendenteBussnpartn(@WebParam(name = "requestCIB",
                                                              targetNamespace =
                                                              "http://empleadobpmws/consultaIntendenteBussnpartn",
                                                              partName = "payload") RequestCIB payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultalistadoempleados.ResponseCLE
     */
    @WebMethod
    @WebResult(name = "responseCLE", targetNamespace = "http://empleadobpmws/consultaListadoEmpleados",
               partName = "payload")
    public ResponseCLE consultaListadoEmpleados(@WebParam(name = "requestCLE",
                                                          targetNamespace =
                                                          "http://empleadobpmws/consultaListadoEmpleados",
                                                          partName = "payload") RequestCLE payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultardepartamentos.ResponseCD
     */
    @WebMethod
    @WebResult(name = "responseCD", targetNamespace = "http://empleadobpmws/consultarDepartamentos",
               partName = "payload")
    public ResponseCD consultarDepartamentos(@WebParam(name = "requestCD",
                                                       targetNamespace = "http://empleadobpmws/consultarDepartamentos",
                                                       partName = "payload") RequestCD payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultargerenteempleado.ResponseCGE
     */
    @WebMethod
    @WebResult(name = "responseCGE", targetNamespace = "http://empleadobpmws/consultarGerenteEmpleado",
               partName = "payload")
    public ResponseCGE consultarGerenteEmpleado(@WebParam(name = "requestCGE",
                                                          targetNamespace =
                                                          "http://empleadobpmws/consultarGerenteEmpleado",
                                                          partName = "payload") RequestCGE payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultarinfobasicausuario.ResponseCIBU
     */
    @WebMethod
    @WebResult(name = "responseCIBU", targetNamespace = "http://empleadobpmws/consultarInfoBasicaUsuario",
               partName = "payload")
    public ResponseCIBU consultarInfoBasicaUsuario(@WebParam(name = "requestCIBU",
                                                             targetNamespace =
                                                             "http://empleadobpmws/consultarInfoBasicaUsuario",
                                                             partName = "payload") RequestCIBU payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultarinfodepartamento.ResponseCID
     */
    @WebMethod
    @WebResult(name = "responseCID", targetNamespace = "http://empleadobpmws/consultarInfoDepartamento",
               partName = "payload")
    public ResponseCID consultarInfoDepartamento(@WebParam(name = "requestCID",
                                                           targetNamespace =
                                                           "http://empleadobpmws/consultarInfoDepartamento",
                                                           partName = "payload") RequestCID payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultarjefeempleado.ResponseCJE
     */
    @WebMethod
    @WebResult(name = "responseCJE", targetNamespace = "http://empleadobpmws/consultarJefeEmpleado",
               partName = "payload")
    public ResponseCJE consultarJefeEmpleado(@WebParam(name = "requestCJE",
                                                       targetNamespace = "http://empleadobpmws/consultarJefeEmpleado",
                                                       partName = "payload") RequestCJE payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultarjefesempleados.ResponseCJES
     */
    @WebMethod
    @WebResult(name = "responseCJES", targetNamespace = "http://empleadobpmws/consultarJefesEmpleados",
               partName = "payload")
    public ResponseCJES consultarJefesEmpleados(@WebParam(name = "requestCJES",
                                                          targetNamespace =
                                                          "http://empleadobpmws/consultarJefesEmpleados",
                                                          partName = "payload") RequestCJES payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultarpadreohijodepartamento.ResponseCPOHD
     */
    @WebMethod
    @WebResult(name = "responseCPOHD", targetNamespace = "http://empleadobpmws/consultarPadreoHijoDepartamento",
               partName = "payload")
    public ResponseCPOHD consultarPadreoHijoDepartamento(@WebParam(name = "requestCPOHD",
                                                                   targetNamespace =
                                                                   "http://empleadobpmws/consultarPadreoHijoDepartamento",
                                                                   partName = "payload") RequestCPOHD payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultarpuestoempleado.ResponseCPE
     */
    @WebMethod
    @WebResult(name = "responseCPE", targetNamespace = "http://empleadobpmws/consultarPuestoEmpleado",
               partName = "payload")
    public ResponseCPE consultarPuestoEmpleado(@WebParam(name = "requestCPE",
                                                         targetNamespace =
                                                         "http://empleadobpmws/consultarPuestoEmpleado",
                                                         partName = "payload") RequestCPE payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultarrespdependencia.ResponseCRD
     */
    @WebMethod
    @WebResult(name = "responseCRD", targetNamespace = "http://empleadobpmws/consultarRespDependencia",
               partName = "payload")
    public ResponseCRD consultarRespDependencia(@WebParam(name = "requestCRD",
                                                          targetNamespace =
                                                          "http://empleadobpmws/consultarRespDependencia",
                                                          partName = "payload") RequestCRD payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultarsuperintendenciadivisionempleado.ResponseCSDE
     */
    @WebMethod
    @WebResult(name = "responseCSDE",
               targetNamespace = "http://empleadobpmws/consultarSuperintendenciaDivisionEmpleado", partName = "payload")
    public ResponseCSDE consultarSuperintendenciaDivisionEmpleado(@WebParam(name = "requestCSDE",
                                                                            targetNamespace =
                                                                            "http://empleadobpmws/consultarSuperintendenciaDivisionEmpleado",
                                                                            partName = "payload") RequestCSDE payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.consultarsuperintendenciasdivisionesdepto.ResponseCSDD
     */
    @WebMethod
    @WebResult(name = "responseCSDD",
               targetNamespace = "http://empleadobpmws/consultarSuperintendenciasDivisionesDepto", partName = "payload")
    public ResponseCSDD consultarSuperintendenciasDivisionesDepto(@WebParam(name = "requestCSDD",
                                                                            targetNamespace =
                                                                            "http://empleadobpmws/consultarSuperintendenciasDivisionesDepto",
                                                                            partName = "payload") RequestCSDD payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.getadcedula.ResponseGADCED
     */
    @WebMethod
    @WebResult(name = "responseGADCED", targetNamespace = "http://empleadobpmws/getADCedula", partName = "payload")
    public ResponseGADCED getADCedula(@WebParam(name = "requestGADCED",
                                                targetNamespace = "http://empleadobpmws/getADCedula",
                                                partName = "payload") RequestGADCED payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.getadcelular.ResponseGADCEL
     */
    @WebMethod
    @WebResult(name = "responseGADCEL", targetNamespace = "http://empleadobpmws/getADCelular", partName = "payload")
    public ResponseGADCEL getADCelular(@WebParam(name = "requestGADCEL",
                                                 targetNamespace = "http://empleadobpmws/getADCelular",
                                                 partName = "payload") RequestGADCEL payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.getademail.ResponseGADEM
     */
    @WebMethod
    @WebResult(name = "responseGADEM", targetNamespace = "http://empleadobpmws/getADEmail", partName = "payload")
    public ResponseGADEM getADEmail(@WebParam(name = "requestGADEM",
                                              targetNamespace = "http://empleadobpmws/getADEmail", partName = "payload")
                                    RequestGADEM payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.getadextension.ResponseGADEX
     */
    @WebMethod
    @WebResult(name = "responseGADEX", targetNamespace = "http://empleadobpmws/getADExtension", partName = "payload")
    public ResponseGADEX getADExtension(@WebParam(name = "requestGADEX",
                                                  targetNamespace = "http://empleadobpmws/getADExtension",
                                                  partName = "payload") RequestGADEX payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.getadlugar.ResponseGADLG
     */
    @WebMethod
    @WebResult(name = "responseGADLG", targetNamespace = "http://empleadobpmws/getADLugar", partName = "payload")
    public ResponseGADLG getADLugar(@WebParam(name = "requestGADLG",
                                              targetNamespace = "http://empleadobpmws/getADLugar", partName = "payload")
                                    RequestGADLG payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.getadnombrecompleto.ResponseGADNC
     */
    @WebMethod
    @WebResult(name = "responseGADNC", targetNamespace = "http://empleadobpmws/getADNombreCompleto",
               partName = "payload")
    public ResponseGADNC getADNombreCompleto(@WebParam(name = "requestGADNC",
                                                       targetNamespace = "http://empleadobpmws/getADNombreCompleto",
                                                       partName = "payload") RequestGADNC payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.getadusername.ResponseGADUN
     */
    @WebMethod
    @WebResult(name = "responseGADUN", targetNamespace = "http://empleadobpmws/getADUsername", partName = "payload")
    public ResponseGADUN getADUsername(@WebParam(name = "requestGADUN",
                                                 targetNamespace = "http://empleadobpmws/getADUsername",
                                                 partName = "payload") RequestGADUN payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.listadeptosactivosinactivos.ResponseLDAI
     */
    @WebMethod
    @WebResult(name = "responseLDAI", targetNamespace = "http://empleadobpmws/listaDeptosActivosInactivos",
               partName = "payload")
    public ResponseLDAI listaDeptosActivosInactivos(@WebParam(name = "requestLDAI",
                                                              targetNamespace =
                                                              "http://empleadobpmws/listaDeptosActivosInactivos",
                                                              partName = "payload") RequestLDAI payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.obtenerdepartamento.ResponseOD
     */
    @WebMethod
    @WebResult(name = "responseOD", targetNamespace = "http://empleadobpmws/obtenerDepartamento", partName = "payload")
    public ResponseOD obtenerDepartamento(@WebParam(name = "requestOD",
                                                    targetNamespace = "http://empleadobpmws/obtenerDepartamento",
                                                    partName = "payload") RequestOD payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.getadgrupos.ResponseGADG
     */
    @WebMethod
    @WebResult(name = "responseGADG", targetNamespace = "http://empleadobpmws/getADGrupos", partName = "payload")
    public ResponseGADG getADGrupos(@WebParam(name = "requestGADG",
                                              targetNamespace = "http://empleadobpmws/getADGrupos",
                                              partName = "payload") RequestGADG payload);

    /**
     *
     * @param payload
     * @return
     *     returns empleadobpmws.obtenerturnosdespachotrenes.ResponseOTDT
     */
    @WebMethod
    @WebResult(name = "responseOTDT", targetNamespace = "http://empleadobpmws/obtenerTurnosDespachoTrenes",
               partName = "payload")
    public ResponseOTDT obtenerTurnosDespachoTrenes(@WebParam(name = "requestOTDT",
                                                              targetNamespace =
                                                              "http://empleadobpmws/obtenerTurnosDespachoTrenes",
                                                              partName = "payload") RequestOTDT payload);

}
