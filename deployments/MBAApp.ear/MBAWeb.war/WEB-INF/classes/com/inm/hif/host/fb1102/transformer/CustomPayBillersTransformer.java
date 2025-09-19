package com.inm.hif.host.fb1102.transformer;

import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.commonweb.context.OpContext;
import com.infosys.mba.framework.controller.MbaPropertyLoader;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.radien6.subframework.integration.config.HostMessageConfig;
import com.infosys.radien6.subframework.integration.core.MessageTransformer;
import com.infosys.radien6.subframework.integration.core.error.MessageTransformerException;
import com.infosys.radien6.subframework.integration.model.HostMessage;
import com.infosys.radien6.subframework.integration.model.Message;
import com.infosys.radien6.subframework.integration.model.MessageBody;
import com.infosys.radien6.subframework.integration.model.impl.HostMessageImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageBodyImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageImpl;

import java.net.URLDecoder;
import java.text.SimpleDateFormat;
import java.util.Date;

import org.json.JSONArray;
import org.json.JSONObject;

public class CustomPayBillersTransformer implements MessageTransformer {
	private HostMessageConfig hostMessageConfig;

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
				
				JSONObject responseMsg = response.getJSONObject("response_msg");
				String status = "";
				if(response.has("channelContext")) {
					status = response.getJSONObject("channelContext").getJSONObject("status").getJSONArray("message").getJSONObject(0).getString("messageDesc");
				} else {
					status = responseMsg.getJSONObject("commonSection").getJSONObject("transactionStatus").getString("codeDescription");
				}
				
				String respFormat = FilePropertyManager.getProperty("BILL_PMT_SUBMIT_UG", (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES"));
				respFormat=respFormat.replace("%BILL_PMT_SUBMIT_UG%", status);
				stringBuffer.append(respFormat.toString());
			
				iCacheManager.put("SMS_MESG", stringBuffer.toString());
				iCacheManager.put("MOBILE_MONEY_SUBMIT_UG", stringBuffer.toString());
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
		
		SimpleDateFormat df = new SimpleDateFormat("yyyy-MM-dd");
		String txnDate = df.format(new Date());
		String formattedDate = txnDate.concat("T00:00:00");

		String actualUserId = (String)iCacheManager.get("actualUserId");
		// TODO: End points should come from proeprty file or PRPM .
		String endPoint = "/deh/rest/v2/banks/" + (opContext.getContextData().get("BANK_ID")) + "/users/"+ actualUserId +"/multientrytransactionsrequests";
		iCacheManager.put("END_POINT_URL", endPoint);
		iCacheManager.put("REQUEST_METHOD", "POST");
		iCacheManager.put("CONTENT_TYPE", "application/json");
		// following to be added for submit
		iCacheManager.put("ChannelContext", "{\"authorizationDetails\":{\"primaryAccessCode\":\""+iCacheManager.getSessionData("actualUssdPin").toString()+
				"\",\"secondaryAccessCode\":\"\",\"userId\":\""+opContext.getContextData().get("SMS_DEVICEID").toString()+
				"\",\"acceptTermsAndConditions\":\"\",\"isConfirmationMode\":\"Y\"}}");
		
		
		// fetch request string from properties file USSDMessage.properties
		String smsMsgProperties = null;
		smsMsgProperties = (String) MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
		String requestBody = FilePropertyManager.getProperty("BILL_PAYMENT_REQ_UG",smsMsgProperties);
		
		String categoryId =(String)iCacheManager.get("UCAT_ID");
		categoryId = URLDecoder.decode(categoryId);
		//categoryId = categoryId.substring(categoryId.indexOf("###")+3);
		String [] categoryID = categoryId.split("###");
		String billerName = categoryID[0];
		String billerId = categoryID[1];
		String consumerKey = categoryID[2];
		consumerKey = consumerKey.replace("|", " ");
		
		String amount = "";
		String billerNickName = "";
		String subKey = (String)iCacheManager.get("SUBKEY_ID");
		if(subKey.contains("%23%23%23")) {
			amount =((String)iCacheManager.get("SUBKEY_ID")).split("%23%23%23")[2];
		 billerNickName =((String)iCacheManager.get("SUBKEY_ID")).split("%23%23%23")[1];
		}else {
			amount = (String)iCacheManager.get("SUBKEY_ID");
			billerNickName = "testadhoc1";
		}
		if((String)iCacheManager.get("AREA") != null) {
			String temp = (String)iCacheManager.get("AREA");
			requestBody=requestBody.replace("%AREA%", temp.split("%23%23%23")[1]);	
			requestBody=requestBody.replace("%REIGION%", "Area");
		}else {
			requestBody=requestBody.replace("%AREA%", "");
			requestBody=requestBody.replace("%REIGION%", "");
		} 
		
		// replace placeholders with actual data
		requestBody=requestBody.replace("%FROM_ACCOUNT%", (String)iCacheManager.get("FROM_ACCOUNT"));
		requestBody=requestBody.replace("%TXN_DATE%", formattedDate);
		requestBody=requestBody.replace("%AMOUNT%", amount);
		requestBody=requestBody.replace("%BILLER_NICK_NAME%", billerNickName);
		requestBody=requestBody.replace("%BILLER_NAME%", billerName);
		requestBody=requestBody.replace("%BILLER_ID%", billerId);
		requestBody=requestBody.replace("%CONSUMER_CODE_VALUE%", (String)iCacheManager.get("CONSUMER_CODE"));
		requestBody=requestBody.replace("%CONSUMER_CODE_KEY%", consumerKey);
		
		iCacheManager.put("REQUEST_BODY", requestBody);
		
		stringBuilder.append(endPoint);

		hostMessageImpl.setCacheManager(iCacheManager);
		return (HostMessage) hostMessageImpl;
	}
}
