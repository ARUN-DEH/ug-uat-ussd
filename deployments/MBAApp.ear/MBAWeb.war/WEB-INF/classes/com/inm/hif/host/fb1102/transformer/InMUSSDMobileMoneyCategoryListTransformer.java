package com.inm.hif.host.fb1102.transformer;

import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.common.logging.LogManager;
import com.infosys.mba.framework.commonweb.context.OpContext;
import com.infosys.mba.framework.controller.MbaPropertyLoader;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.mbanking.types.valueobjects.CommonCodeValue;
import com.infosys.radien6.subframework.integration.config.HostMessageConfig;
import com.infosys.radien6.subframework.integration.core.MessageTransformer;
import com.infosys.radien6.subframework.integration.core.error.MessageTransformerException;
import com.infosys.radien6.subframework.integration.model.HostMessage;
import com.infosys.radien6.subframework.integration.model.Message;
import com.infosys.radien6.subframework.integration.model.MessageBody;
import com.infosys.radien6.subframework.integration.model.impl.HostMessageImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageBodyImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageImpl;
import java.util.HashMap;
import javax.xml.xpath.XPathExpression;

public class InMUSSDMobileMoneyCategoryListTransformer implements MessageTransformer {
  private HostMessageConfig hostMessageConfig;
  
  XPathExpression xPathExpression = null;
  
  public Message fromHostMessage(HostMessage paramHostMessage) {
    HostMessageImpl hostMessageImpl = (HostMessageImpl)paramHostMessage;
    MessageImpl messageImpl = new MessageImpl();
    String str1 = (String)hostMessageImpl.getMessage();
    ICacheManager iCacheManager = hostMessageImpl.getCacheManager();
    String str2 = null;
    str2 = getUSSDResponse(iCacheManager, str1);
    if (str2 == null) {
      messageImpl.setMessageBody(null);
    } else {
      MessageBodyImpl messageBodyImpl = new MessageBodyImpl();
      messageBodyImpl.setObject(iCacheManager);
      messageImpl.setMessageBody((MessageBody)messageBodyImpl);
    } 
    return (Message)messageImpl;
  }
  
  public String getUSSDResponse(ICacheManager paramICacheManager, String paramString) {
    String str = null;
    StringBuffer stringBuffer = new StringBuffer();
    OpContext opContext = null;
    opContext = (OpContext)paramICacheManager.getSessionData("__MBA_CONTEXT__");
    try {
      str = "Success";
      stringBuffer.append("<ResponseCode>0000</ResponseCode>");
      stringBuffer.append("<SessionId>");
      stringBuffer.append((String)paramICacheManager.getSessionData("EBANKING_SESSION_ID"));
      stringBuffer.append("</SessionId>");
      stringBuffer.append("<FormId>");
      stringBuffer.append((String)paramICacheManager.getSessionData("USSD_FORM_ID"));
      stringBuffer.append("</FormId>");
      String str1 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
      String str2 = FilePropertyManager.getProperty("MOBMONEYCATLIST", str1);
      CommonCodeValue[] arrayOfCommonCodeValue = (CommonCodeValue[])paramICacheManager.get("SERVICE_PROVIDER_LIST");
      int i = arrayOfCommonCodeValue.length;
      String str3 = str2;
      HashMap<Object, Object> hashMap = new HashMap<>();
      for (byte b = 0; b < i; b++) {
        String str4 = arrayOfCommonCodeValue[b].getCode();
        String str5 = arrayOfCommonCodeValue[b].getDescription();
        if (str5.equalsIgnoreCase("M - Pesa")) {
          str5 = "M-Pesa";
        } else {
          str5 = str5.replaceAll(" ", "-");
        } 
        hashMap.put(str5, str4);
        str2 = str2.replace("%mobMoneyCat%", str5);
        stringBuffer.append(str2);
        stringBuffer.append("\n");
        str2 = str3;
      } 
      paramICacheManager.put("MOBMONEYCATLIST", hashMap);
      paramICacheManager.put("SMS_MESG", stringBuffer.toString());
      paramICacheManager.put("RESPONSE_XML", stringBuffer.toString());
      return str;
    } catch (Exception exception) {
      LogManager.logError(null, exception);
      throw new MessageTransformerException();
    } 
  }
  
  public HostMessageConfig getHostMessageConfig() {
    return this.hostMessageConfig;
  }
  
  public void setMessageConfig(HostMessageConfig paramHostMessageConfig) {
    this.hostMessageConfig = paramHostMessageConfig;
  }
  
  public HostMessage toHostMessage(Message paramMessage) {
    MessageImpl messageImpl = (MessageImpl)paramMessage;
    ICacheManager iCacheManager = (ICacheManager)messageImpl.getMessageBody().getObject();
    OpContext opContext = null;
    opContext = (OpContext)iCacheManager.getSessionData("__MBA_CONTEXT__");
    HostMessageImpl hostMessageImpl = new HostMessageImpl();
    hostMessageImpl.setMessageName(messageImpl.getMessageName());
    String str = null;
    str = "InMUSSDMobileMoneyCategoryListTransformer";
    hostMessageImpl.setMessage(str);
    hostMessageImpl.setCacheManager(iCacheManager);
    return (HostMessage)hostMessageImpl;
  }
}
