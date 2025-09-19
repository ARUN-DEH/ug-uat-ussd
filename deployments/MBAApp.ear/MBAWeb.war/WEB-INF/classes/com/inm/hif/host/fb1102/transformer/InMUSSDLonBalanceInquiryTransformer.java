package com.inm.hif.host.fb1102.transformer;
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
import com.inm.hif.host.fb1102.transformer.InMUSSDLonBalanceInquiryTransformer;
import java.util.HashMap;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;
import org.apache.log4j.Logger;
import org.w3c.dom.Document;

public class InMUSSDLonBalanceInquiryTransformer implements MessageTransformer {
  private HostMessageConfig hostMessageConfig;
  
  String queryString = null;
  
  Object queryResult = null;
  
  private String accountID = null;
  
  XPathExpression xPathExpression = null;
  
  private static Logger SMSlogger = Logger.getLogger(SMSCommandManager.class.getName());
  
  public Message fromHostMessage(HostMessage paramHostMessage) {
    HostMessageImpl hostMessageImpl = (HostMessageImpl)paramHostMessage;
    MessageImpl messageImpl = new MessageImpl();
    String str1 = (String)hostMessageImpl.getMessage();
    ICacheManager iCacheManager = hostMessageImpl.getCacheManager();
    SMSlogger.debug("SMSLonBalanceEnquiryTransformer:fromHostMessage - AccNo. is " + this.accountID);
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
    OpContext opContext = (OpContext)paramICacheManager.getSessionData("__MBA_CONTEXT__");
    String str2 = "";
    try {
      str2 = opContext.getContextData().get("INM_LANG_ID").toString();
      String str3 = opContext.getContextData().get("BANK_ID").toString();
      Document document = MBankingUtility.getDocument(paramString);
      XPath xPath = XPathFactory.newInstance().newXPath();
      this.queryString = "LnAccountDetailsResponse/header/SESSION/SESSION_ID";
      this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str4 = this.queryResult.toString();
      this.queryString = "LnAccountDetailsResponse/header/SESSION/FORM_ID";
      this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str5 = this.queryResult.toString();
      String str6 = null;
      String str7 = null;
      String str8 = null;
      this.queryString = "LnAccountDetailsResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";
      this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      if (!"SU".equalsIgnoreCase(this.queryResult.toString()) && !"BC".equalsIgnoreCase(this.queryResult.toString())) {
        this.queryString = "LnAccountDetailsResponse/header/STATUS/MESSAGE/MESSAGE_CODE";
        this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
        this.queryResult = this.xPathExpression.evaluate(document);
        String str14 = this.queryResult.toString();
        stringBuffer.append("<ResponseCode>");
        stringBuffer.append(str14);
        stringBuffer.append("</ResponseCode>");
        stringBuffer.append("<FormId>");
        stringBuffer.append(str5);
        stringBuffer.append("</FormId>");
        stringBuffer.append("<SessionId>");
        stringBuffer.append(str4);
        stringBuffer.append("</SessionId>");
        SMSlogger.debug("ErrCode in baybal :" + str14);
        paramICacheManager.put("ERROR_CODE", str14);
        str7 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_ERROR_PROPERTIES");
        String str15 = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");
        try {
          if (str2 != null && str2.equalsIgnoreCase("002")) {
            str8 = FilePropertyManager.getProperty(str15 + "_" + str14 + "_" + str2, str7, paramICacheManager);
          } else {
            str8 = FilePropertyManager.getProperty(str15 + "_" + str14, str7, paramICacheManager);
          } 
          stringBuffer.append("<ResponseMsg>");
          stringBuffer.append(str8);
          stringBuffer.append("</ResponseMsg>");
        } catch (Exception exception) {
          stringBuffer.append("<ResponseMsg>");
          this.queryString = "LnAccountDetailsResponse/header/STATUS/MESSAGE/MESSAGE_DESC";
          this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
          this.queryResult = this.xPathExpression.evaluate(document);
          str8 = this.queryResult.toString();
          str8 = str8 + "</ResponseMsg>";
          stringBuffer.append(str8);
        } 
        paramICacheManager.put("ERROR_MESSAGE", stringBuffer.toString());
        return str1;
      } 
      str1 = "Success";
      str6 = (String)MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
      String str9 = "";
      if (str2 != null && str2.equalsIgnoreCase("002")) {
        if (str3.equalsIgnoreCase("TZ")) {
          str9 = FilePropertyManager.getProperty("BAYBAL_LON_" + str3 + "_" + str2, str6);
        } else {
          str9 = FilePropertyManager.getProperty("BAYBAL_LON_" + str2, str6);
        } 
      } else {
        str9 = FilePropertyManager.getProperty("BAYBAL_LON", str6);
      } 
      stringBuffer.append("<ResponseCode>0000</ResponseCode>");
      stringBuffer.append("<SessionId>");
      stringBuffer.append(str4);
      stringBuffer.append("</SessionId>");
      stringBuffer.append("<FormId>");
      stringBuffer.append(str5);
      stringBuffer.append("</FormId>");
      str9 = str9.replace("%ACCID%", MBankingUtility.maskEntity("ACCOUNTID", this.accountID));
      this.queryString = "LnAccountDetailsResponse/BalanceDetails/AVAILABLE_BAL";
      this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str10 = MBankingUtility.getBalanceDisplay(this.queryResult.toString());
      str9 = str9.replace("%ACC_BAL%", str10);
      this.xPathExpression = xPath.compile("LnAccountDetailsResponse/GeneralDetails/INSTALLMENT_AMT".concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str11 = this.queryResult.toString();
      str9 = str9.replace("%EMI_AMT%", MBankingUtility.getBalanceDisplay(str11));
      this.xPathExpression = xPath.compile("LnAccountDetailsResponse/GeneralDetails/NEXT_INSTALLMENT_DATE".concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str12 = this.queryResult.toString();
      str9 = str9.replace("%INSTALLMENT_DATE%", str12);
      this.xPathExpression = xPath.compile("LnAccountDetailsResponse/BalanceDetails/LEDGER_BAL".concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str13 = MBankingUtility.getBalanceDisplay(this.queryResult.toString());
      str9 = str9.replace("%LEDGER_BAL%", str13);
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
    OpContext opContext = null;
    opContext = (OpContext)paramICacheManager.getSessionData("__MBA_CONTEXT__");
    String str = null;
    StringBuffer stringBuffer = new StringBuffer();
    try {
      Document document = MBankingUtility.getDocument(paramString);
      XPath xPath = XPathFactory.newInstance().newXPath();
      String str1 = null;
      String str2 = null;
      this.queryString = "LnAccountDetailsResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";
      this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str3 = (String)MbaPropertyLoader.propertiesMap.get("SMS_MB_ERROR_PROPERTIES");
      String str4 = (String)MbaPropertyLoader.propertiesMap.get("EBANKING_HOST_NAME");
      if (!"SU".equalsIgnoreCase(this.queryResult.toString()) && !"BC".equalsIgnoreCase(this.queryResult.toString())) {
        this.queryString = "LnAccountDetailsResponse/header/STATUS/MESSAGE/MESSAGE_CODE";
        this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
        this.queryResult = this.xPathExpression.evaluate(document);
        String str10 = this.queryResult.toString();
        SMSlogger.debug("ErrCode in baybal :" + str10);
        paramICacheManager.put("ERROR_CODE", str10);
        try {
          str2 = FilePropertyManager.getProperty(str4 + "_" + str10, str3, paramICacheManager);
          if (str2.contains("%AccNo%"))
            str2 = str2.replaceAll("%AccNo%", this.accountID); 
        } catch (Exception exception) {
          this.queryString = "LnAccountDetailsResponse/header/STATUS/MESSAGE/MESSAGE_DESC";
          this.xPathExpression = xPath.compile(this.queryString.concat("/text()"));
          this.queryResult = this.xPathExpression.evaluate(document);
          str2 = this.queryResult.toString();
        } 
        paramICacheManager.put("ERROR_MESSAGE", str2);
        return str;
      } 
      str = "Success";
      str1 = (String)MbaPropertyLoader.propertiesMap.get("SMS_MB_MSG_PROPERTIES");
      String str5 = FilePropertyManager.getProperty("BAY_BAL_LON", str1, paramICacheManager);
      this.xPathExpression = xPath.compile("LnAccountDetailsResponse/GeneralDetails/INSTALLMENT_AMT".concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str6 = this.queryResult.toString();
      str5 = str5.replace("%EMI_AMT%", MBankingUtility.getBalanceDisplay(str6));
      this.xPathExpression = xPath.compile("LnAccountDetailsResponse/GeneralDetails/NEXT_INSTALLMENT_DATE".concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str7 = this.queryResult.toString();
      str5 = str5.replace("%INSTALLMENT_DATE%", str7);
      this.xPathExpression = xPath.compile("LnAccountDetailsResponse/BalanceDetails/AVAILABLE_BAL".concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str8 = this.queryResult.toString();
      str5 = str5.replace("%AVAILABLE_BAL%", MBankingUtility.getBalanceDisplay(str8));
      this.xPathExpression = xPath.compile("LnAccountDetailsResponse/BalanceDetails/LEDGER_BAL".concat("/text()"));
      this.queryResult = this.xPathExpression.evaluate(document);
      String str9 = MBankingUtility.getBalanceDisplay(this.queryResult.toString());
      str5 = str5.replace("%LEDGER_BAL%", str9);
      str5 = str5.replace("%ACCID%", MBankingUtility.maskEntity("ACCOUNTID", this.accountID));
      stringBuffer.append(str5);
      paramICacheManager.put("SMS_MESG", stringBuffer.toString());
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
    StringBuffer stringBuffer = new StringBuffer();
    OpContext opContext = null;
    opContext = (OpContext)iCacheManager.getSessionData("__MBA_CONTEXT__");
    String str = opContext.getContextData().get("CHANNEL_ID").toString();
    String vrmid = FilePropertyManager.getProperty("MB_VRM_ID",MBArchConstant.ME_PROPERTIES,opContext.getContextData().get("BANK_ID").toString()).trim();
   	String encrypted_vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET",MBArchConstant.ME_PROPERTIES,opContext.getContextData().get("BANK_ID").toString());
   	String vrmid_secret = CryptManager.decrypt(encrypted_vrmid_secret);	
    try {
      stringBuffer.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
      stringBuffer.append("<LnAccountDetailsRequest xmlns=\"http://www.infosys.com/request/LnAccountDetails\"\n");
      stringBuffer.append("xmlns:hd=\"http://www.infosys.com/request/header\"\n");
      stringBuffer.append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
      stringBuffer.append("xsi:schemaLocation=\"http://www.infosys.com/request/LnAccountDetails LnAccountDetailsRequest.xsd\">\n");
      stringBuffer.append("<hd:header>\n");
      stringBuffer.append("<hd:BANK_ID>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:BANK_ID>\n");
      stringBuffer.append("<hd:LANGUAGE_ID>").append(opContext.getContextData().get("LANGUAGE_ID").toString()).append("</hd:LANGUAGE_ID>\n");
      stringBuffer.append("<hd:CHANNEL_ID>").append(str).append("</hd:CHANNEL_ID>\n");
      stringBuffer.append("<hd:LOGIN_FLAG>").append("1").append("</hd:LOGIN_FLAG>\n");
      stringBuffer.append("<hd:__SRVCID__>").append("RLOADT").append("</hd:__SRVCID__>\n");
      stringBuffer.append("<hd:OPFMT>").append("XML").append("</hd:OPFMT>\n");
      stringBuffer.append("<hd:IPFMT>").append("XML").append("</hd:IPFMT>\n");
      stringBuffer.append("<hd:USER_ID>").append(opContext.getContextData().get("SMS_DEVICEID").toString()).append("</hd:USER_ID>\n");		
      stringBuffer.append("<hd:USER_PRINCIPAL>").append(opContext.getContextData().get("BANK_ID").toString() + "." + vrmid).append("</hd:USER_PRINCIPAL>\n");
      stringBuffer.append("<hd:CORP_PRINCIPAL>").append(opContext.getContextData().get("BANK_ID").toString()).append("</hd:CORP_PRINCIPAL>\n");
      stringBuffer.append("<hd:STATEMODE>").append("N").append("</hd:STATEMODE>\n");
      stringBuffer.append("<hd:ACCESS_CODE>").append(vrmid_secret).append("</hd:ACCESS_CODE>\n");
        stringBuffer.append("<hd:FORM_ID></hd:FORM_ID>\n");
      stringBuffer.append("</hd:header>\n");
      stringBuffer.append("<LnAccountDetails>");
      stringBuffer.append("<ACCOUNT_ID>" + this.accountID + "</ACCOUNT_ID>\n");
      if (str != null && str.equals("U")) {
        HashMap hashMap = (HashMap)iCacheManager.get("ACCOUNTS_MAP");
        stringBuffer.append("<ACCOUNT_TYPE>" + (String)hashMap.get(this.accountID) + "</ACCOUNT_TYPE>\n");
      } else {
        stringBuffer.append("<ACCOUNT_TYPE>" + iCacheManager.get("SMS_SUB_ACT_TYPE").toString() + "</ACCOUNT_TYPE>\n");
      } 
      stringBuffer.append("</LnAccountDetails>");
      stringBuffer.append("</LnAccountDetailsRequest>\n");
    } catch (Exception exception) {
      LogManager.logError(iCacheManager, exception);
      throw new MessageTransformerException();
    } 
    hostMessageImpl.setMessage(stringBuffer.toString());
    hostMessageImpl.setCacheManager(iCacheManager);
    return (HostMessage)hostMessageImpl;
  }
}
