package com.inm.hif.host.fb1102.transformer;

import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.common.MBArchConstant;
import com.infosys.mba.framework.common.logging.LogManager;
import com.infosys.mba.framework.common.util.DateUtil;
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
import com.inm.hif.host.fb1102.transformer.InMUSSDMiniStatementTransformer;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;
import org.apache.log4j.Logger;
import org.w3c.dom.Document;

public class InMUSSDMiniStatementTransformer implements MessageTransformer {
  private HostMessageConfig hostMessageConfig;
  
  private static Logger SMSlogger = Logger.getLogger(SMSCommandManager.class.getName());
  
  private String accountID = null;
  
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
  
  public HostMessageConfig getHostMessageConfig() {
    return this.hostMessageConfig;
  }
  
  public void setMessageConfig(HostMessageConfig paramHostMessageConfig) {
    this.hostMessageConfig = paramHostMessageConfig;
  }
  
  public String getUSSDResponse(ICacheManager paramICacheManager, String paramString) {
    String str1 = null;
    StringBuffer stringBuffer = new StringBuffer();
    String str2 = null;
    String str3 = null;
    XPathExpression xPathExpression = null;
    OpContext opContext = null;
    opContext = (OpContext)paramICacheManager.getSessionData("__MBA_CONTEXT__");
    try {
      Document document = MBankingUtility.getDocument(paramString);
      String str4 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
      String str5 = null;
      XPath xPath = XPathFactory.newInstance().newXPath();
      String str6 = opContext.getContextData().get("BANK_ID").toString();
      str3 = "OpMiniStatementResponse/header/SESSION/SESSION_ID";
      xPathExpression = xPath.compile(str3.concat("/text()"));
      str2 = xPathExpression.evaluate(document);
      String str7="";
      if(null!=str2)
    	  str7 = str2.toString();
      str3 = "OpMiniStatementResponse/header/SESSION/FORM_ID";
      xPathExpression = xPath.compile(str3.concat("/text()"));
      str2 = xPathExpression.evaluate(document);
      String str8 = "";
      if(str2!=null)
    	  str8 = str2.toString();
      str3 = "OpMiniStatementResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";
      xPathExpression = xPath.compile(str3.concat("/text()"));
      str2 = xPathExpression.evaluate(document);
      if (!"SU".equalsIgnoreCase(str2.toString()) && !"BC".equalsIgnoreCase(str2.toString())) {
        String str10;
        str3 = "OpMiniStatementResponse/header/STATUS/MESSAGE/MESSAGE_CODE";
        xPathExpression = xPath.compile(str3.concat("/text()"));
        str2 = xPathExpression.evaluate(document);
        String str11 = str2.toString();
        String str12 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_ERROR_PROPERTIES");
        String str13 = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");
        stringBuffer.append("<ResponseCode>");
        stringBuffer.append(str11);
        stringBuffer.append("</ResponseCode>");
        stringBuffer.append("<FormId>");
        stringBuffer.append(str8);
        stringBuffer.append("</FormId>");
        stringBuffer.append("<SessionId>");
        stringBuffer.append(str7);
        stringBuffer.append("</SessionId>");
        try {
          str10 = FilePropertyManager.getProperty(str13 + "_" + str11, str12, paramICacheManager);
        } catch (Exception exception) {
          stringBuffer.append("<ResponseMsg>");
          str3 = "OpMiniStatementResponse/header/STATUS/MESSAGE/MESSAGE_DESC";
          xPathExpression = xPath.compile(str3.concat("/text()"));
          str2 = xPathExpression.evaluate(document);
          str10 = str2.toString();
          str10 = str10 + "</ResponseMsg>";
        } 
        stringBuffer.append(str10);
        paramICacheManager.put("ERROR_MESSAGE", stringBuffer.toString());
        return str1;
      } 
      str1 = "Success";
      stringBuffer.append("<ResponseCode>0000</ResponseCode>");
      stringBuffer.append("<SessionId>");
      stringBuffer.append(str7);
      stringBuffer.append("</SessionId>");
      stringBuffer.append("<FormId>");
      stringBuffer.append(str8);
      stringBuffer.append("</FormId>");
      xPathExpression = xPath.compile("count(OpMiniStatementResponse/TransactionsList/TransactionsList_REC)");
      str2 = xPathExpression.evaluate(document);
      int i = Integer.parseInt(str2.toString());
      String str9 = FilePropertyManager.getProperty("MINI_LOOPCOUNT", str4);
      System.out.println(":::: MINI STATEMENT::::: " + str9);
      int j = (Integer.parseInt(str9) < i) ? Integer.parseInt(str9) : i;
      for (byte b = 1; b <= j; b++) {
        str5 = FilePropertyManager.getProperty("MINI_TRAN", str4);
        str3 = "OpMiniStatementResponse/TransactionsList/TransactionsList_REC[" + b + "]/AMOUNT";
        xPathExpression = xPath.compile(str3.concat("/text()"));
        str2 = xPathExpression.evaluate(document);
        str2 = str2.replace("|", " ");
        str5 = str5.replace("%AMT%", str2.toString());
        System.out.println(":::: MINI STATEMENT::::: str5 " + str5);
        str3 = "OpMiniStatementResponse/TransactionsList/TransactionsList_REC[" + b + "]/AMOUNT_TYPE";
        xPathExpression = xPath.compile(str3.concat("/text()"));
        str2 = xPathExpression.evaluate(document);
        if (str2.toString().equals("05")) {
          str5 = str5.replace("%TYPE%", "DR");
        } else if (str2.toString().equals("04")) {
          str5 = str5.replace("%TYPE%", "CR");
        } 
        System.out.println(":::: MINI STATEMENT::::: str5 1 " + str5);
        str3 = "OpMiniStatementResponse/TransactionsList/TransactionsList_REC[" + b + "]/TRANSACTION_DATE";
        xPathExpression = xPath.compile(str3.concat("/text()"));
        str2 = xPathExpression.evaluate(document);
        String str10 = str2.toString();
//        String str11 = FilePropertyManager.getProperty("DATE_FORMAT", str4);
//        String str12 = DateUtil.dateFormat(str10, str11, str6);
        String str12 = str10.split(" ")[0];
        str5 = str5.replace("%DATE%", str12);
        System.out.println(":::: MINI STATEMENT::::: str5 " + str5);
        stringBuffer.append(str5);
        System.out.println(":::: MINI STATEMENT::::: final list " + stringBuffer.toString());
      } 
      paramICacheManager.put("SMS_MESG", stringBuffer.toString());
      paramICacheManager.put("RESPONSE_XML", stringBuffer.toString());
      return str1;
    } catch (Exception exception) {
    	exception.printStackTrace();
      LogManager.logError(null, exception);
      throw new MessageTransformerException();
    } 
  }
  
