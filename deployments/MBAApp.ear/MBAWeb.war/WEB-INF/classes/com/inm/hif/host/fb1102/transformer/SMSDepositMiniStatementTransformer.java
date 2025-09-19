/**
 * SMSDepositMiniStatementTransformer.java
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

package com.inm.hif.host.fb1102.transformer;
import java.util.HashMap;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;

import org.apache.log4j.Logger;
import org.w3c.dom.Document;

import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.common.MBAConstants;
import com.infosys.mba.framework.common.MBArchConstant;
import com.infosys.mba.framework.common.logging.LogManager;
import com.infosys.mba.framework.commonweb.context.OpContext;
import com.infosys.mba.framework.controller.MbaPropertyLoader;
import com.infosys.mba.framework.sms.SMSCommandManager;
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
import com.infosys.tool.CryptManager;

/**
		*	Description: This  class is used to fetch the Mini Statement of the
        *	Deposit Accounts the user wishes to view.
		*	@author :irfan_huda
		*	@since  :

 */
public class SMSDepositMiniStatementTransformer implements MessageTransformer {
	private HostMessageConfig hostMessageConfig;
	private static Logger SMSlogger = Logger.getLogger(SMSCommandManager.class.getName());
	private String accountID = null;

	public Message fromHostMessage(HostMessage hostMessage){

		HostMessageImpl responseHostMessage = (HostMessageImpl)hostMessage;
		MessageImpl  responseMessage = new MessageImpl();
		String responseString = (String) responseHostMessage.getMessage();
		ICacheManager cm = responseHostMessage.getCacheManager();
		String response = null;

		SMSlogger.debug("SMSMiniStatementTransformer ====> AccNo "+accountID);


		if (cm.get("CHANNEL_ID")!=null && cm.get("CHANNEL_ID").equals("U")) {
			response = getUSSDResponse(cm, responseString);
		} else {
			response = getSMSResponse(cm, responseString);
		}
		if (response == null) {

			responseMessage.setMessageBody(null);
		} else {
			MessageBodyImpl messageBody = new MessageBodyImpl();
			messageBody.setObject(cm);
			responseMessage.setMessageBody(messageBody);
		}

		return responseMessage;
	}

	public HostMessageConfig getHostMessageConfig() {
		return hostMessageConfig;
	}

	public void setMessageConfig(HostMessageConfig hostMessageConfig) {
		this.hostMessageConfig = hostMessageConfig;
	}

	/**
	 * Edited by Nikhita_k for USSD Service Exposure. USSD Resposne Formation
	 */

