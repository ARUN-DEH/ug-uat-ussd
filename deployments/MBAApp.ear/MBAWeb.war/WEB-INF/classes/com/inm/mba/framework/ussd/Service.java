package com.inm.mba.framework.ussd;

import com.infosys.bankaway.common.fi.ci.ons.cistruct.PaymentSysDtlModOutput;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.mba.utils.UTF8Reader;
import com.infosys.mbanking.common.MBankingConstants;
import com.infosys.radien6.core.error.FatalException;
import com.inm.mba.framework.ussd.ResponseHandler;
import com.inm.mba.framework.ussd.Screen;
import com.inm.mba.framework.ussd.Service;
import com.inm.mba.framework.ussd.USSDSession;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Properties;
import org.apache.log4j.Logger;

public class Service {
  private String serviceName;
  
  private String[] inputs;
  
  private String[] maskableFields;
  
  private ResponseHandler responseHandler;
  
  private HashMap<String, Integer> serviceActionMap;
  
  private static String mBankUrl = null;
  
  private static String smsFromKeyName = null;
  
  private static String smsMsgKeyName = null;
  
  private static String defaultTemplateXML;
  
  private static String terminateTemplateXML;
  
  private static String urlEncode;
  
  private String responseHandlerName;
  
  private static String confirmationScreen = null;
  
  private static String authenticationPattern = null;
  
  private static String ussdPinPattern = null;
  
  private String entityType;
  
  private static String bankIdentifier;
  
  private static Logger logger = Logger.getLogger(Service.class.getName());
  
  static void initialize() throws IOException {
    Properties properties = new Properties();
    String str = null;
    try {
      String str1 = System.getProperty("MBANK_SYS_PATH");
      logger.debug(str1);
      str = str1 + MBankingConstants.fileSeparator + "USSD.properties";
      properties.load(new FileInputStream(str));
      mBankUrl = properties.getProperty("BASE_URL");
      bankIdentifier = properties.getProperty("BANK_IDENTIFIER");
      defaultTemplateXML = properties.getProperty("DEFAULT_XML_TEMPLATE");
      terminateTemplateXML = properties.getProperty("TERMINATE_XML_TERMINATE");
      urlEncode = properties.getProperty("URL_ENCODE");
      smsFromKeyName = properties.getProperty("SMS_FROM");
      smsMsgKeyName = properties.getProperty("SMS_MSG");
      confirmationScreen = properties.getProperty("CONFIRMATION_SCREEN");
      authenticationPattern = properties.getProperty("AUTHENTICATION_PATTERN");
      ussdPinPattern = properties.getProperty("USSD_PIN_PATTERN");
      if (mBankUrl == null || defaultTemplateXML == null || terminateTemplateXML == null || urlEncode == null || bankIdentifier == null)
        throw new IOException("The properties from USSD.properties could not be loaded. Fatal error"); 
    } catch (FileNotFoundException fileNotFoundException) {
      logger.debug("Could not load the property file [" + str + "]");
      throw fileNotFoundException;
    } catch (IOException iOException) {
      logger.debug("Could not load all required properties from file [" + str + "]");
      throw iOException;
    } 
  }
  
  public Service(String paramString1, String[] paramArrayOfString1, String paramString2, String paramString3, String[] paramArrayOfString2, String paramString4, HashMap<String, Integer> paramHashMap, String paramString5) throws Exception {
		
		/*
		 * System.out.println("::::Service.java:::: paramString1: " + paramString1);
		 * System.out.println("::::Service.java:::: paramString2: " + paramString2);
		 * System.out.println("::::Service.java:::: paramString3: " + paramString3);
		 * System.out.println("::::Service.java:::: paramString4: " + paramString4);
		 * System.out.println("::::Service.java:::: paramString5: " + paramString5);
		 */
//		
    this.serviceName = paramString1;
    this.inputs = paramArrayOfString1;
    this.responseHandler = (ResponseHandler)Class.forName(paramString2).newInstance();
    this.maskableFields = paramArrayOfString2;
    this.responseHandlerName = paramString2;
    this.serviceActionMap = paramHashMap;
    this.entityType = paramString5;
    try {
      this.responseHandler.Init(paramString3, paramArrayOfString2, paramString4, paramString5);
    } catch (Exception exception) {
      exception.printStackTrace();
      throw new Exception("Unable to initialize Response Handler : " + exception.getMessage());
    } 
  }
  
  public HashMap<String, Integer> getServiceActionMap() {
    return this.serviceActionMap;
  }
  
  public void setServiceActionMap(HashMap<String, Integer> paramHashMap) {
    this.serviceActionMap = paramHashMap;
  }
  
