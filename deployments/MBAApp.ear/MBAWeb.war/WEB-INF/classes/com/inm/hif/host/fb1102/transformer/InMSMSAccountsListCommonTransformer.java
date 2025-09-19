package com.inm.hif.host.fb1102.transformer;

import com.infosys.hif.host.fb1102.transformer.DocumentBuilderFactory_Factory;
import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.common.MBAConstants;
import com.infosys.mba.framework.common.MBArchConstant;
import com.infosys.mba.framework.common.exception.FatalException;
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
import com.infosys.tool.CryptManager;
import com.inm.hif.host.fb1102.transformer.InMSMSAccountsListCommonTransformer;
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

public class InMSMSAccountsListCommonTransformer implements MessageTransformer {
  private HostMessageConfig hostMessageConfig;
  
  private String mainAccountType = null;
  
  private String accountNumber = null;
  
  public Message fromHostMessage(HostMessage paramHostMessage) {
    HostMessageImpl hostMessageImpl = (HostMessageImpl)paramHostMessage;
    MessageImpl messageImpl = new MessageImpl();
    String str1 = (String)hostMessageImpl.getMessage();
    StringBuffer stringBuffer = new StringBuffer();
    ICacheManager iCacheManager = hostMessageImpl.getCacheManager();
    String str2 = null;
    OpContext opContext = (OpContext)iCacheManager.getSessionData("__MBA_CONTEXT__");
    String str3 = opContext.getContextData().get("INM_LANG_ID").toString();
    String str4 = opContext.getContextData().get("BANK_ID").toString();
    try {
      String str5 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
      String str6 = FilePropertyManager.getProperty("BAY_ACCT", str5);
      String str7 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_ERROR_PROPERTIES");
      String str8 = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");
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
      String str9 = "";
      NodeList nodeList = document.getElementsByTagName("hd:SESSION_ID");
      Element element = (Element)nodeList.item(0);
      if (element != null)
        str9 = element.getTextContent(); 
      String str10 = "";
      nodeList = document.getElementsByTagName("hd:FORM_ID");
      element = (Element)nodeList.item(0);
      if (element != null)
        str10 = element.getTextContent(); 
      String str11 = "";
      nodeList = document.getElementsByTagName("hd:MESSAGE_TYPE");
      element = (Element)nodeList.item(0);
      if (element != null)
        str11 = element.getTextContent(); 
      if (!"SU".equalsIgnoreCase(str11) && !"BC".equalsIgnoreCase(str11)) {
        String str = "";
        nodeList = document.getElementsByTagName("hd:MESSAGE_CODE");
        element = (Element)nodeList.item(0);
        if (element != null)
          str = element.getTextContent(); 
        stringBuffer.append("<ResponseCode>");
        stringBuffer.append(str);
        stringBuffer.append("</ResponseCode>");
        stringBuffer.append("<FormId>");
        stringBuffer.append(str10);
        stringBuffer.append("</FormId>");
        stringBuffer.append("<SessionId>");
        stringBuffer.append(str9);
        stringBuffer.append("</SessionId>");
        try {
          if (opContext.getContextData().get("CHANNEL_ID").toString().equals("S")) {
            str7 = (String)MbaPropertyLoader.propertiesMap.get("SMS_MB_ERROR_PROPERTIES");
            str2 = FilePropertyManager.getProperty("SMS_" + this.mainAccountType + "_" + str, str7, iCacheManager);
          } else if (str4.equalsIgnoreCase("TZ") && str3.equalsIgnoreCase("002")) {
            str2 = FilePropertyManager.getProperty(str8 + "_" + str4 + "_" + str3 + "_" + str, str7, iCacheManager);
            stringBuffer.append("<ResponseMsg>" + str2 + "  </ResponseMsg>");
          } else {
            str2 = FilePropertyManager.getProperty(str8 + "_" + str, str7, iCacheManager);
          } 
        } catch (Exception exception) {
          stringBuffer.append("<ResponseMsg>");
          nodeList = document.getElementsByTagName("hd:MESSAGE_DESC");
          element = (Element)nodeList.item(0);
          str2 = element.getTextContent();
          str2 = str2 + "  </ResponseMsg>";
        } 
        stringBuffer.append(str2);
        iCacheManager.put("ERROR_MESSAGE", stringBuffer.toString());
        iCacheManager.put("SMS_MESG", stringBuffer.toString());
        messageImpl.setMessageBody(null);
        return (Message)messageImpl;
      } 
      stringBuffer.append("<ResponseCode>0000</ResponseCode>");
      stringBuffer.append("<SessionId>");
      stringBuffer.append(str9);
      stringBuffer.append("</SessionId>");
      stringBuffer.append("<FormId>");
      stringBuffer.append(str10);
      stringBuffer.append("</FormId>");
      HashMap<Object, Object> hashMap = new HashMap<>();
      byte b1 = 0;
      nodeList = document.getElementsByTagName("AccountSummary_REC");
      int i = nodeList.getLength();
      str6 = FilePropertyManager.getProperty("BAY_ACCT", str5);
      String str12 = str6;
      for (byte b2 = 0; b2 < i; b2++) {
        Node node = nodeList.item(b2);
        if (node.getNodeType() == 1) {
          Element element1 = (Element)node;
          NodeList nodeList1 = element1.getElementsByTagName("ACCT_NUMBER");
          Element element2 = (Element)nodeList1.item(0);
          String str = element2.getTextContent();
          str6 = str6.replace("%ACCID%", element2.getTextContent());
          if (str.equalsIgnoreCase(this.accountNumber))
            b1++; 
          stringBuffer.append(str6);
          stringBuffer.append("\n");
          nodeList1 = element1.getElementsByTagName("ACCT_TYPE");
          element2 = (Element)nodeList1.item(0);
          hashMap.put(str, element2.getTextContent());
        } 
        str6 = str12;
      } 
      if (opContext.getContextData().get("CHANNEL_ID").toString().equals("S") && b1 == 0)
        iCacheManager.put("ERROR_MESSAGE", FilePropertyManager.getProperty(str8 + "_100021", str7, iCacheManager)); 
      iCacheManager.put("ACCOUNTS_MAP", hashMap);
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
    String str1 = opContext.getContextData().get("CHANNEL_ID").toString();
    System.out.println("InMSMSAccountListCommonTransformer: CHANNEL_ID: "+ str1);
    String str2 = iCacheManager.get("HIFRequestID").toString();
    System.out.println("InMSMSAccountListCommonTransformer: HIFRequestID: "+ str2);
    
    opContext = (OpContext) iCacheManager.getSessionData(MBAConstants.OPERATING_CONTEXT);
    String bankId=opContext.getContextData().get("BANK_ID").toString();
    String vrmid = FilePropertyManager.getProperty("MB_VRM_ID", MBArchConstant.ME_PROPERTIES,
			bankId.toString());
	String vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET", MBArchConstant.ME_PROPERTIES,
			bankId.toString());
	if (vrmid_secret != null && vrmid != null) {
		vrmid_secret = CryptManager.decrypt(vrmid_secret);
	} else {
		throw new FatalException(null, null,
				"MB_VRM_ID/MB_VRM_ID_SECRET not maintained in data/ME/bankId/bankConfig.properties");
	}
    
    try {
      stringBuilder.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
      stringBuilder.append("<AccountSummaryRequest xmlns=\"http://www.infosys.com/request/AccountSummary\"\n");
      stringBuilder.append("xmlns:hd=\"http://www.infosys.com/request/header\"\n");
      stringBuilder.append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
      stringBuilder.append("xsi:schemaLocation=\"http://www.infosys.com/request/AccountSummary AccountSummaryRequest.xsd\">\n");
      stringBuilder.append("<hd:header>\n");
      stringBuilder.append("<hd:__SRVCID__>").append("ACCTS").append("</hd:__SRVCID__>\n");
      stringBuilder.append("<hd:OPFMT>").append("XML").append("</hd:OPFMT>\n");
      stringBuilder.append("<hd:CHANNEL_ID>").append(str1).append("</hd:CHANNEL_ID>\n");
      stringBuilder.append("<hd:BANK_ID>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:BANK_ID>\n");
      stringBuilder.append("<hd:IPFMT>").append("XML").append("</hd:IPFMT>\n");
      stringBuilder.append("<hd:LOGIN_FLAG>").append("3").append("</hd:LOGIN_FLAG>\n");
      stringBuilder.append("<hd:LANGUAGE_ID>").append(opContext.getContextData().get("LANGUAGE_ID").toString()).append("</hd:LANGUAGE_ID>\n");
      stringBuilder.append("<hd:USER_ID>").append(opContext.getContextData().get("SMS_DEVICEID").toString()).append("</hd:USER_ID>\n");
      stringBuilder.append("<hd:USER_PRINCIPAL>").append(opContext.getContextData().get("BANK_ID").toString() + "." + vrmid).append("</hd:USER_PRINCIPAL>\n");
      stringBuilder.append("<hd:CORP_PRINCIPAL>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:CORP_PRINCIPAL>\n");
      if (str1 != null && str1.equals("U")) {
        stringBuilder.append("<hd:ACCESS_CODE>").append(vrmid_secret).append("</hd:ACCESS_CODE>\n");
        stringBuilder.append("<hd:STATEMODE>").append("N").append("</hd:STATEMODE>\n");
        stringBuilder.append("<hd:FORM_ID>").append(iCacheManager.getSessionData("USSD_FORM_ID").toString()).append("</hd:FORM_ID>\n");
      } else {
        stringBuilder.append("<hd:ACCESS_CODE>").append("").append("</hd:ACCESS_CODE>\n");
        stringBuilder.append("<hd:STATEMODE>").append("N").append("</hd:STATEMODE>\n");
        stringBuilder.append("<hd:FORM_ID>").append("").append("</hd:FORM_ID>\n");
      } 
      stringBuilder.append("</hd:header>\n");
      stringBuilder.append("<AccountSummary>\n");
      if (str2.equalsIgnoreCase("SMS_MINISTATEMENTDEPLOAN") || str2.equalsIgnoreCase("SMS_MINISTATEMENTDEP") || str2.equalsIgnoreCase("BAY_ACCT")) {
        if (str1 != null && str1.equals("U")) {
          if (str2.equalsIgnoreCase("SMS_MINISTATEMENTDEP")) {
            this.mainAccountType = "DEP";
          } else if (str2.equalsIgnoreCase("SMS_MINISTATEMENTDEPLOAN")) {
            this.mainAccountType = "LON";
          } else if (str2.equalsIgnoreCase("BAY_ACCT")) {
            this.mainAccountType = (String)iCacheManager.get("ACCOUNT_TYPE");
          } 
          this.accountNumber = "";
        } else {
          if (str2.equalsIgnoreCase("SMS_MINISTATEMENTDEP")) {
            this.mainAccountType = "DEP";
          } else if (str2.equalsIgnoreCase("SMS_MINISTATEMENTDEPLOAN")) {
            this.mainAccountType = "LON";
          } 
          this.accountNumber = (iCacheManager.get("USER_ACCOUNT") == null) ? (String)iCacheManager.get("PRIMARY_ACCOUNT") : (String)iCacheManager.get("USER_ACCOUNT");
        } 
      } else {
        this.mainAccountType = "ALL";
        this.accountNumber = "";
      } 
      stringBuilder.append("<MAIN_ACCOUNT_TYPE>" + this.mainAccountType + "</MAIN_ACCOUNT_TYPE>\n");
      stringBuilder.append("<ACCOUNT_NUMBER>" + this.accountNumber + "</ACCOUNT_NUMBER>\n");
      stringBuilder.append("<ACCOUNT_NICKNAME>").append("").append("</ACCOUNT_NICKNAME>\n");
      stringBuilder.append("<ACCOUNT_CURRENCY>").append("").append("</ACCOUNT_CURRENCY>\n");
      stringBuilder.append("<ACCOUNT_TYPE>").append("").append("</ACCOUNT_TYPE>\n");
      stringBuilder.append("</AccountSummary>");
      stringBuilder.append("</AccountSummaryRequest>\n");
      System.out.println("InMSMSAccountListCommonTransformer: Request Content: "+ stringBuilder.toString());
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
