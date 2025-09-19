package com.inm.hif.host.fb1102.transformer;

import com.infosys.hif.host.fb1102.transformer.DocumentBuilderFactory_Factory;
import com.infosys.mba.framework.cachemanager.ICacheManager;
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
import com.infosys.radien6.subframework.integration.model.MessageBody;
import com.infosys.radien6.subframework.integration.model.impl.HostMessageImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageBodyImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageImpl;
import com.infosys.tool.CryptManager;
import com.inm.hif.host.fb1102.transformer.InMUSSDBalanceEnquiryTransformer;
import java.io.IOException;
import java.io.StringReader;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;
import org.apache.log4j.Logger;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

public class InMUSSDBalanceEnquiryTransformer implements MessageTransformer {
  private HostMessageConfig hostMessageConfig;
  
  String queryString = null;
  
  Object queryResult = null;
  
  private String accountID = null;
  
  XPathExpression xPathExpression = null;
  
  private static Logger SMSlogger = Logger.getLogger(SMSCommandManager.class.getName());
  
  OpContext ctx = null;
  
  public Message fromHostMessage(HostMessage paramHostMessage) {
    HostMessageImpl hostMessageImpl = (HostMessageImpl)paramHostMessage;
    MessageImpl messageImpl = new MessageImpl();
    String str1 = (String)hostMessageImpl.getMessage();
    ICacheManager iCacheManager = hostMessageImpl.getCacheManager();
    this.ctx = (OpContext)iCacheManager.getSessionData("__MBA_CONTEXT__");
    SMSlogger.debug("SMSBalanceEnquiryTransformer:fromHostMessage - AccNo. is " + this.accountID);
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
    StringBuffer stringBuffer = new StringBuffer();
    String str2 = "";
    try {
      str2 = this.ctx.getContextData().get("INM_LANG_ID").toString();
      String str3 = this.ctx.getContextData().get("BANK_ID").toString();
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
      String str4 = null;
      String str5 = null;
      String str6 = null;
      NodeList nodeList = document.getElementsByTagName("hd:SESSION_ID");
      Element element = (Element)nodeList.item(0);
      String str7 = "";
      if(null!=element) {
    	  str7 = element.getTextContent();
    	  
      }
      
      nodeList = document.getElementsByTagName("hd:FORM_ID");
      element = (Element)nodeList.item(0);
      String str8 = "";
      if(null!=element)
    	  str8 = element.getTextContent();
      nodeList = document.getElementsByTagName("hd:MESSAGE_TYPE");
      element = (Element)nodeList.item(0);
      
      String str9 = "";
      if (!"SU".equalsIgnoreCase(element.getTextContent()) && !"BC".equalsIgnoreCase(element.getTextContent())) {
        nodeList = document.getElementsByTagName("hd:MESSAGE_CODE");
        element = (Element)nodeList.item(0);
        String str12 = element.getTextContent();
        stringBuffer.append("<ResponseCode>");
        stringBuffer.append(str12);
        stringBuffer.append("</ResponseCode>");
        stringBuffer.append("<FormId>");
        stringBuffer.append(str8);
        stringBuffer.append("</FormId>");
        stringBuffer.append("<SessionId>");
        stringBuffer.append(str7);
        stringBuffer.append("</SessionId>");
        SMSlogger.debug("ErrCode in baybal :" + str12);
        paramICacheManager.put("ERROR_CODE", str12);
        str5 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_ERROR_PROPERTIES");
        String str13 = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");
        try {
          if (str2 != null && str2.equalsIgnoreCase("002")) {
            str6 = FilePropertyManager.getProperty(str13 + "_" + str12 + "_" + str2, str5, paramICacheManager);
          } else {
            str6 = FilePropertyManager.getProperty(str13 + "_" + str12, str5, paramICacheManager);
          } 
          stringBuffer.append("<ResponseMsg>");
          stringBuffer.append(str6);
          stringBuffer.append("</ResponseMsg>");
        } catch (Exception exception) {
          if (str2 != null && str2.equalsIgnoreCase("002")) {
            str6 = FilePropertyManager.getProperty("GENERIC_ERROR_002", str5, paramICacheManager);
            stringBuffer.append("<ResponseMsg>");
            stringBuffer.append(str6);
            stringBuffer.append("</ResponseMsg>");
            stringBuffer.append(str6);
          } else {
            stringBuffer.append("<ResponseMsg>");
            nodeList = document.getElementsByTagName("hd:MESSAGE_DESC");
            element = (Element)nodeList.item(0);
            str6 = element.getTextContent();
            str6 = str6 + "</ResponseMsg>";
            stringBuffer.append(str6);
          } 
        } 
        paramICacheManager.put("ERROR_MESSAGE", stringBuffer.toString());
        return str1;
      } 
      str1 = "Success";
      str4 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
      if (str2 != null && str2.equalsIgnoreCase("002")) {
        if (str3.equalsIgnoreCase("TZ")) {
          str9 = FilePropertyManager.getProperty("BAYBAL_OPR_" + str3 + "_" + str2, str4);
        } else {
          str9 = FilePropertyManager.getProperty("BAYBAL_OPR_" + str2, str4);
        } 
      } else {
        str9 = FilePropertyManager.getProperty("BAYBAL_OPR", str4);
      } 
      stringBuffer.append("<ResponseCode>0000</ResponseCode>");
      stringBuffer.append("<SessionId>");
      stringBuffer.append(str7);
      stringBuffer.append("</SessionId>");
      stringBuffer.append("<FormId>");
      stringBuffer.append(str8);
      stringBuffer.append("</FormId>");
      str9 = str9.replace("%ACCID%", MBankingUtility.maskEntity("ACCOUNTID", this.accountID));
      String str10 = "";
      nodeList = document.getElementsByTagName("AVAILABLE_BAL");
      element = (Element)nodeList.item(0);
      if (element != null)
        str10 = MBankingUtility.getBalanceDisplay(element.getTextContent()); 
      str9 = str9.replace("%ACC_BAL%", str10);
      String str11 = "";
      nodeList = document.getElementsByTagName("LEDGER_BAL");
      element = (Element)nodeList.item(0);
      if (element != null)
        str11 = MBankingUtility.getBalanceDisplay(element.getTextContent()); 
      str9 = str9.replace("%LEDGER_BAL%", str11);
      stringBuffer.append(str9);
      paramICacheManager.put("SMS_MESG", stringBuffer.toString());
      paramICacheManager.put("RESPONSE_XML", stringBuffer.toString());
      return str1;
    } catch (Exception exception) {
      LogManager.logError(null, exception);
      throw new MessageTransformerException();
    } 
  }
  
