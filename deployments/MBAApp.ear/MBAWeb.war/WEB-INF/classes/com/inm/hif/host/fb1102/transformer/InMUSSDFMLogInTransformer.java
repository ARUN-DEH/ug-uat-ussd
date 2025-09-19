package com.inm.hif.host.fb1102.transformer;

import com.infosys.hif.host.fb1102.transformer.DocumentBuilderFactory_Factory;
import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.common.MBArchConstant;
import com.infosys.mba.framework.common.logging.LogManager;
import com.infosys.mba.framework.commonweb.context.OpContext;
import com.infosys.mba.framework.controller.MbaPropertyLoader;
import com.infosys.mba.framework.types.IMBAType;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.mbanking.types.primitives.BankId;
import com.infosys.radien6.subframework.integration.config.HostMessageConfig;
import com.infosys.radien6.subframework.integration.core.MessageTransformer;
import com.infosys.radien6.subframework.integration.core.error.MessageTransformerException;
import com.infosys.radien6.subframework.integration.model.HostMessage;
import com.infosys.radien6.subframework.integration.model.Message;
import com.infosys.radien6.subframework.integration.model.MessageBody;
import com.infosys.radien6.subframework.integration.model.impl.HostMessageImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageBodyImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageImpl;
import com.infosys.tool.CryptManager;
import com.inm.hif.host.fb1102.transformer.InMUSSDLogInTransformer;
import java.io.IOException;
import java.io.StringReader;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.ParserConfigurationException;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

public class InMUSSDFMLogInTransformer implements MessageTransformer {
  private HostMessageConfig hostMessageConfig;
  