	public String getUSSDResponse(ICacheManager cm, String responseString) {

		String response = null;
		StringBuffer sbf = new StringBuffer();

		Object queryResult = null;
		String queryString = null;
		XPathExpression xPathExpression = null;
		String errMsg;

		try {
			Document responseXmlDoc = MBankingUtility.getDocument(responseString);
			String smsMsgProperties = (String) MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
			String smsMsg = null;

			// create XPath object
			XPath xPath = XPathFactory.newInstance().newXPath();


			//Session Id
			queryString = "TransactionHistoryResponse/header/SESSION/SESSION_ID";
			xPathExpression = xPath.compile(queryString.concat("/text()"));
			queryResult = xPathExpression.evaluate(responseXmlDoc);
			String sessionId = queryResult.toString();
			
			// Form Id
			queryString = "TransactionHistoryResponse/header/SESSION/FORM_ID";
			xPathExpression = xPath.compile(queryString.concat("/text()"));
			queryResult = xPathExpression.evaluate(responseXmlDoc);
			String formId = queryResult.toString();

			queryString = "TransactionHistoryResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";
			xPathExpression = xPath.compile(queryString.concat("/text()"));
			queryResult = xPathExpression.evaluate(responseXmlDoc);

			if (!("SU".equalsIgnoreCase(queryResult.toString()) || "BC".equalsIgnoreCase(queryResult.toString()))) {
				/**
				 * Customizing Error messages- Start: Retrieve the Error
				 * Description from ErrorMessages.Properties file based on the
				 * Error Code
				 */

				queryString = "TransactionHistoryResponse/header/STATUS/MESSAGE/MESSAGE_CODE";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				String errCode = queryResult.toString();
				String errorMsgProperties = (String) MbaPropertyLoader.propertiesMap.get("USSD_MB_ERROR_PROPERTIES");
				String hostName = (String) MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");

				sbf.append("<ResponseCode>");
				sbf.append(errCode);
				sbf.append("</ResponseCode>");
				sbf.append("<FormId>");
				sbf.append(formId);
				sbf.append("</FormId>");
				sbf.append("<SessionId>");
				sbf.append(sessionId);
				sbf.append("</SessionId>");

				try {
					errMsg = FilePropertyManager.getProperty(hostName + "_" +errCode, errorMsgProperties);

				} catch (Exception e) {

					sbf.append("<ResponseMsg>");
					queryString = "TransactionHistoryResponse/header/STATUS/MESSAGE/MESSAGE_DESC";
					xPathExpression = xPath.compile(queryString.concat("/text()"));
					queryResult = xPathExpression.evaluate(responseXmlDoc);
					errMsg = queryResult.toString();
					errMsg = errMsg + "</ResponseMsg>";
				}
				/**
				 * Customizing Error messages- End:
				 */
				sbf.append(errMsg);
				cm.put("ERROR_MESSAGE", sbf.toString());

				return response;

			}
			response = "Success";

			sbf.append("<ResponseCode>0000</ResponseCode>");

			sbf.append("<SessionId>");
			sbf.append(sessionId);
			sbf.append("</SessionId>");

			sbf.append("<FormId>");
			sbf.append(formId);
			sbf.append("</FormId>");

			xPathExpression = xPath.compile("count(TransactionHistoryResponse/TransactionList/TransactionList_REC)");
			queryResult = xPathExpression.evaluate(responseXmlDoc);
			int loopCountFromBackend = Integer.parseInt(queryResult.toString());

			String loopcount = FilePropertyManager.getProperty("MINI_LOOPCOUNT",smsMsgProperties);
			int count = Integer.parseInt(loopcount) < loopCountFromBackend ? Integer.parseInt(loopcount) : loopCountFromBackend;

			for (int iCount = 1; iCount <= count; iCount++) {

				smsMsg = FilePropertyManager.getProperty("DEPO_LOAN_MINI_TRAN",smsMsgProperties);

				queryString = "TransactionHistoryResponse/TransactionList/TransactionList_REC["+ iCount + "]/TRANSACTION_AMOUNT";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				if(queryResult.toString().indexOf("|") != -1)
					queryResult = queryResult.toString().replace("|", " ");
				smsMsg = smsMsg.replace("%AMT%", queryResult.toString());

				queryString = "TransactionHistoryResponse/TransactionList/TransactionList_REC["+ iCount + "]/TRANSACTION_AMOUNT_TYPE";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);

				if (queryResult.toString().equals("05"))
					smsMsg = smsMsg.replace("%TYPE%", "DR");
				else if (queryResult.toString().equals("04"))
					smsMsg = smsMsg.replace("%TYPE%", "CR");

				queryString = "TransactionHistoryResponse/TransactionList/TransactionList_REC["+ iCount + "]/TRANSACTION_DATE";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				smsMsg = smsMsg.replace("%DATE%", queryResult.toString());

				sbf.append(smsMsg);
				sbf.append("\n");
			}
			cm.put("SMS_MESG", sbf.toString());

			// put mConnect format response xml in a cache
			cm.put("RESPONSE_XML", sbf.toString());
			return response;
		} catch (Exception e) {
			LogManager.logError(null, e);
			throw new MessageTransformerException();
		}
	}

	/**
	 * SMSResponse Formation
	 */

	public String getSMSResponse(ICacheManager cm, String responseString) {

		String response = null;
		StringBuffer sbf = new StringBuffer();
		Object queryResult = null;
		String queryString = null;
		XPathExpression xPathExpression = null;
		String errMsg;
		
		try {
			Document responseXmlDoc = MBankingUtility.getDocument(responseString);
			String smsMsgProperties = (String) MbaPropertyLoader.propertiesMap.get("SMS_MB_MSG_PROPERTIES");
			String smsMsg = FilePropertyManager.getProperty("MINI_LOOPCOUNT",smsMsgProperties, cm);

			int loopCount = Integer.parseInt(smsMsg);

			// create XPath object
			XPath xPath = XPathFactory.newInstance().newXPath();

			queryString = "TransactionHistoryResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";

			xPathExpression = xPath.compile(queryString.concat("/text()"));
			queryResult = xPathExpression.evaluate(responseXmlDoc);
			/**
			 * Masking of characters in A/c. No.- Start
			 */

			accountID = MBankingUtility.maskEntity("ACCOUNTID",accountID);
			/**
			 * Masking of characters in A/c. No.- End
			 */

			if (!("SU".equalsIgnoreCase(queryResult.toString()) || "BC".equalsIgnoreCase(queryResult.toString()))) {
				/**
				 * Customizing Error messages- Start: Retrieve the Error
				 * Description from ErrorMessages.Properties file based on the
				 * Error Code
				 */

				queryString = "TransactionHistoryResponse/header/STATUS/MESSAGE/MESSAGE_CODE";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				String errCode = queryResult.toString();
				String errorMsgProperties = (String) MbaPropertyLoader.propertiesMap.get("SMS_MB_ERROR_PROPERTIES");
				String hostName = (String) MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");

				try {
					errMsg = FilePropertyManager.getProperty(hostName + "_"+ errCode, errorMsgProperties, cm);
					errMsg = errMsg.replace("%ACC_ID%", accountID);

				} catch (Exception e) {

					queryString = "TransactionHistoryResponse/header/STATUS/MESSAGE/MESSAGE_DESC";
					xPathExpression = xPath.compile(queryString.concat("/text()"));
					queryResult = xPathExpression.evaluate(responseXmlDoc);
					errMsg = queryResult.toString();
				}
				/**
				 * Customizing Error messages- End:
				 */
				cm.put("RESPONSE_XML", null); // Fix for bugzilla ticket 1270
				cm.put("ERROR_MESSAGE", errMsg);

				return response;

			}
			response = "Success";

			xPathExpression = xPath.compile("count(TransactionHistoryResponse/TransactionList/TransactionList_REC)");
			queryResult = xPathExpression.evaluate(responseXmlDoc);
			int loopCountFromBackend = Integer.parseInt(queryResult.toString());

			smsMsg = FilePropertyManager.getProperty("DEPO_LOAN_MINI_TRAN",smsMsgProperties);

			smsMsg = smsMsg.replace("%ACCID%", accountID);
			sbf.append(smsMsg + "\n");

			loopCount = loopCount < loopCountFromBackend ? loopCount : loopCountFromBackend;

			for (int iCount = 1; iCount <= loopCount; iCount++) {

				queryString = "TransactionHistoryResponse/TransactionList/TransactionList_REC["+ iCount + "]/TRANSACTION_AMOUNT";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				sbf.append(queryResult.toString());
				sbf.append("-");

				queryString = "TransactionHistoryResponse/TransactionList/TransactionList_REC["+ iCount + "]/TRANSACTION_AMOUNT_TYPE";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				if (queryResult.toString().equals("05"))
					sbf.append("DR");
				else if (queryResult.toString().equals("04"))
					sbf.append("CR");
				sbf.append("-");

				queryString = "TransactionHistoryResponse/TransactionList/TransactionList_REC["+ iCount + "]/TRANSACTION_DATE";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				sbf.append(queryResult.toString());

				sbf.append("\n");
			}
			cm.put("SMS_MESG", sbf.toString());

			// put mConnect format response xml in a cache
			cm.put("RESPONSE_XML", sbf.toString());
			return response;
		} catch (Exception e) {
			LogManager.logError(cm, e);
			throw new MessageTransformerException();
		}
	}


	@SuppressWarnings("unchecked")
	public HostMessage toHostMessage(Message message)
	{

		MessageImpl  requestMessage =  (MessageImpl)message;
		ICacheManager cm = (ICacheManager)requestMessage.getMessageBody().getObject();

		accountID = cm.get("USER_ACCOUNT")==null?(String)cm.get("PRIMARY_ACCOUNT"):(String)cm.get("USER_ACCOUNT");
		//String accountType = ((HashMap<String,String>)cm.get("ACCOUNTS_MAP")).get(accountID);
		
		OpContext ctx = null;
		ctx = (OpContext)cm.getSessionData(MBAConstants.OPERATING_CONTEXT);
		HostMessageImpl requestHostMessage = new HostMessageImpl();
        requestHostMessage.setMessageName(requestMessage.getMessageName());
		StringBuffer sbf = new StringBuffer();
		String channelId= ctx.getContextData().get("CHANNEL_ID").toString();

		/*String accountIdDet[] = null;
		String accountID = null;*/
		String lastNTxn = FilePropertyManager.getProperty("LATEST_N_TXN",MBAConstants.LASTTXN_PROPERTIES_FILE);

		  String vrmid = FilePropertyManager.getProperty("MB_VRM_ID",MBArchConstant.ME_PROPERTIES,ctx.getContextData().get("BANK_ID").toString()).trim();
		   	String encrypted_vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET",MBArchConstant.ME_PROPERTIES,ctx.getContextData().get("BANK_ID").toString());
		   	String vrmid_secret = CryptManager.decrypt(encrypted_vrmid_secret);	
		   	
		try {
			sbf.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
			sbf.append("<TransactionHistoryRequest xmlns=\"http://www.infosys.com/request/TransactionHistory\"\n");
			sbf.append("xmlns:hd=\"http://www.infosys.com/request/header\"\n");
			sbf.append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
			sbf.append("xsi:schemaLocation=\"http://www.infosys.com/request/TransactionHistory TransactionHistoryRequest.xsd\">\n");
			sbf.append("<hd:header>\n");

			 sbf.append("<hd:BANK_ID>").append(ctx.getContextData().get("BANK_ID").toString()).append("</hd:BANK_ID>\n");
		      sbf.append("<hd:LANGUAGE_ID>").append(ctx.getContextData().get("LANGUAGE_ID").toString()).append("</hd:LANGUAGE_ID>\n");
		      sbf.append("<hd:CHANNEL_ID>").append(ctx.getContextData().get("CHANNEL_ID").toString()).append("</hd:CHANNEL_ID>\n");
		      sbf.append("<hd:LOGIN_FLAG>3</hd:LOGIN_FLAG>\n");
		      sbf.append("<hd:__SRVCID__>CDTXNH</hd:__SRVCID__>\n");
		      sbf.append("<hd:OPFMT>XML</hd:OPFMT>\n");
		      sbf.append("<hd:IPFMT>XML</hd:IPFMT>\n");
		      sbf.append("<hd:USER_ID>").append(ctx.getContextData().get("SMS_DEVICEID").toString()).append("</hd:USER_ID>\n");		
		      sbf.append("<hd:USER_PRINCIPAL>").append(ctx.getContextData().get("BANK_ID").toString() + "." + vrmid).append("</hd:USER_PRINCIPAL>\n");
		      sbf.append("<hd:CORP_PRINCIPAL>").append(ctx.getContextData().get("BANK_ID").toString()).append("</hd:CORP_PRINCIPAL>\n");
		      sbf.append("<hd:STATEMODE>").append("N").append("</hd:STATEMODE>\n");
		      sbf.append("<hd:ACCESS_CODE>").append(vrmid_secret).append("</hd:ACCESS_CODE>\n");
		        sbf.append("<hd:FORM_ID></hd:FORM_ID>\n");

			sbf.append("</hd:header>\n");

			sbf.append("<TransactionHistory>\n");
			sbf.append("<ACCOUNT_TYPE></ACCOUNT_TYPE>\n");
			sbf.append("<ACCOUNT_ID>").append(accountID).append("</ACCOUNT_ID>\n");
			sbf.append("<MAIN_ACCOUNT_TYPE>DEP</MAIN_ACCOUNT_TYPE>\n");
			sbf.append("<AMOUNT_TYPE>ALL</AMOUNT_TYPE>\n");
			sbf.append("<LAST_N_TXN>"+lastNTxn+"</LAST_N_TXN>\n");
			sbf.append("<TRANS_VAL>0</TRANS_VAL>\n");
			sbf.append("</TransactionHistory>\n");
			sbf.append("</TransactionHistoryRequest>\n");

			}
		catch (Exception e) {
			LogManager.logError(cm, e);
        	throw new MessageTransformerException();
        	}
		requestHostMessage.setMessage(sbf.toString());
        requestHostMessage.setCacheManager(cm);
		return requestHostMessage;
	}
}

