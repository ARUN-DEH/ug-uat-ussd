package com.inm.hif.host.protocolhandler.impl;

import java.io.StringWriter;
import java.util.Properties;

import javax.xml.soap.SOAPConnection;
import javax.xml.soap.SOAPConnectionFactory;
import javax.xml.soap.SOAPMessage;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.stream.StreamResult;

import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.common.MBAConstants;
import com.infosys.mba.framework.common.MBAErrorConstants;
import com.infosys.mba.framework.common.exception.CriticalException;
import com.infosys.mba.framework.common.logging.LogManager;
import com.infosys.mba.framework.commonweb.context.OpContext;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.radien6.subframework.integration.core.ProtocolHandler;
import com.infosys.radien6.subframework.integration.core.error.ProtocolHandlerException;
import com.infosys.radien6.subframework.integration.model.HostMessage;
import com.infosys.radien6.subframework.integration.model.impl.HostMessageImpl;
import com.inm.hif.host.rest.CustomINMRestClient;

public class RESTProtocolHandler implements ProtocolHandler {

	private Properties properties;

	/**
	 * Description: Method to intialize the properties
	 * 
	 * @param : Properties
	 */
	public void init(Properties properties) {
		System.out.println("::::::::::::::::::::::::");
		this.properties = properties;
		System.out.println(":::::::::::::::::::::::: Properties: " + properties.size());
	}

	/**
	 * Description: Method called by HIF Framework to make the Host calls
	 * 
	 * @param : HostMessage
	 * @return: HostMessage
	 */
	public HostMessage transceive(HostMessage hostMessageObj) throws ProtocolHandlerException {

		HostMessageImpl reqObj = (HostMessageImpl) hostMessageObj;
		ICacheManager cm = reqObj.getCacheManager();
		HostMessageImpl responseMessage = new HostMessageImpl();

		String messageName = reqObj.getMessageName();
		try {
			System.out.println( ":::::::::::::::::::::::: messageName " + messageName);
			String URL = properties.getProperty("BASE_URL");
			LogManager.logDebug(cm, "END_POINT_URL : " + URL);

			String httpMethod = properties.getProperty("REQUEST_METHOD");
			String responseString;

			CustomINMRestClient restClient = new CustomINMRestClient();

			restClient.setProperties(this.properties);

			String bearerToken;
			bearerToken = (String) hostMessageObj.getCacheManager().get("DEH_TOKEN");
			if (null == bearerToken || bearerToken.length() == 0)
				bearerToken = restClient.getBearerToken(((OpContext) cm.getSessionData(MBAConstants.OPERATING_CONTEXT)),
						hostMessageObj);

			if (null != bearerToken && bearerToken.length() != 0) {
				hostMessageObj.getCacheManager().put("DEH_TOKEN", bearerToken);
				httpMethod = (String) cm.get("REQUEST_METHOD");
			}

			if (httpMethod == null || httpMethod.equals(""))
				throw new CriticalException(hostMessageObj.getCacheManager().getContext(), "HTTP Method is null", 0);

			// Check if bearer token generation is successful
			if (null != bearerToken && bearerToken.length() != 0) {

				httpMethod = (String) cm.get("REQUEST_METHOD");

				if (httpMethod.equalsIgnoreCase("POST")) {
					responseString = restClient.post(((OpContext) cm.getSessionData(MBAConstants.OPERATING_CONTEXT)),
							hostMessageObj, bearerToken);
				} else if (httpMethod.equalsIgnoreCase("GET")) {
					responseString = restClient.get(((OpContext) cm.getSessionData(MBAConstants.OPERATING_CONTEXT)),
							hostMessageObj, bearerToken);
				} else if (httpMethod.equalsIgnoreCase("PUT")) {
					responseString = restClient.put(((OpContext) cm.getSessionData(MBAConstants.OPERATING_CONTEXT)),
							hostMessageObj, bearerToken);
				} else if (httpMethod.equalsIgnoreCase("DELETE")) {
					responseString = restClient.delete(((OpContext) cm.getSessionData(MBAConstants.OPERATING_CONTEXT)),
							hostMessageObj, bearerToken);
				} else {
					throw new CriticalException(MBAErrorConstants.Generic_Critical_Exception, "", "");
				}
				System.out.println("::::::::::: Response String " + responseString);
			} else {

				// Throw exception
				LogManager.log(((OpContext) cm.getSessionData(MBAConstants.OPERATING_CONTEXT)),
						"==CustomRESTHTTPHandler, <<transceive>>, Token generation failed for Request:: " + messageName,
						LogManager.ERROR);

				throw new CriticalException(((OpContext) cm.getSessionData(MBAConstants.OPERATING_CONTEXT)),
						"==CustomRESTHTTPHandler, <<transceive>>, Token generation failed for Request:: " + messageName,
						101);
			}

//			responseMessage.setResponseHeaders(hostMessageObj.getResponseHeaders());
			responseMessage.setMessage(responseString);
		} catch (Exception ce) {
			ce.printStackTrace();
			System.out.println( ce);
			throw new ProtocolHandlerException();
//			throw new ChannelHandlerException(pContext.getFEBATransactionContext(), "FEBAHF0044",
//				"Rest api invocation failed for message[" + pHostMessage.getMessageName() + "]", 1524, ce,
//				new com.infosys.feba.framework.common.exception.AdditionalParam[0]);
		}
		responseMessage.setCacheManager(cm);
		return (HostMessage) responseMessage;
	}

}