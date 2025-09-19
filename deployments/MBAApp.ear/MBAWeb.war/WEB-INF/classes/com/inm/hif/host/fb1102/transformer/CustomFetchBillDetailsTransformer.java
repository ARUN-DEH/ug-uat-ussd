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
import java.net.URLEncoder;

import org.json.JSONArray;
import org.json.JSONObject;

public class CustomFetchBillDetailsTransformer implements MessageTransformer {
	private HostMessageConfig hostMessageConfig;

	public Message fromHostMessage(HostMessage paramHostMessage) {

		HostMessageImpl hostMessageImpl = (HostMessageImpl) paramHostMessage;
		MessageImpl messageImpl = new MessageImpl();
		String responseFromHost = (String) hostMessageImpl.getMessage();
		StringBuffer stringBuffer = new StringBuffer();
		ICacheManager iCacheManager = hostMessageImpl.getCacheManager();
		
		// Error handling REST
		try {
			JSONObject response = new JSONObject(responseFromHost);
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
				stringBuffer.append("<ResponseCode>0000</ResponseCode>");
				stringBuffer.append("<SessionId>" + iCacheManager.getSessionData("EBANKING_SESSION_ID").toString());
				stringBuffer.append("</SessionId>");
				stringBuffer.append("<FormId>" + iCacheManager.getSessionData("USSD_FORM_ID").toString());
				stringBuffer.append("</FormId>");
			
				// TODO: Response is for get billers. 
				// Handle based on the repsonse type. Can be string, array, object. 
				// in case of billers it is JSONArray
				JSONObject responseObj = response.getJSONObject("response_msg");
				JSONArray priceList = responseObj.getJSONArray("priceList");
				
				if(priceList.length() != 0) {
				for(int index=0; index<priceList.length(); index++) {					
					JSONObject biller = priceList.getJSONObject(index);
					String respFormat = FilePropertyManager.getProperty("USSD_UTILITYCAT_SUB_KEY", (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES"));
					respFormat=respFormat.replace("%subKeyCode%", biller.getString("code"));
					respFormat=respFormat.replace("%subKeyName%", ""+biller.get("name"));
					respFormat=respFormat.replace("%subKeyPrice%", ""+biller.get("price"));
					stringBuffer.append(respFormat.toString());					
				}
				}else {
					
					String respFormat = FilePropertyManager.getProperty("USSD_UTILITYCAT_SUB_NW_KEY", (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES"));
					JSONObject res = response.getJSONObject("response_msg");
					System.out.println("Response_msg" +res);
					respFormat=respFormat.replace("%acctId%", res.getString("account"));
					respFormat=respFormat.replace("%billerName%", res.getString("beneficiaryName"));
					respFormat=respFormat.replace("%billAmount%", res.getString("billAmount"));
					stringBuffer.append(respFormat.toString());
				}
				
				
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
		
		String endPoint = "/deh/rest/v1/banks/" + (opContext.getContextData().get("BANK_ID")) +"/users/" +  actualUserId + "/custom-bills-fetchBillDetails";
		iCacheManager.put("END_POINT_URL", endPoint);
		iCacheManager.put("REQUEST_METHOD", "POST");
		iCacheManager.put("CONTENT_TYPE", "application/json");

		
		String smsMsgProperties = null;
		smsMsgProperties = (String) MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
		String requestBody = FilePropertyManager.getProperty("REST_VALIDATE_BILLER_REQ",smsMsgProperties);
		
		String categoryId =(String)iCacheManager.get("UCAT_ID");
		categoryId = URLDecoder.decode(categoryId);
		String [] categoryID = categoryId.split("###");
		
				
		if((String)iCacheManager.get("AREA") != null) {
			String temp = (String)iCacheManager.get("AREA");
			requestBody=requestBody.replace("%AREA%", temp.split("%23%23%23")[1]);	
		}else {
			requestBody=requestBody.replace("%AREA%", "");
		} 
		
		requestBody = requestBody.replace("%UCATID%", categoryID[1]);
		requestBody = requestBody.replace("%CONSUMER_CODE%", (String)iCacheManager.get("CONSUMER_CODE"));
		iCacheManager.put("REQUEST_BODY", requestBody);
		
		stringBuilder.append(endPoint);

		hostMessageImpl.setCacheManager(iCacheManager);
		return (HostMessage) hostMessageImpl;
	}
}