  public String getSMSResponse(ICacheManager paramICacheManager, String paramString) {
    String str = null;
    StringBuffer stringBuffer = new StringBuffer();
    try {
      Document document = MBankingUtility.getDocument(paramString);
      XPath xPath = XPathFactory.newInstance().newXPath();
      String str1 = null;
      String str2 = null;
      this.queryString = "OpAccountDetailsResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";
      this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str3 = (String)MbaPropertyLoader.propertiesMap.get("SMS_MB_ERROR_PROPERTIES");
      String str4 = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");
      if (!"SU".equalsIgnoreCase(this.queryResult.toString()) && !"BC".equalsIgnoreCase(this.queryResult.toString())) {
        this.queryString = "OpAccountDetailsResponse/header/STATUS/MESSAGE/MESSAGE_CODE";
        this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
        this.queryResult = this.xPathExpression.evaluate(document);
        String str8 = this.queryResult.toString();
        SMSlogger.debug("ErrCode in baybal :" + str8);
        paramICacheManager.put("ERROR_CODE", str8);
        try {
          str2 = FilePropertyManager.getProperty(str4 + "_" + str8, str3, paramICacheManager);
          if (str2.contains("%AccNo%"))
            str2 = str2.replaceAll("%AccNo%", this.accountID); 
        } catch (Exception exception) {
          this.queryString = "OpAccountDetailsResponse/header/STATUS/MESSAGE/MESSAGE_DESC";
          this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
          this.queryResult = this.xPathExpression.evaluate(document);
          str2 = this.queryResult.toString();
        } 
        paramICacheManager.put("ERROR_MESSAGE", str2);
        return str;
      } 
      str = "Success";
      str1 = (String)MbaPropertyLoader.propertiesMap.get("SMS_MB_MSG_PROPERTIES");
      String str5 = FilePropertyManager.getProperty("BAY_BAL_OPR", str1, paramICacheManager);
      String str6 = "";
      String str7 = "";
      byte b = 0;
      this.xPathExpression = xPath.compile("OpAccountDetailsResponse/GeneralDetails/ACCOUNT_ID".concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      if (this.queryResult.toString().equalsIgnoreCase(this.accountID)) {
        b++;
        this.xPathExpression = xPath.compile("OpAccountDetailsResponse/BalanceDetails/AVAILABLE_BAL".concat("/text()"));
        this.queryResult = this.xPathExpression.evaluate(document);
        str6 = this.queryResult.toString();
        String str8 = MBankingUtility.getBalanceDisplay(str6);
        str5 = str5.replace("%ACC_BAL%", str8);
        this.xPathExpression = xPath.compile("OpAccountDetailsResponse/BalanceDetails/LEDGER_BAL".concat("/text()"));
        this.queryResult = this.xPathExpression.evaluate(document);
        String str9 = this.queryResult.toString();
        String str10 = MBankingUtility.getBalanceDisplay(str9);
        str5 = str5.replace("%LEDGER_BAL%", str10);
      } 
      if (b == 0) {
        paramICacheManager.put("ERROR_MESSAGE", FilePropertyManager.getProperty(str4 + "_100021", str3, paramICacheManager));
      } else {
        int i = str6.indexOf("|");
        str5 = str5.replace("%ACCID%", MBankingUtility.maskEntity("ACCOUNTID", this.accountID));
        stringBuffer.append(str5);
        if (str6.substring(0, i) == "" || str6.substring(i + 1, str6.length()) == "") {
          String str8 = FilePropertyManager.getProperty("BAY_BAL_DEF", str1, paramICacheManager);
          paramICacheManager.put("SMS_MESG", str8);
        } else {
          paramICacheManager.put("SMS_MESG", stringBuffer.toString());
        } 
      } 
      return str;
    } catch (Exception exception) {
      LogManager.logError(paramICacheManager, exception);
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
    this.accountID = (iCacheManager.get("USER_ACCOUNT") == null) ? (String)iCacheManager.get("PRIMARY_ACCOUNT") : (String)iCacheManager.get("USER_ACCOUNT");
    HostMessageImpl hostMessageImpl = new HostMessageImpl();
    hostMessageImpl.setMessageName(messageImpl.getMessageName());
    StringBuilder stringBuilder = new StringBuilder();
    OpContext opContext = null;
    opContext = (OpContext)iCacheManager.getSessionData("__MBA_CONTEXT__");
    String vrmid = FilePropertyManager.getProperty("MB_VRM_ID",MBArchConstant.ME_PROPERTIES,opContext.getContextData().get("BANK_ID").toString()).trim();
   	String encrypted_vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET",MBArchConstant.ME_PROPERTIES,opContext.getContextData().get("BANK_ID").toString());
   	String vrmid_secret = CryptManager.decrypt(encrypted_vrmid_secret);	
    String str = opContext.getContextData().get("CHANNEL_ID").toString();
    try {
      stringBuilder.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
      stringBuilder.append("<OpAccountDetailsRequest xmlns=\"http://www.infosys.com/request/OpAccountDetails\"\n");
      stringBuilder.append("xmlns:hd=\"http://www.infosys.com/request/header\"\n");
      stringBuilder.append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
      stringBuilder.append("xsi:schemaLocation=\"http://www.infosys.com/request/OpAccountDetails OpAccountDetailsRequest.xsd\">\n");
      stringBuilder.append("<hd:header>\n");
      stringBuilder.append("<hd:BANK_ID>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:BANK_ID>\n");
      stringBuilder.append("<hd:LANGUAGE_ID>").append(opContext.getContextData().get("LANGUAGE_ID").toString()).append("</hd:LANGUAGE_ID>\n");
      stringBuilder.append("<hd:CHANNEL_ID>").append(str).append("</hd:CHANNEL_ID>\n");
      stringBuilder.append("<hd:LOGIN_FLAG>").append("3").append("</hd:LOGIN_FLAG>\n");
      stringBuilder.append("<hd:__SRVCID__>").append("ROADT").append("</hd:__SRVCID__>\n");
      stringBuilder.append("<hd:OPFMT>").append("XML").append("</hd:OPFMT>\n");
      stringBuilder.append("<hd:IPFMT>").append("XML").append("</hd:IPFMT>\n");
      stringBuilder.append("<hd:USER_ID>").append(opContext.getContextData().get("SMS_DEVICEID").toString()).append("</hd:USER_ID>\n");		
      stringBuilder.append("<hd:USER_PRINCIPAL>").append(opContext.getContextData().get("BANK_ID").toString() + "." + vrmid).append("</hd:USER_PRINCIPAL>\n");
	  stringBuilder.append("<hd:CORP_PRINCIPAL>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:CORP_PRINCIPAL>\n");
      stringBuilder.append("<hd:STATEMODE>").append("N").append("</hd:STATEMODE>\n");
      stringBuilder.append("<hd:ACCESS_CODE>").append(vrmid_secret).append("</hd:ACCESS_CODE>\n");
      stringBuilder.append("<hd:FORM_ID>").append("").append("</hd:FORM_ID>\n");
      stringBuilder.append("</hd:header>\n");
      stringBuilder.append("<OpAccountDetails>");
      stringBuilder.append("<ACCOUNT_ID>" + this.accountID + "</ACCOUNT_ID>\n");
      stringBuilder.append("</OpAccountDetails>");
      stringBuilder.append("</OpAccountDetailsRequest>\n");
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
