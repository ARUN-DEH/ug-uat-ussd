package com.inm.hif.host.fb1102.transformer;

import com.infosys.mba.framework.cachemanager.ICacheManager;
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
import com.infosys.radien6.subframework.integration.model.MessageBody;
import com.infosys.radien6.subframework.integration.model.impl.HostMessageImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageBodyImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageImpl;
import com.inm.hif.host.fb1102.transformer.InMUSSDPinChangeChannelGTransformer;
import java.util.HashMap;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;
import org.w3c.dom.Document;

public class InMUSSDPinChangeChannelGTransformer implements MessageTransformer {
  private HostMessageConfig hostMessageConfig;
  
  public Message fromHostMessage(HostMessage paramHostMessage) {
    HostMessageImpl hostMessageImpl = (HostMessageImpl)paramHostMessage;
    MessageImpl messageImpl = new MessageImpl();
    String str1 = (String)hostMessageImpl.getMessage();
    String str2 = null;
    String str3 = null;
    XPathExpression xPathExpression = null;
    ICacheManager iCacheManager = hostMessageImpl.getCacheManager();
    String str4 = null;
    StringBuffer stringBuffer = new StringBuffer();
    HashMap hashMap = (HashMap)iCacheManager.get("PRPM_DATA");
    try {
      Document document = MBankingUtility.getDocument(str1);
      XPath xPath = XPathFactory.newInstance().newXPath();
      str2 = "USSDChangePinResponse/header/SESSION/SESSION_ID";
      xPathExpression = xPath.compile(str2.concat("/text()"));
      str3 = xPathExpression.evaluate(document);
      String str5 = str3.toString();
      str2 = "USSDChangePinResponse/header/SESSION/FORM_ID";
      xPathExpression = xPath.compile(str2.concat("/text()"));
      str3 = xPathExpression.evaluate(document);
      String str6 = str3.toString();
      str2 = "USSDChangePinResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";
      xPathExpression = xPath.compile(str2.concat("/text()"));
      str3 = xPathExpression.evaluate(document);
      if (!"SU".equalsIgnoreCase(str3.toString()) && !"BC".equalsIgnoreCase(str3.toString())) {
        if ("".equals(str3.toString())) {
          str4 = "Sorry for the inconvenience.Please login after some time";
        } else {
          str2 = "USSDChangePinResponse/header/STATUS/MESSAGE/MESSAGE_CODE";
          xPathExpression = xPath.compile(str2.concat("/text()"));
          str3 = xPathExpression.evaluate(document);
          String str9 = str3.toString();
          if (str9.equalsIgnoreCase("106170"))
            str9 = "USSD_DISABLED"; 
          stringBuffer.append("<ResponseCode>");
          stringBuffer.append(str9);
          stringBuffer.append("</ResponseCode>");
          stringBuffer.append("<FormId>");
          stringBuffer.append(str6);
          stringBuffer.append("</FormId>");
          stringBuffer.append("<SessionId>");
          stringBuffer.append(str5);
          stringBuffer.append("</SessionId>");
          String str10 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_ERROR_PROPERTIES");
          String str11 = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");
          try {
            str4 = FilePropertyManager.getProperty(str11 + "_" + str9, str10, iCacheManager);
          } catch (Exception exception) {
            stringBuffer.append("<ResponseMsg>");
            str2 = "USSDChangePinResponse/header/STATUS/MESSAGE/MESSAGE_DESC";
            xPathExpression = xPath.compile(str2.concat("/text()"));
            str3 = xPathExpression.evaluate(document);
            str4 = str3.toString();
          } 
        } 
        stringBuffer.append(str4);
        iCacheManager.put("ERROR_MESSAGE", str4);
        messageImpl.setMessageBody(null);
        return (Message)messageImpl;
      } 
      str2 = "USSDChangePinResponse/header/STATUS/MESSAGE/MESSAGE_CODE";
      xPathExpression = xPath.compile(str2.concat("/text()"));
      str3 = xPathExpression.evaluate(document);
      String str7 = str3.toString();
      stringBuffer.append("<ResponseCode>");
      stringBuffer.append(str7);
      stringBuffer.append("</ResponseCode>");
      stringBuffer.append("<SessionId>");
      stringBuffer.append(str5);
      stringBuffer.append("</SessionId>");
      stringBuffer.append("<FormId>");
      stringBuffer.append(str6);
      stringBuffer.append("</FormId>");
      String str8 = null;
      str2 = "USSDChangePinResponse/header/STATUS/MESSAGE/MESSAGE_DESC";
      xPathExpression = xPath.compile(str2.concat("/text()"));
      str3 = xPathExpression.evaluate(document);
      str8 = str3.toString();
      stringBuffer.append("<ResponseMsg>");
      stringBuffer.append(str8);
      stringBuffer.append("</ResponseMsg>");
      iCacheManager.put("SUCCESS_MESSAGE", stringBuffer.toString());
      iCacheManager.put("RESPONSE_XML", stringBuffer.toString());
    } catch (Exception exception) {
      exception.printStackTrace();
      LogManager.logError(null, exception);
      throw new MessageTransformerException();
    } 
    MessageBodyImpl messageBodyImpl = new MessageBodyImpl();
    messageBodyImpl.setObject(iCacheManager);
    messageImpl.setMessageBody((MessageBody)messageBodyImpl);
    return (Message)messageImpl;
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
    StringBuffer stringBuffer = new StringBuffer();
    HostMessageImpl hostMessageImpl = new HostMessageImpl();
    hostMessageImpl.setMessageName(messageImpl.getMessageName());
    OpContext opContext = null;
    opContext = (OpContext)iCacheManager.getSessionData("__MBA_CONTEXT__");
    try {
      stringBuffer.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
      stringBuffer.append("<USSDChangePinRequest xmlns=\"http://www.infosys.com/request/USSDChangePin\"\n");
      stringBuffer.append("xmlns:hd=\"http://www.infosys.com/request/header\"\n");
      stringBuffer.append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
      stringBuffer.append("xsi:schemaLocation=\"http://www.infosys.com/request/USSDChangePin USSDChangePinRequest.xsd\">\n");
      stringBuffer.append("<hd:header>\n");
      stringBuffer.append("<hd:BANK_ID>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:BANK_ID>\n");
      stringBuffer.append("<hd:LANGUAGE_ID>").append(opContext.getContextData().get("LANGUAGE_ID").toString()).append("</hd:LANGUAGE_ID>\n");
      stringBuffer.append("<hd:CHANNEL_ID>").append(opContext.getContextData().get("CHANNEL_ID").toString()).append("</hd:CHANNEL_ID>\n");
      stringBuffer.append("<hd:LOGIN_FLAG>").append(opContext.getContextData().get("USER_TYPE").toString()).append("</hd:LOGIN_FLAG>\n");
      stringBuffer.append("<hd:__SRVCID__>USSDCP</hd:__SRVCID__>\n");
      stringBuffer.append("<hd:OPFMT>XML</hd:OPFMT>\n");
      stringBuffer.append("<hd:IPFMT>XML</hd:IPFMT>\n");
      stringBuffer.append("<hd:LOGIN_TYPE>").append(opContext.getContextData().get("SSOLOGIN")).append("</hd:LOGIN_TYPE>\n");
      stringBuffer.append("<hd:USER_PRINCIPAL>").append(opContext.getContextData().get("USER_PRINCIPAL").toString()).append("</hd:USER_PRINCIPAL>\n");
      stringBuffer.append("<hd:CORP_PRINCIPAL>").append(opContext.getContextData().get("CORP_PRINCIPAL").toString()).append("</hd:CORP_PRINCIPAL>\n");
      stringBuffer.append("<hd:ACCESS_CODE>").append(opContext.getContextData().get("ACCESS_CODE")).append("</hd:ACCESS_CODE>\n");
      stringBuffer.append("<hd:STATEMODE>Y</hd:STATEMODE>\n");
      stringBuffer.append("<hd:FORM_ID>").append(iCacheManager.getSessionData("EBANKING_FORM_ID").toString()).append("</hd:FORM_ID>\n");
      stringBuffer.append("</hd:header>\n");
      stringBuffer.append("<USSDChangePin>");
      stringBuffer.append("<USSD_PIN>").append(iCacheManager.get("EXISTING_PIN").toString()).append("</USSD_PIN>\n");
      stringBuffer.append("<NEW_USSD_PIN>").append(iCacheManager.get("NEW_PIN").toString()).append("</NEW_USSD_PIN>\n");
      stringBuffer.append("<RETYPE_NEW_USSD_PIN>").append(iCacheManager.get("CONFIRMED_PIN").toString()).append("</RETYPE_NEW_USSD_PIN>\n");
      stringBuffer.append("<USSDAuthorizationDetails>");
      stringBuffer.append("<BANK_ID>").append(opContext.getContextData().get("BANK_ID").toString()).append("</BANK_ID>\n");
      stringBuffer.append("<CHANNEL_ID>").append(opContext.getContextData().get("CHANNEL_ID").toString()).append("</CHANNEL_ID>\n");
      stringBuffer.append("<LANGUAGE_ID>").append(opContext.getContextData().get("LANGUAGE_ID").toString()).append("</LANGUAGE_ID>\n");
      stringBuffer.append("</USSDAuthorizationDetails>");
      stringBuffer.append("</USSDChangePin></USSDChangePinRequest>\n");
    } catch (Exception exception) {
      exception.printStackTrace();
      LogManager.logError(null, exception);
      throw new MessageTransformerException();
    } 
    hostMessageImpl.setMessage(stringBuffer.toString());
    hostMessageImpl.setCacheManager(iCacheManager);
    return (HostMessage)hostMessageImpl;
  }
}
