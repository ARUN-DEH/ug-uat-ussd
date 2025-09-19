/**
 * SMSForceChangePasswordTransformer.java
 *
 * COPYRIGHT NOTICE:
 * Copyright (c) 2007 Infosys Technologies Limited, Electronic City,
 * Hosur Road, Bangalore - 560 100, India.
 * All Rights Reserved.
 *
 * This software is the confidential and proprietary information of
 * Infosys Technologies Ltd. ("Confidential Information"). You shall
 * not disclose such Confidential Information and shall use it only
 * in accordance with the terms of the license agreement you entered
 * into with Infosys.
 */

package com.infosys.hif.host.fb1102.transformer;

import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;

import org.w3c.dom.Document;

import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.common.ApplicationCache;
import com.infosys.mba.framework.common.MBAConstants;
import com.infosys.mba.framework.common.logging.LogManager;
import com.infosys.mba.framework.commonweb.context.OpContext;
import com.infosys.mba.framework.controller.MbaPropertyLoader;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.mbanking.util.MBankingUtility;
import com.infosys.radien6.subframework.integration.config.HostMessageConfig;
import com.infosys.radien6.subframework.integration.core.MessageTransformer;
import com.infosys.radien6.subframework.integration.core.error.MessageTransformerException;
import com.infosys.radien6.subframework.integration.model.HostMessage;
import com.infosys.radien6.subframework.integration.model.Message;
import com.infosys.radien6.subframework.integration.model.impl.HostMessageImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageBodyImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageImpl;

/**
 * Description: This class is used to ForceChangePassword the user for USSD
 * 
 * @author : Nikhita_k
 * @since : November 15,2011
 */
public class SMSForceChangePasswordTransformer implements MessageTransformer {
	private HostMessageConfig hostMessageConfig;