  public Message fromHostMessage(HostMessage paramHostMessage) {
    HostMessageImpl hostMessageImpl = (HostMessageImpl)paramHostMessage;
    MessageImpl messageImpl = new MessageImpl();
    String str1 = (String)hostMessageImpl.getMessage();
    ICacheManager iCacheManager = hostMessageImpl.getCacheManager();
    String str2 = null;
    if (iCacheManager.get("CHANNEL_ID") != null && iCacheManager.get("CHANNEL_ID").equals("U")) {
      str2 = getUSSDResponse(iCacheManager, str1);
    } else {
      str2 = getSMSResponse(iCacheManager, str1);
    } 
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
    String str1 = null;
    String str2 = null;
    StringBuilder stringBuilder = new StringBuilder();
    OpContext opContext = null;
    opContext = (OpContext)paramICacheManager.getSessionData("__MBA_CONTEXT__");
    String str3 = opContext.getContextData().get("BANK_ID").toString();
    String str4 = opContext.getContextData().get("INM_LANG_ID").toString();
    try {
      DocumentBuilder documentBuilder = null;
      try {
        documentBuilder = DocumentBuilderFactory_Factory.getDocumentBuilder();
      } catch (ParserConfigurationException parserConfigurationException) {
        LogManager.logError(null, parserConfigurationException);
      } 
      InputSource inputSource = new InputSource();
      inputSource.setCharacterStream(new StringReader(paramString));
      Document document = null;
      try {
        document = documentBuilder.parse(inputSource);
      } catch (SAXException sAXException) {
        LogManager.logError(null, sAXException);
      } catch (IOException iOException) {
        LogManager.logError(null, iOException);
      } 
      String str5 = "";
      NodeList nodeList = document.getElementsByTagName("hd:SESSION_ID");
      Element element = (Element)nodeList.item(0);
      if (element != null) {
        str5 = element.getTextContent();
        paramICacheManager.setSessionData("INM_USSD_SESSION_ID", str5);
      } 
      String str6 = "";
      nodeList = document.getElementsByTagName("hd:FORM_ID");
      element = (Element)nodeList.item(0);
      if (element != null)
        str6 = element.getTextContent(); 
      nodeList = document.getElementsByTagName("hd:MESSAGE_TYPE");
      element = (Element)nodeList.item(0);
      if ((!"SU".equalsIgnoreCase(element.getTextContent()) && !"BC".equalsIgnoreCase(element.getTextContent())) || "BE".equalsIgnoreCase(element.getTextContent())) {
        if ("".equals(element.getTextContent())) {
          str2 = "Sorry for the inconvenience.Please login after some time";
        } else {
          String str10 = "";
          nodeList = document.getElementsByTagName("hd:MESSAGE_CODE");
          element = (Element)nodeList.item(0);
          if (element != null)
            str10 = element.getTextContent(); 
          stringBuilder.append("<ResponseCode>" + str10 + "</ResponseCode>");
          stringBuilder.append("<FormId>" + str6 + "</FormId>");
          stringBuilder.append("<SessionId>" + str5 + "</SessionId>");
          String str11 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_ERROR_PROPERTIES");
          String str12 = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");
          try {
            if (str3.equalsIgnoreCase("TZ") && str4.equalsIgnoreCase("002")) {
              str2 = FilePropertyManager.getProperty(str12 + "_" + str10 + "_" + str3 + "_" + str4, str11, paramICacheManager);
            } else {
              str2 = FilePropertyManager.getProperty(str12 + "_" + str10, str11, paramICacheManager);
            } 
            String str = "";
            nodeList = document.getElementsByTagName("hd:MESSAGE_DESC");
            element = (Element)nodeList.item(0);
            if (element != null)
              str = element.getTextContent(); 
            if (str10.equals("24032") && str.length() == 172) {
              int i = 0;
              int j = 3;
              try {
                i = Integer.parseInt("" + str.charAt(14));
                j = Integer.parseInt("" + str.charAt(101));
                str2 = str2.replace("%NO_OF_INVALID_ATTEMPTS%", "" + i);
                str2 = str2.replace("%NO_OF_TOTAL_ATTEMPTS%", "" + j);
              } catch (Exception exception) {
                str2 = str;
              } 
            } 
          } catch (Exception exception) {
            stringBuilder.append("<ResponseMsg>");
            nodeList = document.getElementsByTagName("hd:MESSAGE_DESC");
            element = (Element)nodeList.item(0);
            if (element != null)
              str2 = element.getTextContent(); 
            String[] arrayOfString = str2.split("/");
            str2 = arrayOfString[0] + "</ResponseMsg>";
          } 
        } 
        stringBuilder.append(str2);
        paramICacheManager.put("SMS_MESG", stringBuilder.toString());
        return str1;
      } 
      str1 = "Success";
      String str7 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
      String str8 = FilePropertyManager.getProperty("USSD_LOGIN", str7);
      String actualUserId = "";
      nodeList = document.getElementsByTagName("USER_ID");
      element = (Element)nodeList.item(0);
      actualUserId = element.getTextContent().toString();
      stringBuilder.append("<ActualUserId>");
      stringBuilder.append(actualUserId);
      stringBuilder.append("</ActualUserId>");
      stringBuilder.append("<ActualUssdPin>");
      stringBuilder.append(paramICacheManager.getSessionData("USSD_PIN").toString());
      stringBuilder.append("</ActualUssdPin>");
      
      String str9 = paramICacheManager.get("SMS_REQUESTID").toString();
      
      nodeList = document.getElementsByTagName("FORCE_MODE_VALUE_CHANGE_FLAG");
      element = (Element)nodeList.item(0);
      if (element.getTextContent().toString().equals("Y")) {
        stringBuilder.append("<ResponseCode>0111</ResponseCode>");
        stringBuilder.append("<SessionId>");
        stringBuilder.append(str5);
        stringBuilder.append("</SessionId>");
        stringBuilder.append("<FormId>");
        stringBuilder.append(str6);
        stringBuilder.append("</FormId>");
        paramICacheManager.put("SMS_MESG", stringBuilder.toString());
      } else {
        stringBuilder.append("<ResponseCode>0000</ResponseCode>");
        stringBuilder.append("<SessionId>");
        stringBuilder.append(str5);
        stringBuilder.append("</SessionId>");
        stringBuilder.append("<FormId>");
        stringBuilder.append(str6);
        stringBuilder.append("</FormId>");
        nodeList = document.getElementsByTagName("INDIVIDUAL_ID");
        element = (Element)nodeList.item(0);
        String str10 = element.getTextContent();
        stringBuilder.append("<IndividualId>");
        stringBuilder.append(str10);
        stringBuilder.append("</IndividualId>");
        nodeList = document.getElementsByTagName("LANG_CODE");
        element = (Element)nodeList.item(0);
        String str11 = element.getTextContent();
        stringBuilder.append("<Langid>");
        stringBuilder.append(str11);
        stringBuilder.append("</Langid>");
        nodeList = document.getElementsByTagName("DATE_FORMAT");
        element = (Element)nodeList.item(0);
        str8 = str8.replace("%DATE%", element.getTextContent());
        stringBuilder.append(str8);
        paramICacheManager.put("SMS_MESG", stringBuilder.toString());
      } 
      paramICacheManager.put("RESPONSE_XML", stringBuilder.toString());
      
      stringBuilder = null;
    } catch (Exception exception) {
      LogManager.logError(null, exception);
      throw new MessageTransformerException();
    } 
    return str1;
  }
  