  public static String getTerminateTemplateXML() {
    return terminateTemplateXML;
  }
  
  public Boolean invoke(USSDSession paramUSSDSession, String paramString1, String paramString2) {
    if (this.serviceName.equals("DUMMYSERVICE")) {
      if (this.responseHandlerName.equals(confirmationScreen)) {
        paramUSSDSession.setNoOfRetries(0);
        this.responseHandler.handleResponse(paramUSSDSession, "", defaultTemplateXML);
      } else {
        String str = null;
        Screen screen = (Screen)paramUSSDSession.getScreenMap().get(Integer.valueOf(paramUSSDSession.getCurrentScreenId()));
        str = screen.getText();
        this.responseHandler.handleStaticResponse(paramUSSDSession, str);
      } 
      return Boolean.valueOf(true);
    } 
    String str1 = "";
    String str2 = "";
    String str3 = "";
    StringBuffer stringBuffer = new StringBuffer();
    HashMap hashMap = paramUSSDSession.getServiceParameters();
    try {
      String str4 = paramUSSDSession.getMobileNo();
      String str5 = paramUSSDSession.getIMSI();
      String str6 = paramUSSDSession.getGenerateNewPin();
      str1 = mBankUrl + "&FORM_ID=" + paramUSSDSession.getFormId() + "&SESSION_ID=" + paramUSSDSession.getEbankingSessionId();
      str1 = str1 + "&DATE_FORMAT=" + paramUSSDSession.getUserDateFormat();
      str1 = str1 + "&INM_IMSI_NUM=" + str5;
      str1 = str1 + "&GENERATE_NEW_PIN=" + str6;
      str1 = str1 + "&INM_BANK_ID=" + paramUSSDSession.getBankId();
      String str7 = "001";
      if (null != paramUSSDSession.getLangId())
        str7 = paramUSSDSession.getLangId().equalsIgnoreCase("EN") ? "001" : "002"; 
      str1 = str1 + "&INM_LANG_ID=" + str7;
      stringBuffer.append(str1);
      if (authenticationPattern.equalsIgnoreCase("OTA")) {
        str1 = str1 + "&STATE_MODE=Y&PIN=" + paramUSSDSession.getUSSDPin();
        stringBuffer.append("&STATE_MODE=Y&PIN=XXXXX");
      } else {
        str1 = str1 + "&STATE_MODE=N&PIN=" + (String)hashMap.get(ussdPinPattern);
        stringBuffer.append("&STATE_MODE=N&PIN=XXXXX");
      } 
      String actualUserId = paramUSSDSession.getActualUserID();
      String actualUssdPin = paramUSSDSession.getActualUssdPIN();
      stringBuffer.append("&actualUserId=" + actualUserId);
      stringBuffer.append("&actualUssdPin=" + actualUssdPin);
      str1+="&actualUserId=" + actualUserId;
      str1+="&actualUssdPin=" + actualUssdPin;
      String str8 = null;
      String str9 = null;
      try {
        str8 = FilePropertyManager.getProperty(paramString2 + "_TO", "USSDDomainNames.properties");
        str9 = FilePropertyManager.getProperty(paramString2 + "_PHNUM", "USSDDomainNames.properties");
      } catch (Exception exception) {
        exception.printStackTrace();
        throw new FatalException("Server name not configured in USSDDomainNames.properties");
      } 
      str1 = str1 + "&" + str8 + "=" + str9 + "&" + smsFromKeyName + "=" + str4;
      stringBuffer.append("&" + str8 + "=" + str9 + "&" + smsFromKeyName + "=" + str4);
      if (bankIdentifier.equals("")) {
        str1 = str1 + "&" + smsMsgKeyName + "=" + this.serviceName;
        stringBuffer.append("&" + smsMsgKeyName + "=" + this.serviceName);
      } else {
        str1 = str1 + "&" + smsMsgKeyName + "=" + bankIdentifier + "%20" + this.serviceName;
        stringBuffer.append("&" + smsMsgKeyName + "=" + bankIdentifier + "%20" + this.serviceName);
      } 
      if (this.inputs != null)
        for (String str : this.inputs) {
        	System.out.println(":::::::::::::::::::Input Key - Service.java::::::::::::::::::" + str);
          str2 = (String)hashMap.get(str);
          System.out.println("::::::::::::::::::::Input Value - Service.java:::::::::::::::::" + str2);
          if (urlEncode.equals("true"))
            str2 = URLEncoder.encode(str2, "UTF-8"); 
          str1 = str1 + "%20" + str2;
          if (str.equalsIgnoreCase(ussdPinPattern)) {
            stringBuffer.append("%20XXXXX");
          } else {
            stringBuffer.append("%20" + str2);
          } 
        }  
      str1 = str1 + "&INDIVIDUAL_ID=" + paramUSSDSession.getIndividualId();
      stringBuffer.append("&INDIVIDUAL_ID=" + paramUSSDSession.getIndividualId());
      logger.debug("Complete URL [" + stringBuffer + "]");
      System.out.println("Complete URL [" + stringBuffer + "]");
      System.out.println("::::::::::: str1 " + str1);
      try {
        str3 = connectBackEnd(str1);
      } catch (Exception exception) {
    	 exception.printStackTrace();
        str3 = "We regret for the network error. Please try after sometime";
        String str = "";
        (new ResponseHandler()).handleErrorResponse(paramUSSDSession, str3, str, terminateTemplateXML);
        return Boolean.valueOf(false);
      } 
      System.out.println(":::::::::::str3 + "+ str3);
      String str10 = this.responseHandler.getResponseCode(str3);
      String str11 = this.responseHandler.getFormId(str3);
      if (this.serviceName.equals("USSDCHANGELANG")) {
        String str = (String)hashMap.get("changeLangCat");
        if ("RW".equalsIgnoreCase(paramUSSDSession.getBankId())) {
          paramUSSDSession.setLangId(str.equalsIgnoreCase("1") ? "EN" : "KR");
        } else if ("TZ".equalsIgnoreCase(paramUSSDSession.getBankId())) {
          paramUSSDSession.setLangId(str.equalsIgnoreCase("1") ? "EN" : "SW");
        } 
      } 
      if (str11 == null) {
        paramUSSDSession.setIsAuthenticated(false);
        str3 = "We regret for the network error. Please try after sometime";
        String str = "";
        (new ResponseHandler()).handleErrorResponse(paramUSSDSession, str3, str, terminateTemplateXML);
      } 
      paramUSSDSession.setFormId(str11);
      String str12 = this.responseHandler.getEbankingSessionId(str3);
      paramUSSDSession.setEbankingSessionId(str12);
      String str13 = this.responseHandler.getIndividualId(str3);
      paramUSSDSession.setIndividualId(str13);
      
      actualUserId = this.responseHandler.getActualUserId(str3);
      actualUssdPin = this.responseHandler.getActualUssdPin(str3);
      if(actualUserId!=null && !"".equals(actualUserId))
    	  paramUSSDSession.setActualUserID(actualUserId);
      if(actualUssdPin!=null && !"".equals(actualUssdPin))
    	  paramUSSDSession.setActualUssdPIN(actualUssdPin);
      
      if (!str10.equals("0000")) {
        if (this.serviceActionMap.get(str10) != null) {
          paramUSSDSession.setCurrentScreenId(((Integer)this.serviceActionMap.get(str10)).intValue());
        } else {
          paramUSSDSession.setServiceError(true);
          String str = this.responseHandler.getResponseMessage(str3);
          if (str10.equalsIgnoreCase("24033")) {
            this.responseHandler.handleErrorResponse(paramUSSDSession, str10, str, paramString1, defaultTemplateXML);
          } else {
            this.responseHandler.handleErrorResponse(paramUSSDSession, str, paramString1, defaultTemplateXML);
          } 
        } 
        return Boolean.valueOf(false);
      } 
      paramUSSDSession.setNoOfRetries(0);
      this.responseHandler.handleResponse(paramUSSDSession, str3, defaultTemplateXML);
      return Boolean.valueOf(true);
    } catch (Exception exception) {
      exception.printStackTrace();
      str3 = "Error while processing request. Please try again.";
      String str = "";
      (new ResponseHandler()).handleErrorResponse(paramUSSDSession, str3, str, terminateTemplateXML);
      return Boolean.valueOf(false);
    } 
  }
  
  public String connectBackEnd(String paramString) throws Exception {
    String str1 = "";
    String str2 = "";
    try {
      URL uRL = new URL(paramString);
      HttpURLConnection httpURLConnection = (HttpURLConnection)uRL.openConnection();
      httpURLConnection.setDoInput(true);
      httpURLConnection.setDoOutput(true);
      httpURLConnection.setUseCaches(false);
      httpURLConnection.connect();
      int i = httpURLConnection.getResponseCode();
      if (i == 200)
        logger.debug(".........connected............200"); 
      str1 = UTF8Reader.readHttpInputStream(httpURLConnection.getInputStream());
      logger.debug("Response from the server [" + str1 + "]");
    } catch (Exception exception) {
      logger.debug("Error while invoking backend service [" + exception.getMessage() + "]");
      exception.printStackTrace();
      throw exception;
    } 
    return str1;
  }
}
