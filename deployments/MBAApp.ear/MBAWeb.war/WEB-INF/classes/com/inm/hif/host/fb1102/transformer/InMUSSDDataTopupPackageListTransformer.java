package com.inm.hif.host.fb1102.transformer;

import com.infosys.hif.host.fb1102.transformer.DocumentBuilderFactory_Factory;
import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.common.logging.LogManager;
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
import java.io.IOException;
import java.io.StringReader;
import java.util.HashMap;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.ParserConfigurationException;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

public class InMUSSDDataTopupPackageListTransformer implements MessageTransformer {
  private HostMessageConfig hostMessageConfig;
  
  public Message fromHostMessage(HostMessage paramHostMessage) {
    HostMessageImpl hostMessageImpl = (HostMessageImpl)paramHostMessage;
    MessageImpl messageImpl = new MessageImpl();
    String str1 = (String)hostMessageImpl.getMessage();
    StringBuffer stringBuffer = new StringBuffer();
    ICacheManager iCacheManager = hostMessageImpl.getCacheManager();
    String str2 = null;
    OpContext opContext = (OpContext)iCacheManager.getSessionData("__MBA_CONTEXT__");
    String str3 = "";
    try {
      str3 = opContext.getContextData().get("INM_LANG_ID").toString();
      String str4 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
      String str5 = "";
      try {
        str5 = FilePropertyManager.getProperty("MTOPUP_UTIL_LIST_RW", str4);
      } catch (Exception exception) {
        LogManager.logError(iCacheManager, exception);
      } 
      String str6 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_ERROR_PROPERTIES");
      String str7 = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");
      DocumentBuilder documentBuilder = null;
      try {
        documentBuilder = DocumentBuilderFactory_Factory.getDocumentBuilder();
      } catch (ParserConfigurationException parserConfigurationException) {
        LogManager.logError(null, parserConfigurationException);
      } 
      InputSource inputSource = new InputSource();
      inputSource.setCharacterStream(new StringReader(str1));
      Document document = null;
      try {
        document = documentBuilder.parse(inputSource);
      } catch (SAXException sAXException) {
        LogManager.logError(null, sAXException);
      } catch (IOException iOException) {
        LogManager.logError(null, iOException);
      } 
      String str8 = "";
      NodeList nodeList = document.getElementsByTagName("hd:SESSION_ID");
      Element element = (Element)nodeList.item(0);
      if (element != null)
        str8 = element.getTextContent(); 
      String str9 = "";
      nodeList = document.getElementsByTagName("hd:FORM_ID");
      element = (Element)nodeList.item(0);
      if (element != null)
        str9 = element.getTextContent(); 
      String str10 = "";
      nodeList = document.getElementsByTagName("hd:MESSAGE_TYPE");
      element = (Element)nodeList.item(0);
      if (element != null)
        str10 = element.getTextContent(); 
      if (!"SU".equalsIgnoreCase(str10) && !"BC".equalsIgnoreCase(str10)) {
        String str = "";
        nodeList = document.getElementsByTagName("hd:MESSAGE_CODE");
        element = (Element)nodeList.item(0);
        if (element != null)
          str = element.getTextContent(); 
        stringBuffer.append("<ResponseCode>");
        stringBuffer.append(str);
        stringBuffer.append("</ResponseCode>");
        stringBuffer.append("<FormId>");
        stringBuffer.append(str9);
        stringBuffer.append("</FormId>");
        stringBuffer.append("<SessionId>");
        stringBuffer.append(str8);
        stringBuffer.append("</SessionId>");
        try {
          if (str3 != null && str3.equalsIgnoreCase("002")) {
            str2 = FilePropertyManager.getProperty(str7 + "_" + str + "_" + str3, str6, iCacheManager);
          } else {
            str2 = FilePropertyManager.getProperty(str7 + "_" + str, str6, iCacheManager);
          } 
          stringBuffer.append("<ResponseMsg>");
          stringBuffer.append(str2);
          stringBuffer.append("</ResponseMsg>");
        } catch (Exception exception) {
          stringBuffer.append("<ResponseMsg>");
          nodeList = document.getElementsByTagName("hd:MESSAGE_DESC");
          element = (Element)nodeList.item(0);
          str2 = element.getTextContent();
          str2 = str2 + "  </ResponseMsg>";
          stringBuffer.append(str2);
        } 
        iCacheManager.put("ERROR_MESSAGE", str2);
        iCacheManager.put("SMS_MESG", stringBuffer.toString());
        messageImpl.setMessageBody(null);
        return (Message)messageImpl;
      } 
      stringBuffer.append("<ResponseCode>0000</ResponseCode>");
      stringBuffer.append("<SessionId>");
      stringBuffer.append(str8);
      stringBuffer.append("</SessionId>");
      stringBuffer.append("<FormId>");
      stringBuffer.append(str9);
      stringBuffer.append("</FormId>");
      HashMap<Object, Object> hashMap1 = new HashMap<>();
      HashMap<Object, Object> hashMap2 = new HashMap<>();
      boolean bool = false;
      nodeList = document.getElementsByTagName("MobileTopUpServiceProviderDetails_REC");
      int i = nodeList.getLength();
      str5 = FilePropertyManager.getProperty("MTOPUP_UTIL_LIST_RW", str4);
      String str11 = str5;
      for (byte b = 0; b < i; b++) {
        Node node = nodeList.item(b);
        if (node.getNodeType() == 1) {
          Element element1 = (Element)node;
          NodeList nodeList1 = element1.getElementsByTagName("SER_PROV_NAME");
          Element element2 = (Element)nodeList1.item(0);
          String str12 = element2.getTextContent();
          str12 = str12.replaceAll(" ", "-");
          str5 = str5.replace("%MTOPUP_UTIL_NAME%", str12);
          stringBuffer.append(str5);
          stringBuffer.append("\n");
          nodeList1 = element1.getElementsByTagName("SER_PROV_ID");
          element2 = (Element)nodeList1.item(0);
          String str13 = element2.getTextContent();
          nodeList1 = element1.getElementsByTagName("PY_LIST_ID");
          element2 = (Element)nodeList1.item(0);
          String str14 = element2.getTextContent();
          hashMap1.put(str12, str13);
          hashMap2.put(str12, str14);
        } 
        str5 = str11;
      } 
      iCacheManager.put("ACCOUNTS_MAP", hashMap1);
      iCacheManager.put("ACCOUNTS_MAP_PYLIST", hashMap2);
      iCacheManager.put("SMS_MESG", stringBuffer.toString());
      iCacheManager.put("RESPONSE_XML", stringBuffer.toString());
    } catch (Exception exception) {
      LogManager.logError(iCacheManager, exception);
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
    StringBuilder stringBuilder = new StringBuilder();
    HostMessageImpl hostMessageImpl = new HostMessageImpl();
    hostMessageImpl.setMessageName(messageImpl.getMessageName());
    OpContext opContext = null;
    opContext = (OpContext)iCacheManager.getSessionData("__MBA_CONTEXT__");
    try {
      stringBuilder.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
      stringBuilder.append("<MobileTopUpServiceProviderRequest xmlns=\"http://www.infosys.com/request/MobileTopUpServiceProvider\"\n");
      stringBuilder.append("xmlns:hd=\"http://www.infosys.com/request/header\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
      stringBuilder.append("xsi:schemaLocation=\"http://www.infosys.com/request/MobileTopUpServiceProvider MobileTopUpServiceProviderRequest.xsd\">\n");
      stringBuilder.append("<hd:header>\n");
      stringBuilder.append("<hd:BANK_ID>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:BANK_ID>\n");
      stringBuilder.append("<hd:LANGUAGE_ID>").append(opContext.getContextData().get("LANGUAGE_ID").toString()).append("</hd:LANGUAGE_ID>\n");
      stringBuilder.append("<hd:CHANNEL_ID>").append(opContext.getContextData().get("CHANNEL_ID").toString()).append("</hd:CHANNEL_ID>\n");
      stringBuilder.append("<hd:LOGIN_FLAG>").append("1").append("</hd:LOGIN_FLAG>\n");
      stringBuilder.append("<hd:__SRVCID__>").append("MRSPL").append("</hd:__SRVCID__>\n");
      stringBuilder.append("<hd:OPFMT>").append("XML").append("</hd:OPFMT>\n");
      stringBuilder.append("<hd:IPFMT>").append("XML").append("</hd:IPFMT>\n");
      stringBuilder.append("<hd:ISMULTIREC>Y</hd:ISMULTIREC>\n");
      stringBuilder.append("<hd:USER_PRINCIPAL>").append(opContext.getContextData().get("SMS_DEVICEID").toString()).append("</hd:USER_PRINCIPAL>\n");
      stringBuilder.append("<hd:CORP_PRINCIPAL>").append(opContext.getContextData().get("SMS_DEVICEID").toString()).append("</hd:CORP_PRINCIPAL>\n");
      stringBuilder.append("<hd:STATEMODE>").append(iCacheManager.getSessionData("USSD_STATE_MODE").toString()).append("</hd:STATEMODE>\n");
      stringBuilder.append("<hd:FORM_ID>").append(iCacheManager.getSessionData("USSD_FORM_ID").toString()).append("</hd:FORM_ID>\n");
      stringBuilder.append("<hd:ACCESS_CODE>").append(iCacheManager.getSessionData("USSD_PIN").toString()).append("</hd:ACCESS_CODE>\n");
      stringBuilder.append("</hd:header>\n");
      stringBuilder.append("<MobileTopUpServiceProvider>\n");
      stringBuilder.append("<RECRGE_TYPE>MOBILE</RECRGE_TYPE>\n");
      stringBuilder.append("</MobileTopUpServiceProvider>\n");
      stringBuilder.append("</MobileTopUpServiceProviderRequest>");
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