	/**
	 * Description: The response from backend is processed here.
	 */
	public Message fromHostMessage(HostMessage hostMessage) {

		HostMessageImpl responseHostMessage = (HostMessageImpl) hostMessage;
		MessageImpl responseMessage = new MessageImpl();
		String responseString = (String) responseHostMessage.getMessage();
		String queryString = null;
		Object queryResult = null;
		XPathExpression xPathExpression = null;
		ICacheManager cm = responseHostMessage.getCacheManager();
		String errMsg = null;
		StringBuffer sbf = new StringBuffer();
		
		try {
			Document responseXmlDoc = MBankingUtility.getDocument(responseString);
			// create XPath object
			XPath xPath = XPathFactory.newInstance().newXPath();
			
			//Session Id
			queryString = "ForceChangePasswordResponse/header/SESSION/SESSION_ID";
			xPathExpression = xPath.compile(queryString.concat("/text()"));
			queryResult = xPathExpression.evaluate(responseXmlDoc);
			String sessionId = queryResult.toString();
			
			// Form Id
			queryString = "ForceChangePasswordResponse/header/SESSION/FORM_ID";
			xPathExpression = xPath.compile(queryString.concat("/text()"));
			queryResult = xPathExpression.evaluate(responseXmlDoc);
			String formId = queryResult.toString();

			/**
			 * Error Block
			 */
			queryString = "ForceChangePasswordResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";
			xPathExpression = xPath.compile(queryString.concat("/text()"));
			queryResult = xPathExpression.evaluate(responseXmlDoc);

			if(!("SU".equalsIgnoreCase(queryResult.toString())||"BC".equalsIgnoreCase(queryResult.toString()))){

				if("".equals(queryResult.toString())){
					errMsg = "Sorry for the inconvenience.Please login after some time";
				 }
				else{
					queryString = "ForceChangePasswordResponse/header/STATUS/MESSAGE/MESSAGE_CODE";
					xPathExpression = xPath.compile(queryString.concat("/text()"));
					queryResult = xPathExpression.evaluate(responseXmlDoc);
					String errCode = queryResult.toString();
					if(errCode.equals("106171")||errCode.equals("100475")||errCode.equals("106371")){
						sbf.append("<ResponseCode>");
						sbf.append(errCode);
						sbf.append("</ResponseCode>");
						sbf.append("<FormId>");
						sbf.append(formId);
						sbf.append("</FormId>");
						sbf.append("<SessionId>");
						sbf.append(sessionId);
						sbf.append("</SessionId>");
						cm.put("SMS_MESG", sbf.toString());

						// put mConnect format response xml in a cache
						cm.put("RESPONSE_XML", sbf.toString());
						 MessageBodyImpl messageBody = new MessageBodyImpl();
							messageBody.setObject(cm);
							responseMessage.setMessageBody(messageBody);

							return responseMessage;
					}
					
					sbf.append("<ResponseCode>");
					sbf.append(errCode);
					sbf.append("</ResponseCode>");
					sbf.append("<FormId>");
					sbf.append(formId);
					sbf.append("</FormId>");
					sbf.append("<SessionId>");
					sbf.append(sessionId);
					sbf.append("</SessionId>");

					String errorMsgProperties = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_ERROR_PROPERTIES");
					String hostName = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");

					try{
					/* changed for bug Bug 1494 */
						errMsg = FilePropertyManager.getProperty(hostName+"_"+errCode,errorMsgProperties,cm);
					/* changed for bug Bug 1494 */
					}
					catch(Exception e){
						sbf.append("<ResponseMsg>");
						queryString = "ForceChangePasswordResponse/header/STATUS/MESSAGE/MESSAGE_DESC";
						xPathExpression = xPath.compile(queryString.concat("/text()"));
						queryResult = xPathExpression.evaluate(responseXmlDoc);
						errMsg = queryResult.toString();
						errMsg = errMsg + "</ResponseMsg>";
					}
				}
				sbf.append(errMsg);
				cm.put("SMS_MESG", sbf.toString());
				responseMessage.setMessageBody(null);
				return responseMessage;
			}
			else{
			
				String smsMsgProperties = (String) MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
				//String smsMsg = FilePropertyManager.getProperty("USSD_FORCEPWDCHG",smsMsgProperties);
				
				sbf.append("<ResponseCode>0444</ResponseCode>");
				
				sbf.append("<SessionId>");
				sbf.append(sessionId);
				sbf.append("</SessionId>");
								
				sbf.append("<FormId>");
				sbf.append(formId);
				sbf.append("</FormId>");
				
				
				
//                String udf=null;
//				
//				xPathExpression = xPath.compile("ForceChangePasswordResponse/UserDetails/DATE_FORMAT".concat("/text()"));
//				queryResult = xPathExpression.evaluate(responseXmlDoc);
//
//				if (!"".equals(queryResult)){
//					udf="udf"+"_"+queryResult.toString();
//				}
//				else{
//					udf="udf"+"_"+ApplicationCache.getPRPM("MB_DATE_FORMAT", cm);
//				}
//				sbf.append("<ResponseMsg>");
//				sbf.append(udf);
//				sbf.append("</ResponseMsg>");
//				//sbf.append(smsMsg);
				sbf.append("<ResponseMsg>");
				queryString = "ForceChangePasswordResponse/header/STATUS/MESSAGE/MESSAGE_DESC";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				errMsg = queryResult.toString();
				errMsg = errMsg + "</ResponseMsg>";
				sbf.append(errMsg);
				String newPassword = cm.get("NEW_PWD").toString();
				
				cm.put("password", newPassword);
				
				cm.put("SMS_MESG", sbf.toString());
				// put mConnect format response xml in a cache
				cm.put("RESPONSE_XML", sbf.toString());
			}

		} catch (Exception e) {
			//e.printStackTrace();	//checkmarx fix for TOL 894644
			LogManager.logError(null, e);
			throw new MessageTransformerException();
		}
	       MessageBodyImpl messageBody = new MessageBodyImpl();
			messageBody.setObject(cm);
			responseMessage.setMessageBody(messageBody);
			return responseMessage;
	}

	public HostMessageConfig getHostMessageConfig() {
		return hostMessageConfig;
	}

	public void setMessageConfig(HostMessageConfig hostMessageConfig) {
		this.hostMessageConfig = hostMessageConfig;
	}