  public String getSMSResponse(ICacheManager paramICacheManager, String paramString) {
    String str1 = null;
    StringBuffer stringBuffer = new StringBuffer();
    String str2 = null;
    String str3 = null;
    XPathExpression xPathExpression = null;
    try {
      Document document = MBankingUtility.getDocument(paramString);
      String str4 = (String)MbaPropertyLoader.propertiesMap.get("SMS_MB_MSG_PROPERTIES");
      String str5 = FilePropertyManager.getProperty("MINI_LOOPCOUNT", str4, paramICacheManager);
      int i = Integer.parseInt(str5);
      XPath xPath = XPathFactory.newInstance().newXPath();
      str3 = "OpMiniStatementResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";
      xPathExpression = xPath.compile(str3.concat("/text()"));
      str2 = xPathExpression.evaluate(document);
      if (!"SU".equalsIgnoreCase(str2.toString()) && !"BC".equalsIgnoreCase(str2.toString())) {
        String str6;
        str3 = "OpMiniStatementResponse/header/STATUS/MESSAGE/MESSAGE_CODE";
        xPathExpression = xPath.compile(str3.concat("/text()"));
        str2 = xPathExpression.evaluate(document);
        String str7 = str2.toString();
        String str8 = (String)MbaPropertyLoader.propertiesMap.get("SMS_MB_ERROR_PROPERTIES");
        String str9 = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");
        try {
          str6 = FilePropertyManager.getProperty(str9 + "_" + str7, str8, paramICacheManager);
          str6 = str6.replace("%ACC_ID%", MBankingUtility.maskEntity("ACCOUNTID", this.accountID));
        } catch (Exception exception) {
          str3 = "OpMiniStatementResponse/header/STATUS/MESSAGE/MESSAGE_DESC";
          xPathExpression = xPath.compile(str3.concat("/text()"));
          str2 = xPathExpression.evaluate(document);
          str6 = str2.toString();
        } 
        paramICacheManager.put("ERROR_MESSAGE", str6);
        return str1;
      } 
      str1 = "Success";
      xPathExpression = xPath.compile("count(OpMiniStatementResponse/TransactionsList/TransactionsList_REC)");
      str2 = xPathExpression.evaluate(document);
      int j = Integer.parseInt(str2.toString());
      str5 = FilePropertyManager.getProperty("MINI_TRAN", str4, paramICacheManager);
      str5 = str5.replace("%ACCID%", MBankingUtility.maskEntity("ACCOUNTID", this.accountID));
      stringBuffer.append(str5 + "\n");
      i = (i < j) ? i : j;
      for (byte b = 1; b <= i; b++) {
        str3 = "OpMiniStatementResponse/TransactionsList/TransactionsList_REC[" + b + "]/AMOUNT";
        xPathExpression = xPath.compile(str3.concat("/text()"));
        str2 = xPathExpression.evaluate(document);
        stringBuffer.append(str2.toString());
        stringBuffer.append("-");
        str3 = "OpMiniStatementResponse/TransactionsList/TransactionsList_REC[" + b + "]/AMOUNT_TYPE";
        xPathExpression = xPath.compile(str3.concat("/text()"));
        str2 = xPathExpression.evaluate(document);
        if (str2.toString().equals("05")) {
          stringBuffer.append("DR");
        } else if (str2.toString().equals("04")) {
          stringBuffer.append("CR");
        } 
        stringBuffer.append("-");
        str3 = "OpMiniStatementResponse/TransactionsList/TransactionsList_REC[" + b + "]/TRANSACTION_DATE";
        xPathExpression = xPath.compile(str3.concat("/text()"));
        str2 = xPathExpression.evaluate(document);
        stringBuffer.append(str2.toString());
        stringBuffer.append("\n");
      } 
      paramICacheManager.put("SMS_MESG", stringBuffer.toString());
      paramICacheManager.put("RESPONSE_XML", stringBuffer.toString());
      return str1;
    } catch (Exception exception) {
      LogManager.logError(paramICacheManager, exception);
      throw new MessageTransformerException();
    } 
  }
  