  public String getSMSResponse(ICacheManager paramICacheManager, String paramString) {
    String str1 = null;
    String str2 = null;
    OpContext opContext = null;
    opContext = (OpContext)paramICacheManager.getSessionData("__MBA_CONTEXT__");
    try {
      DocumentBuilder documentBuilder = null;
      try {
        documentBuilder = DocumentBuilderFactory_Factory.getDocumentBuilder();
      } catch (ParserConfigurationException parserConfigurationException) {
        LogManager.logError(null, parserConfigurationException);
      } 
      InputSource inputSource = new InputSource();
      inputSource.setCharacterStream(new StringReader(paramString));
      Document document = null;
      try {
        document = documentBuilder.parse(inputSource);
      } catch (SAXException sAXException) {
        LogManager.logError(null, sAXException);
      } catch (IOException iOException) {
        LogManager.logError(null, iOException);
      } 
      NodeList nodeList = document.getElementsByTagName("hd:MESSAGE_TYPE");
      Element element = (Element)nodeList.item(0);
      if ((!"SU".equalsIgnoreCase(element.getTextContent()) && !"BC".equalsIgnoreCase(element.getTextContent())) || "BE".equalsIgnoreCase(element.getTextContent())) {
        if ("".equals(element.getTextContent())) {
          str2 = "Sorry for the inconvenience.Please try after some time";
        } else {
          String str3 = "";
          nodeList = document.getElementsByTagName("hd:MESSAGE_CODE");
          element = (Element)nodeList.item(0);
          if (element != null)
            str3 = element.getTextContent(); 
          String str4 = (String)MbaPropertyLoader.propertiesMap.get("SMS_MB_ERROR_PROPERTIES");
          String str5 = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");
          try {
            str2 = FilePropertyManager.getProperty(str5 + "_" + str3, str4, paramICacheManager);
          } catch (Exception exception) {
            nodeList = document.getElementsByTagName("hd:MESSAGE_DESC");
            element = (Element)nodeList.item(0);
            if (element != null)
              str2 = element.getTextContent(); 
            String[] arrayOfString = str2.split("/");
            if (arrayOfString != null && arrayOfString.length > 1)
              str2 = arrayOfString[0]; 
          } 
        } 
        paramICacheManager.put("ERROR_MESSAGE", str2);
        return str1;
      } 
      str1 = "Success";
      nodeList = document.getElementsByTagName("DATE_FORMAT");
      element = (Element)nodeList.item(0);
      paramICacheManager.put("USER_DATE_FORMAT", element.getTextContent());
      nodeList = document.getElementsByTagName("PRIM_ACID");
      element = (Element)nodeList.item(0);
      paramICacheManager.put("PRIMARY_ACCOUNT", element.getTextContent());
      nodeList = document.getElementsByTagName("INDIVIDUAL_ID");
      element = (Element)nodeList.item(0);
      String str = element.getTextContent();
      paramICacheManager.setSessionData("INDIVIDUAL_ID", str);
    } catch (Exception exception) {
      LogManager.logError(paramICacheManager, exception);
      throw new MessageTransformerException();
    } 
    return str1;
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
    StringBuilder stringBuilder = new StringBuilder();
    HostMessageImpl hostMessageImpl = new HostMessageImpl();
    hostMessageImpl.setMessageName(messageImpl.getMessageName());
    OpContext opContext = null;
    opContext = (OpContext)iCacheManager.getSessionData("__MBA_CONTEXT__");
    iCacheManager.setSessionData("USSD_LOGIN_PIN",iCacheManager.getSessionData("USSD_PIN").toString());
    String vrmid = FilePropertyManager.getProperty("MB_VRM_ID",MBArchConstant.ME_PROPERTIES,opContext.getContextData().get("BANK_ID").toString()).trim();
	String encrypted_vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET",MBArchConstant.ME_PROPERTIES,opContext.getContextData().get("BANK_ID").toString());
	String vrmid_secret = CryptManager.decrypt(encrypted_vrmid_secret);	
    String str = "";
    if (null != iCacheManager.get("INM_BANK_ID"))
      str = (String)iCacheManager.get("INM_BANK_ID"); 
    opContext.setInContextData("BANK_ID", (IMBAType)new BankId(str));
    try {
      stringBuilder.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
      stringBuilder.append("<LoginRequest xmlns=\"http://www.infosys.com/request/Login\"\n");
      stringBuilder.append("xmlns:hd=\"http://www.infosys.com/request/header\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
      stringBuilder.append("xsi:schemaLocation=\"http://www.infosys.com/request/Login LoginRequest.xsd\">\n");
      stringBuilder.append("<hd:header>\n");
      stringBuilder.append("<hd:BANK_ID>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:BANK_ID>\n");
      stringBuilder.append("<hd:LANGUAGE_ID>").append(opContext.getContextData().get("LANGUAGE_ID").toString()).append("</hd:LANGUAGE_ID>\n");
      stringBuilder.append("<hd:CHANNEL_ID>").append(opContext.getContextData().get("CHANNEL_ID").toString()).append("</hd:CHANNEL_ID>\n");
      stringBuilder.append("<hd:LOGIN_FLAG>").append("3").append("</hd:LOGIN_FLAG>\n");
      stringBuilder.append("<hd:__SRVCID__>").append("LGIN").append("</hd:__SRVCID__>\n");
      stringBuilder.append("<hd:OPFMT>").append("XML").append("</hd:OPFMT>\n");
      stringBuilder.append("<hd:IPFMT>").append("XML").append("</hd:IPFMT>\n");
      stringBuilder.append("<hd:USER_ID>").append(opContext.getContextData().get("SMS_DEVICEID").toString()).append("</hd:USER_ID>\n");		
      stringBuilder.append("<hd:USER_PRINCIPAL>").append(opContext.getContextData().get("BANK_ID").toString() + "." + vrmid).append("</hd:USER_PRINCIPAL>\n");
	  stringBuilder.append("<hd:CORP_PRINCIPAL>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:CORP_PRINCIPAL>\n");
      stringBuilder.append("<hd:STATEMODE>").append(iCacheManager.getSessionData("USSD_STATE_MODE").toString()).append("</hd:STATEMODE>\n");
      stringBuilder.append("<hd:ACCESS_CODE>").append(vrmid_secret).append("</hd:ACCESS_CODE>\n");
      stringBuilder.append("</hd:header>\n");
      stringBuilder.append("</LoginRequest>");
    } catch (Exception exception) {
      LogManager.logError(iCacheManager, exception);
      throw new MessageTransformerException();
    } 
    hostMessageImpl.setMessage(stringBuilder.toString());
    stringBuilder = null;
    hostMessageImpl.setCacheManager(iCacheManager);
    return (HostMessage)hostMessageImpl;
  }
}