	/**
	 * Description: The method fetches data from Vo and make a VO to be sent to
	 * the back end for service call.
	 */
	public HostMessage toHostMessage(Message message) {
		MessageImpl requestMessage = (MessageImpl) message;
		ICacheManager cm = (ICacheManager) requestMessage.getMessageBody().getObject();
		StringBuffer sbf = new StringBuffer();
		HostMessageImpl requestHostMessage = new HostMessageImpl();
		requestHostMessage.setMessageName(requestMessage.getMessageName());
		OpContext ctx = null;
		ctx = (OpContext) cm.getSessionData(MBAConstants.OPERATING_CONTEXT);
		try {
			sbf.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
			sbf.append("<ForceChangePasswordRequest xmlns=\"http://www.infosys.com/request/ForceChangePassword\"\n");
			sbf.append("xmlns:hd=\"http://www.infosys.com/request/header\"\n");
			sbf.append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
			sbf.append("xsi:schemaLocation=\"http://www.infosys.com/request/ForceChangePassword ForceChangePasswordRequest.xsd\">\n");
			
			sbf.append("<hd:header>\n");

			/** BANK_ID mapping
			 */
			sbf.append("<hd:BANK_ID>").append(ctx.getContextData().get("BANK_ID").toString()).append("</hd:BANK_ID>\n");
			
			/** LANGUAGE_ID mapping
			 */
			sbf.append("<hd:LANGUAGE_ID>").append(ctx.getContextData().get("LANGUAGE_ID").toString()).append("</hd:LANGUAGE_ID>\n");

			/** CHANNEL_ID mapping
			 */
			sbf.append("<hd:CHANNEL_ID>").append(ctx.getContextData().get("CHANNEL_ID").toString()).append("</hd:CHANNEL_ID>\n");
			/** User type mapping
			 */
			sbf.append("<hd:LOGIN_FLAG>").append("1").append("</hd:LOGIN_FLAG>\n");

			/** __SRVCID__ mapping
			 */
			sbf.append("<hd:__SRVCID__>FCPWD</hd:__SRVCID__>\n");

			/** OPFMT mapping
			 */
			sbf.append("<hd:OPFMT>XML</hd:OPFMT>\n");

			/** IPFMT mapping
			 */
			sbf.append("<hd:IPFMT>XML</hd:IPFMT>\n");

			/** User principal
			 */
			sbf.append("<hd:USER_PRINCIPAL>").append(ctx.getContextData().get("SMS_DEVICEID").toString()).append("</hd:USER_PRINCIPAL>\n");
			
			/**
			 * This gives the Corp Principal
			 */
			sbf.append("<hd:CORP_PRINCIPAL>").append(ctx.getContextData().get("SMS_DEVICEID").toString()).append("</hd:CORP_PRINCIPAL>\n");

			/** Access code
			 */
			sbf.append("<hd:ACCESS_CODE>").append(cm.get("OLD_PWD").toString()).append("</hd:ACCESS_CODE>\n");
			/** STATE
			 */
			sbf.append("<hd:STATEMODE>N</hd:STATEMODE>\n");
			/** FORM ID
			 */
			String formId=cm.getSessionData("USSD_FORM_ID").toString();
			if(formId.equals("")){
				formId="0";
			}
			
			sbf.append("<hd:FORM_ID>").append(formId).append("</hd:FORM_ID>\n");
			sbf.append("</hd:header>\n");
			/** Transaction type
			 */
			sbf.append("<ForceChangePassword>");
			sbf.append("<USSD_PIN>").append(cm.get("OLD_PWD").toString()).append("</USSD_PIN>\n");
			sbf.append("<NEW_USSD_PIN>").append(cm.get("NEW_PWD").toString()).append("</NEW_USSD_PIN>\n");	
			sbf.append("<RETYPE_NEW_USSD_PIN>").append(cm.get("CONFIRMED_PWD").toString()).append("</RETYPE_NEW_USSD_PIN>\n");
			sbf.append("<FORCE_MODE_VALUE_CHANGE_FLAG>Y</FORCE_MODE_VALUE_CHANGE_FLAG>\n");	
			/* 1317 START */
			sbf.append("<TRANSACTION_PWD></TRANSACTION_PWD>\n");
			sbf.append("<TRANSACTION_NEW_PWD></TRANSACTION_NEW_PWD>\n");	
			sbf.append("<RETYPE_TRANSACTION_PWD></RETYPE_TRANSACTION_PWD>\n");
			
			sbf.append("<SIGNON_PWD></SIGNON_PWD>\n");
			sbf.append("<SIGNON_NEW_PWD></SIGNON_NEW_PWD>\n");	
			sbf.append("<RETYPE_SIGNON_PWD></RETYPE_SIGNON_PWD>\n");
			
			sbf.append("<FORCE_SIGNON_PWD_CHANGE></FORCE_SIGNON_PWD_CHANGE>\n");
			sbf.append("<FORCE_TXN_PWD_CHANGE></FORCE_TXN_PWD_CHANGE>\n");	
				/* 1317 END */
			
			sbf.append("</ForceChangePassword></ForceChangePasswordRequest>\n");
		} catch (Exception e) {
			//e.printStackTrace();		//checkmarx fix for TOL 894644
			LogManager.logError(null, e);
			throw new MessageTransformerException();
		}
		requestHostMessage.setMessage(sbf.toString());
		requestHostMessage.setCacheManager(cm);
		return requestHostMessage;
	}
}