  public HostMessage toHostMessage(Message paramMessage) {
    MessageImpl messageImpl = (MessageImpl)paramMessage;
    ICacheManager iCacheManager = (ICacheManager)messageImpl.getMessageBody().getObject();
    this.accountID = (iCacheManager.get("USER_ACCOUNT") == null) ? (String)iCacheManager.get("PRIMARY_ACCOUNT") : (String)iCacheManager.get("USER_ACCOUNT");
    OpContext opContext = null;
    opContext = (OpContext)iCacheManager.getSessionData("__MBA_CONTEXT__");
    HostMessageImpl hostMessageImpl = new HostMessageImpl();
    hostMessageImpl.setMessageName(messageImpl.getMessageName());
    StringBuffer stringBuffer = new StringBuffer();
    String str = opContext.getContextData().get("CHANNEL_ID").toString();
    String vrmid = FilePropertyManager.getProperty("MB_VRM_ID",MBArchConstant.ME_PROPERTIES,opContext.getContextData().get("BANK_ID").toString()).trim();
   	String encrypted_vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET",MBArchConstant.ME_PROPERTIES,opContext.getContextData().get("BANK_ID").toString());
   	String vrmid_secret = CryptManager.decrypt(encrypted_vrmid_secret);	
    try {
      stringBuffer.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
      stringBuffer.append("<OpMiniStatementRequest xmlns=\"http://www.infosys.com/request/OpMiniStatement\"\n");
      stringBuffer.append("xmlns:hd=\"http://www.infosys.com/request/header\"\n");
      stringBuffer.append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
      stringBuffer.append("xsi:schemaLocation=\"http://www.infosys.com/request/OpMiniStatement OpMiniStatementRequest.xsd\">\n");
      stringBuffer.append("<hd:header>\n");
      stringBuffer.append("<hd:BANK_ID>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:BANK_ID>\n");
      stringBuffer.append("<hd:LANGUAGE_ID>").append(opContext.getContextData().get("LANGUAGE_ID").toString()).append("</hd:LANGUAGE_ID>\n");
      stringBuffer.append("<hd:CHANNEL_ID>").append(opContext.getContextData().get("CHANNEL_ID").toString()).append("</hd:CHANNEL_ID>\n");
      stringBuffer.append("<hd:LOGIN_FLAG>3</hd:LOGIN_FLAG>\n");
      stringBuffer.append("<hd:__SRVCID__>OPMNST</hd:__SRVCID__>\n");
      stringBuffer.append("<hd:OPFMT>XML</hd:OPFMT>\n");
      stringBuffer.append("<hd:IPFMT>XML</hd:IPFMT>\n");
      stringBuffer.append("<hd:USER_ID>").append(opContext.getContextData().get("SMS_DEVICEID").toString()).append("</hd:USER_ID>\n");		
      stringBuffer.append("<hd:USER_PRINCIPAL>").append(opContext.getContextData().get("BANK_ID").toString() + "." + vrmid).append("</hd:USER_PRINCIPAL>\n");
      stringBuffer.append("<hd:CORP_PRINCIPAL>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:CORP_PRINCIPAL>\n");
      stringBuffer.append("<hd:STATEMODE>").append("N").append("</hd:STATEMODE>\n");
      stringBuffer.append("<hd:ACCESS_CODE>").append(vrmid_secret).append("</hd:ACCESS_CODE>\n");
        stringBuffer.append("<hd:FORM_ID></hd:FORM_ID>\n");
      stringBuffer.append("</hd:header>\n");
      stringBuffer.append("<OpMiniStatement>");
      stringBuffer.append("<ACCOUNT_ID>" + this.accountID + "</ACCOUNT_ID>\n");
      stringBuffer.append("</OpMiniStatement>");
      stringBuffer.append("</OpMiniStatementRequest>\n");
    } catch (Exception exception) {
      LogManager.logError(iCacheManager, exception);
      throw new MessageTransformerException();
    } 
    hostMessageImpl.setMessage(stringBuffer.toString());
    hostMessageImpl.setCacheManager(iCacheManager);
    return (HostMessage)hostMessageImpl;
  }
}
