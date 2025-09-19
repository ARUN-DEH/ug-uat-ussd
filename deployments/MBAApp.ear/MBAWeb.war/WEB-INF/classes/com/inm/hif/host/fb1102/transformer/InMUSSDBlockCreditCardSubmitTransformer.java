package com.inm.hif.host.fb1102.transformer;

import com.infosys.mba.framework.cachemanager.ICacheManager;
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
import com.infosys.radien6.subframework.integration.model.MessageBody;
import com.infosys.radien6.subframework.integration.model.impl.HostMessageImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageBodyImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageImpl;
import com.inm.mbank.util.InMUtility;

import java.net.URLDecoder;

import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;
import org.apache.log4j.Logger;
import org.json.JSONObject;
import org.w3c.dom.Document;

public class InMUSSDBlockCreditCardSubmitTransformer implements MessageTransformer {
  private HostMessageConfig hostMessageConfig;
  
  String queryString = null;
  
  Object queryResult = null;
  
  XPathExpression xPathExpression = null;
  
  private static Logger SMSlogger = Logger.getLogger(SMSCommandManager.class.getName());
  
  OpContext ctx;
  
  public Message fromHostMessage(HostMessage paramHostMessage) {
	  HostMessageImpl hostMessageImpl = (HostMessageImpl) paramHostMessage;
		MessageImpl messageImpl = new MessageImpl();
		String responseFromHost = (String) hostMessageImpl.getMessage();
		StringBuffer stringBuffer = new StringBuffer();
		ICacheManager iCacheManager = hostMessageImpl.getCacheManager();
		try {
			JSONObject response = new JSONObject(responseFromHost);
			// Error handling REST
			if(response.getString("response_status")==null || !"200".equalsIgnoreCase(response.getString("response_status"))) {
				if (response.get("response_msg") instanceof String) {
					stringBuffer.append("<ResponseMsg>" +response.getString("response_msg") + "</ResponseMsg>");					
				} else if (response.get("response_msg") instanceof JSONObject) {
					stringBuffer.append("<ResponseMsg>" +(response.getJSONObject("response_msg").getJSONObject("status")).getJSONArray("message").getJSONObject(0).getString("messageDesc") + "</ResponseMsg>");
				}
				
				iCacheManager.put("ERROR_MESSAGE", stringBuffer.toString());
		        iCacheManager.put("SMS_MESG", stringBuffer.toString());
		        messageImpl.setMessageBody(null);
		        return (Message)messageImpl;
			} else {
				// success case
				stringBuffer.append("<ResponseCode>0000</ResponseCode>");
				stringBuffer.append("<SessionId>" + iCacheManager.getSessionData("EBANKING_SESSION_ID").toString());
				stringBuffer.append("</SessionId>");
				stringBuffer.append("<FormId>" + iCacheManager.getSessionData("USSD_FORM_ID").toString());
				stringBuffer.append("</FormId>");
				
				//stringBuffer.append("<ResponseMsg>" +response.getString("response_msg") + "</ResponseMsg>");					
				
			
				// TODO: Response is for get billers. 
				// Handle based on the repsonse type. Can be string, array, object. 
				// in case of billers it is JSONArray
				JSONObject responseMsg = response.getJSONObject("response_msg");
				String status = "";
				if(response.has("channelContext")) {
					status = response.getJSONObject("channelContext").getJSONObject("status").getJSONArray("message").getJSONObject(0).getString("messageDesc");
				} else if (response.get("response_msg") instanceof String) {
					status = response.getString("response_msg");		
				} else {
					status = response.getJSONObject("response_msg").getJSONObject("commonSection").getJSONObject("transactionStatus").getString("codeDescription");
				}
				
				String respFormat = FilePropertyManager.getProperty("USSD_RPLC", (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES"));
				respFormat=respFormat.replace("%SUCCESS_MSG%", status);
				stringBuffer.append(respFormat.toString());
				
				iCacheManager.put("SMS_MESG", stringBuffer.toString());
				iCacheManager.put("RESPONSE_XML", stringBuffer.toString());
			}
		} catch (Exception e) {
			e.printStackTrace();
			stringBuffer.append("<ResponseMsg>" + e.getMessage() + "</ResponseMsg>");
			iCacheManager.put("ERROR_MESSAGE", stringBuffer.toString());
	        iCacheManager.put("SMS_MESG", stringBuffer.toString());
	        throw new MessageTransformerException(e.getMessage());
		}
		
		MessageBodyImpl messageBodyImpl = new MessageBodyImpl();
		messageBodyImpl.setObject(iCacheManager);
		messageImpl.setMessageBody((MessageBody) messageBodyImpl);
		return (Message) messageImpl;
	}

	public HostMessageConfig getHostMessageConfig() {
		return this.hostMessageConfig;
	}

	public void setMessageConfig(HostMessageConfig paramHostMessageConfig) {
		this.hostMessageConfig = paramHostMessageConfig;
	}
  
  public HostMessage toHostMessage(Message paramMessage) {
	  MessageImpl messageImpl = (MessageImpl) paramMessage;
		ICacheManager iCacheManager = (ICacheManager) messageImpl.getMessageBody().getObject();
		StringBuilder stringBuilder = new StringBuilder();
		HostMessageImpl hostMessageImpl = new HostMessageImpl();
		hostMessageImpl.setMessageName(messageImpl.getMessageName());
		OpContext opContext = null;
		opContext = (OpContext) iCacheManager.getSessionData("__MBA_CONTEXT__");

		hostMessageImpl.setMessage(stringBuilder.toString());
		String actualUserId = (String)iCacheManager.get("actualUserId");
		
		String endPoint = "/deh/rest/v1/banks/" + (opContext.getContextData().get("BANK_ID")) +"/users/" +  actualUserId + "/service-request";
		iCacheManager.put("END_POINT_URL", endPoint);
		iCacheManager.put("REQUEST_METHOD", "POST");
		iCacheManager.put("CONTENT_TYPE", "application/json");
		iCacheManager.put("ChannelContext", "{\"authorizationDetails\":{\"primaryAccessCode\":\""+iCacheManager.getSessionData("actualUssdPin").toString()+
				"\",\"secondaryAccessCode\":\"\",\"userId\":\""+opContext.getContextData().get("SMS_DEVICEID").toString()+
				"\",\"acceptTermsAndConditions\":\"\",\"isConfirmationMode\":\"Y\"}}");
		
		String smsMsgProperties = null;
		smsMsgProperties = (String) MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
		String requestBody = FilePropertyManager.getProperty("BLOCK_CARD_REQ",smsMsgProperties);
		
		String accountID = (String)iCacheManager.get("FROM_ACCOUNT");
		String [] accId = accountID.split("-");
		String contractNo = accId[1];
		String cardNo = accId[0];
		
		
		requestBody = requestBody.replace("%CARDNUMBER_FOR_BLOCK%", accountID);
		String temp = (String)iCacheManager.get("CARD_TYPE");
		requestBody = requestBody.replace("%CARD_TYPE%", temp.split("%23%23%23")[1]);
		String temp1 = (String)iCacheManager.get("REASON");
		requestBody = requestBody.replace("%REASON%", temp1.split("%23%23%23")[0]);
		iCacheManager.put("REQUEST_BODY", requestBody);
		
		stringBuilder.append(endPoint);

		hostMessageImpl.setCacheManager(iCacheManager);
		return (HostMessage) hostMessageImpl;
  }
}
