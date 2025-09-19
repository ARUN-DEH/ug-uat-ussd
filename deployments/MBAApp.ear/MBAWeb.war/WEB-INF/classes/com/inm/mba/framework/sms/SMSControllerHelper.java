package com.inm.mba.framework.sms;

import com.infosys.mba.framework.common.exception.BusinessException;
import com.infosys.mba.framework.common.exception.FatalException;
import com.infosys.mba.framework.common.interfaces.IMbaRequest;
import com.infosys.mba.framework.common.interfaces.IMbaResponse;
import com.infosys.mba.framework.common.interfaces.IMbaSession;
import com.infosys.mba.framework.common.util.resource.FilePropertyManager;
import com.infosys.mba.framework.commonweb.context.OpContext;
import com.infosys.mba.framework.controller.MbaPropertyLoader;
import com.infosys.mba.framework.controller.ResponsePage;
import com.infosys.mba.framework.controller.UserSessionData;
import com.infosys.mba.framework.types.IMBAType;
import com.infosys.mba.framework.types.primitives.IPAddress;
import com.infosys.mba.framework.types.primitives.MBASessionId;
import com.infosys.mba.framework.types.primitives.MBAUnboundString;
import com.infosys.mbanking.common.context.MBOpContext;
import com.infosys.mbanking.types.primitives.ApplicationId;
import com.infosys.mbanking.types.primitives.BankId;
import com.infosys.mbanking.types.primitives.ChannelId;
import com.infosys.mbanking.types.primitives.DeviceId;
import com.infosys.mbanking.types.primitives.LanguageId;
import com.infosys.mbanking.types.primitives.MobileNumber;
import com.inm.mba.framework.sms.SMSCommandManager;
import com.inm.mba.framework.sms.SMSControllerHelper;
import com.inm.mbanking.types.primitives.InMIMSI;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.text.MessageFormat;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;
import java.util.StringTokenizer;
import org.apache.log4j.Logger;

public class SMSControllerHelper {
  private static Logger SMSlogger = Logger.getLogger(SMSControllerHelper.class.getName());
  
  public String fileName = "";
  
  public Map<String, Object> smsProperyMap = new HashMap<>();
  
  private String decodeRqd = null;
  
  private String sensitiveFieldsForMaskingDuringLogging = null;
  
  private Properties validations = null;
  
  public Properties multiFileLoad = null;
  
  private Properties smsImplMapping = null;
  
  private boolean bankIdRqd = true;
  
  HashMap<String, String[]> validationFormats = (HashMap)new HashMap<>();
  
  HashMap<String, String> regexPatterns = new HashMap<>();
  
  String regExForNothing = null;
  
  public void addSessionIDToContext(OpContext paramOpContext, IMbaRequest paramIMbaRequest) {
    MBOpContext mBOpContext = (MBOpContext)paramOpContext;
    IMbaSession iMbaSession = paramIMbaRequest.restoreSession();
    mBOpContext.setSessionId(new MBASessionId(iMbaSession.getId()));
  }
  
  void loadValidationFormats() throws Exception {
    this.regExForNothing = (String)this.validations.get("NOTHING");
    String str = (String)this.validations.get("FORMATS_TO_LOAD");
    if (str == null || str.length() == 0)
      throw new Exception("Message formats not set in SMSValidations.properties file"); 
    String[] arrayOfString = str.split("\\+");
    for (String str1 : arrayOfString) {
      String str2 = (String)this.validations.get(str1);
      if (str2 == null || str2.length() == 0)
        throw new Exception("Format expression not set for [" + str2 + "] in SMSValidations.properties"); 
      if (str2 != null && str2.length() > 0) {
        String[] arrayOfString1 = str2.split("\\+");
        String[] arrayOfString2 = new String[arrayOfString1.length];
        if (str2.contains("CONTAINS_SPACE") && str2.contains("OPTIONAL"))
          throw new Exception(str1 + " should not contain params with SPACES and OPTIONAL fields together in [" + str2 + "]in SMSValidations.properties"); 
        for (byte b = 0; b < arrayOfString1.length; b++) {
          if (arrayOfString1[b].contains("CONTAINS_SPACE") && b < arrayOfString1.length - 1)
            throw new Exception(arrayOfString1[b] + " should be last param in [" + str2 + "] for [ " + str1 + " ]in SMSValidations.properties"); 
          arrayOfString2[b] = (String)this.validations.get(arrayOfString1[b]);
        } 
        this.validationFormats.put(str1, arrayOfString2);
        this.regexPatterns.put(str1, str2);
      } 
    } 
  }
  
  public SMSControllerHelper(String paramString) throws Exception {
    try {
      Properties properties = new Properties();
      this.fileName = paramString;
      String str1 = System.getProperty("PROPERTY_PATH") + "/data/";
      String str2 = str1 + this.fileName;
      FileInputStream fileInputStream1 = new FileInputStream(str2);
      properties.load(fileInputStream1);
      this.sensitiveFieldsForMaskingDuringLogging = (String)properties.get("sensitiveFieldsForMaskingDuringLogging");
      String str3 = (String)properties.get("SMS_LOAD");
      StringTokenizer stringTokenizer = new StringTokenizer(str3, ",");
      int i = stringTokenizer.countTokens();
      for (byte b = 0; b < i; b++) {
        this.fileName = stringTokenizer.nextToken();
        Properties properties1 = new Properties();
        str2 = str1 + this.fileName;
        fileInputStream1 = new FileInputStream(str2);
        properties1.load(fileInputStream1);
        String str = properties1.getProperty("SMS_CODE");
        StringTokenizer stringTokenizer1 = new StringTokenizer(str, ",");
        int j = stringTokenizer1.countTokens();
        for (byte b1 = 0; b1 < j; b1++) {
          String str4 = stringTokenizer1.nextToken();
          this.smsProperyMap.put(str4, properties1);
        } 
        this.validations = new Properties();
        this.fileName = "SMSValidations.properties";
        str2 = str1 + this.fileName;
        FileInputStream fileInputStream3 = new FileInputStream(str2);
        this.validations.load(fileInputStream3);
        this.multiFileLoad = new Properties();
        this.fileName = "SMSMultiLang.properties";
        str2 = str1 + this.fileName;
        FileInputStream fileInputStream4 = new FileInputStream(str2);
        this.multiFileLoad.load(fileInputStream4);
      } 
      this.smsImplMapping = new Properties();
      this.fileName = "SMSCustomKeywordMapping.properties";
      str2 = str1 + this.fileName;
      FileInputStream fileInputStream2 = null;
      fileInputStream2 = new FileInputStream(str2);
      this.smsImplMapping.load(fileInputStream2);
      loadValidationFormats();
      if (this.validations.get("BANK_IDENTIFIER") == null || this.validations.get("BANK_IDENTIFIER").equals(""))
        this.bankIdRqd = false; 
    } catch (IOException iOException) {
      SMSlogger.debug("SMSControllerHelper :: ");
      iOException.printStackTrace();
    } 
  }
  
  public ResponsePage processRequest(IMbaRequest paramIMbaRequest, IMbaResponse paramIMbaResponse, String paramString) throws Exception {
    ResponsePage responsePage = null;
    SMSlogger.debug("SMSControllerHelper :: ProcessRequestcalled");
    if (!validateRequest(paramIMbaRequest, paramString).booleanValue()) {
      responsePage = getErrorMessageForInvalidRequest(paramIMbaRequest);
    } else {
      createContext(paramIMbaRequest, paramString);
      responsePage = processAction(paramIMbaRequest);
    } 
    return responsePage;
  }
  
  public ResponsePage getErrorMessageForInvalidRequest(IMbaRequest paramIMbaRequest) {
    ResponsePage responsePage = new ResponsePage();
    responsePage.setResponseXML((String)paramIMbaRequest.getAttribute("ERR_MSG"));
    return responsePage;
  }
  
  public Boolean validateRequest(IMbaRequest paramIMbaRequest, String paramString) throws Exception {
    byte b1;
    Properties properties = (Properties)this.smsProperyMap.get(paramString);
    if (properties == null)
      throw new Exception("Invalid URL"); 
    String str1 = null;
    String str2 = (String)MbaPropertyLoader.propertiesMap.get("SMS_MB_ERROR_PROPERTIES");
    this.decodeRqd = (String)properties.get("SMS_DECODERQD");
    if (this.decodeRqd.equals("true")) {
      str1 = URLDecoder.decode(getParameterValue(paramIMbaRequest, (String)properties.get("SMS_MESSAGE")), "UTF-8");
    } else {
      str1 = getParameterValue(paramIMbaRequest, (String)properties.get("SMS_MESSAGE"));
    } 
    if (str1.equalsIgnoreCase("")) {
      paramIMbaRequest.setAttribute("ERR_MSG",  com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_FORMAT", str2));
      return Boolean.valueOf(false);
    } 
    String str3 = "[ ]{2,}";
    str1 = str1.replaceAll(str3, " ");
    str1 = str1.toUpperCase();
    String str4 = str1;
    String[] arrayOfString1 = str4.split("\\ ");
    String[] arrayOfString2 = str1.split(" ");
    String str5 = "";
    if (!this.bankIdRqd) {
      b1 = 1;
    } else {
      str5 = "BANKID ";
      b1 = 0;
      if (!arrayOfString2[0 - b1].equalsIgnoreCase((String)this.validations.get("BANK_IDENTIFIER"))) {
        paramIMbaRequest.setAttribute("ERR_MSG",  com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_BANKID", str2));
        return Boolean.valueOf(false);
      } 
    } 
    if (arrayOfString2.length < 2 - b1) {
      paramIMbaRequest.setAttribute("ERR_MSG",  com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_FORMAT", str2));
      return Boolean.valueOf(false);
    } 
    String[] arrayOfString3 = null;
    String str6 = this.smsImplMapping.getProperty(arrayOfString2[1 - b1]);
    if (str6 != null) {
      arrayOfString3 = this.validationFormats.get(str6);
      arrayOfString2[1 - b1] = str6;
    } else {
      arrayOfString3 = this.validationFormats.get(arrayOfString2[1 - b1]);
    } 
    if (arrayOfString3 == null) {
      paramIMbaRequest.setAttribute("ERR_MSG",  com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_KEYWORD", str2));
      return Boolean.valueOf(false);
    } 
    if (((String)this.regexPatterns.get(arrayOfString2[1 - b1])).contains("PASSWORD_REGEX")) {
      paramIMbaRequest.addParameter("TXNAUTHRQD", "Y");
    } else {
      paramIMbaRequest.addParameter("TXNAUTHRQD", "N");
    } 
    if (arrayOfString2.length == 2 - b1 && this.regExForNothing.equalsIgnoreCase(arrayOfString3[0]))
      return Boolean.valueOf(true); 
    if (((String)this.regexPatterns.get(arrayOfString2[1 - b1])).contains("OPTIONAL")) {
      if (arrayOfString3.length != arrayOfString2.length - 2 - b1 && arrayOfString3.length - 1 != arrayOfString2.length - 2 - b1) {
        if (((String)this.regexPatterns.get(arrayOfString2[1 - b1])).contains("PASSWORD_REGEX")) {
          paramIMbaRequest.setAttribute("ERR_MSG",  com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_FORMAT", str2) + " : " + MessageFormat.format(this.validations.getProperty(arrayOfString2[1 - b1] + "_PWD_MESSAGE"), new Object[] { str5 }));
        } else {
          paramIMbaRequest.setAttribute("ERR_MSG",  com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_FORMAT", str2) + " : " + MessageFormat.format(this.validations.getProperty(arrayOfString2[1 - b1] + "_MESSAGE"), new Object[] { str5 }));
        } 
        return Boolean.valueOf(false);
      } 
    } else if (((String)this.regexPatterns.get(arrayOfString2[1 - b1])).contains("CONTAINS_SPACE")) {
      if (arrayOfString3.length > arrayOfString1.length - 2 - b1) {
        if (((String)this.regexPatterns.get(arrayOfString2[1 - b1])).contains("PASSWORD_REGEX")) {
          paramIMbaRequest.setAttribute("ERR_MSG",  com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_FORMAT", str2) + " : " + MessageFormat.format(this.validations.getProperty(arrayOfString2[1 - b1] + "_PWD_MESSAGE"), new Object[] { str5 }));
        } else {
          paramIMbaRequest.setAttribute("ERR_MSG",  com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_FORMAT", str2) + " : " + MessageFormat.format(this.validations.getProperty(arrayOfString2[1 - b1] + "_MESSAGE"), new Object[] { str5 }));
        } 
        return Boolean.valueOf(false);
      } 
    } else if (arrayOfString3.length != arrayOfString2.length - 2 - b1) {
      if (((String)this.regexPatterns.get(arrayOfString2[1 - b1])).contains("PASSWORD_REGEX")) {
        paramIMbaRequest.setAttribute("ERR_MSG", com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_FORMAT", str2) + " : " + MessageFormat.format(this.validations.getProperty(arrayOfString2[1 - b1] + "_PWD_MESSAGE"), new Object[] { str5 }));
      } else {
        paramIMbaRequest.setAttribute("ERR_MSG", com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_FORMAT", str2) + " : " + MessageFormat.format(this.validations.getProperty(arrayOfString2[1 - b1] + "_MESSAGE"), new Object[] { str5 }));
      } 
      return Boolean.valueOf(false);
    } 
    byte b2 = 0;
    int i = 0;
    String str7 = "";
    String[] arrayOfString4 = ((String)this.regexPatterns.get(arrayOfString2[1 - b1])).split("\\+");
    for (int j = 2 - b1; j < arrayOfString2.length; j++) {
      if (arrayOfString4[b2].contains("CONTAINS_SPACE")) {
        i = j;
        str7 = "";
        String str = arrayOfString2[j];
        int k = 0;
        while (i < arrayOfString1.length) {
          if (str.equalsIgnoreCase(arrayOfString1[i])) {
            for (k = i; k < arrayOfString1.length; k++) {
              str7 = str7 + arrayOfString1[k];
              if (k < arrayOfString1.length - 1)
                str7 = str7 + " "; 
            } 
            break;
          } 
          i++;
        } 
        if (!str7.matches(arrayOfString3[j - 2 - b1])) {
          paramIMbaRequest.setAttribute("ERR_MSG", com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_MSG", str2) + " : " + this.validations.getProperty(arrayOfString2[1 - b1] + "_MESSAGE_" + (j - 2 - b1)));
          return Boolean.valueOf(false);
        } 
        break;
      } 
      b2++;
      if (!arrayOfString2[j].matches(arrayOfString3[j - 2 - b1])) {
        paramIMbaRequest.setAttribute("ERR_MSG", com.infosys.mba.utils.FilePropertyManager.getProperty("SMS_INVALID_MSG", str2) + " : " + this.validations.getProperty(arrayOfString2[1 - b1] + "_MESSAGE_" + (j - 2 - b1)));
        return Boolean.valueOf(false);
      } 
    } 
    return Boolean.valueOf(true);
  }
  
  private ResponsePage processAction(IMbaRequest paramIMbaRequest) throws BusinessException {
		ResponsePage responsePage = null;


		responsePage = new SMSCommandManager().processCommand(paramIMbaRequest);

		return responsePage;
  }
  
  public void populateLanguageID(OpContext paramOpContext, String paramString) {
    MBOpContext mBOpContext = (MBOpContext)paramOpContext;
    String str = getProperty("LANGUAGE_ID", paramString);
    mBOpContext.setLanguageId(new LanguageId(str));
  }
  
  public void populateLanguageID(MBOpContext paramMBOpContext, IMbaRequest paramIMbaRequest, String paramString) {
    String str = getProperty("LANGUAGE_ID", paramString);
    if (paramIMbaRequest.getParameter("INM_LANG_ID") != null) {
      str = paramIMbaRequest.getParameter("INM_LANG_ID");
      paramIMbaRequest.addParameter("INM_LANG_ID", str);
    } 
    paramMBOpContext.setLanguageId(new LanguageId(str));
  }
  
  private void populateBankID(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext, String paramString) {
    String str = getProperty("BANK_ID", paramString);
    str = (paramIMbaRequest.getParameter("INM_BANK_ID") != null) ? paramIMbaRequest.getParameter("INM_BANK_ID") : str;
    if (str == null)
      throw new FatalException(paramMBOpContext, "MBASMS001", "BANK_ID (in caps) is mandatory in the URL."); 
    paramMBOpContext.setBankId(new BankId(str.toUpperCase()));
  }
  
  private void populateChannelID(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext, String paramString) {
    String str = getProperty("CHANNEL_ID", paramString);
    str = (paramIMbaRequest.getParameter("CHANNEL_ID") != null) ? paramIMbaRequest.getParameter("CHANNEL_ID") : str;
    ChannelId channelId = new ChannelId(str);
    paramMBOpContext.setAccessChannelId(channelId);
  }
  
  public OpContext createContext(IMbaRequest paramIMbaRequest, String paramString) throws Exception {
    MBOpContext mBOpContext = new MBOpContext();
    IMbaSession iMbaSession = null;
    iMbaSession = paramIMbaRequest.createSession();
    addContextToSession((OpContext)mBOpContext, iMbaSession);
    addSessionIDToContext((OpContext)mBOpContext, paramIMbaRequest);
    Properties properties = new Properties();
    properties = (Properties)this.smsProperyMap.get(paramString);
    try {
      retrieveShortCode(paramIMbaRequest, mBOpContext, paramString);
      populateDeviceId(paramIMbaRequest, mBOpContext, properties);
      populateChannelID(paramIMbaRequest, mBOpContext, paramString);
      populateBankID(paramIMbaRequest, mBOpContext, paramString);
      populateApplicationID(mBOpContext, paramString);
      populateLanguageID(mBOpContext, paramIMbaRequest, paramString);
      retrieveMessage(paramIMbaRequest, mBOpContext, properties);
      populateUserPrincipal(paramIMbaRequest, mBOpContext, properties);
      populateIPAddress(paramIMbaRequest, mBOpContext);
      populateIMSI(paramIMbaRequest, mBOpContext, properties);
      populateGenerateNewPinFlag(paramIMbaRequest, mBOpContext, properties);
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new FatalException(mBOpContext, "MBASMS007", "please provide valid input", unsupportedEncodingException);
    } catch (FatalException fatalException) {
      SMSlogger.error(fatalException.getMessage());
      throw fatalException;
    } 
    return (OpContext)mBOpContext;
  }
  
  private String getParameterValue(IMbaRequest paramIMbaRequest, String paramString) {
    Enumeration enumeration = paramIMbaRequest.getParameterNames();
    while (enumeration.hasMoreElements()) {
      String str = enumeration.nextElement().toString();
      if (str.equalsIgnoreCase(paramString))
        return paramIMbaRequest.getParameter(str); 
    } 
    return null;
  }
  
  private void populateApplicationID(MBOpContext paramMBOpContext, String paramString) {
    String str = getProperty("ApplicationId", paramString);
    if (str == null)
      throw new FatalException(paramMBOpContext, "MBASMS002", "APPLICATION_ID (in caps) is mandatory in the URL."); 
    paramMBOpContext.setApplicationId(new ApplicationId(str));
  }
  
  public void retrieveMessage(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext, Properties paramProperties) throws Exception {
    try {
      StringBuffer stringBuffer = new StringBuffer();
      String str = getParameterValue(paramIMbaRequest, (String)paramProperties.get("SMS_MESSAGE"));
      if (this.decodeRqd.equals("true"))
        str = URLDecoder.decode(str, "UTF-8"); 
      if (str != null) {
        StringTokenizer stringTokenizer = new StringTokenizer(str, " ");
        String str1 = null;
        String str2 = str;
        String[] arrayOfString1 = str2.split("\\ ");
        byte b = 2;
        String str3 = "";
        if (stringTokenizer.hasMoreTokens()) {
          if (this.bankIdRqd == true)
            stringTokenizer.nextToken(); 
          str1 = stringTokenizer.nextToken();
          String str4 = this.smsImplMapping.getProperty(str1);
          if (str4 != null)
            str1 = str4; 
          paramIMbaRequest.addParameter("SMS_REQUESTID", str1.toUpperCase());
          SMSlogger.debug("SMSControllerHelper:retrieveMesssage - SMSRequestID is " + str1);
        } 
        Integer integer = Integer.valueOf(0);
        FilePropertyManager filePropertyManager = new FilePropertyManager();
        SMSlogger.debug("SMSControllerHelper:retrieveMesssage - Reading the URL parameters for the page " + str1);
        List<String> list = (List)filePropertyManager.getFormFieldProperty(str1 + "_Request_UrlParam", null);
        String[] arrayOfString2 = ((String)this.regexPatterns.get(str1.toUpperCase())).split("\\+");
        if (list != null && list.size() != 0) {
          for (String str4 : list) {
            if (stringTokenizer.hasMoreTokens()) {
              Integer integer1 = integer;
              Integer integer2 = integer = Integer.valueOf(integer.intValue() + 1);
              String str5 = stringTokenizer.nextToken();
              if (arrayOfString2[integer.intValue() - 1].contains("CONTAINS_SPACE")) {
                byte b1 = b;
                str3 = "";
                while (b1 <= arrayOfString1.length) {
                  if (!this.bankIdRqd)
                    b1--; 
                  if (str5.equalsIgnoreCase(arrayOfString1[b1])) {
                    for (byte b2 = b1; b2 < arrayOfString1.length; b2++) {
                      str3 = str3 + arrayOfString1[b2];
                      if (b2 < arrayOfString1.length - 1)
                        str3 = str3 + " "; 
                    } 
                    break;
                  } 
                  b1++;
                } 
                paramIMbaRequest.addParameter(str4, URLEncoder.encode(str3, "UTF-8"));
                if (this.sensitiveFieldsForMaskingDuringLogging == null || !this.sensitiveFieldsForMaskingDuringLogging.contains(str4)) {
                  stringBuffer.append("[" + str4 + " : " + URLEncoder.encode(str3, "UTF-8") + "] ");
                  break;
                } 
                stringBuffer.append("[" + str4 + " : XXXXX] ");
                break;
              } 
              paramIMbaRequest.addParameter(str4, URLEncoder.encode(str5, "UTF-8"));
              if (this.sensitiveFieldsForMaskingDuringLogging == null || !this.sensitiveFieldsForMaskingDuringLogging.contains(str4)) {
                stringBuffer.append("[" + str4 + " : " + URLEncoder.encode(str5, "UTF-8") + "] ");
              } else {
                stringBuffer.append("[" + str4 + " : XXXXX] ");
              } 
              b++;
            } 
          } 
          if (integer.intValue() == list.size()) {
            paramIMbaRequest.addParameter("ACCOUNT_SENT", "YES");
          } else {
            paramIMbaRequest.addParameter("ACCOUNT_SENT", "NO");
          } 
        } else if (!((String)this.regexPatterns.get(str1)).equals("NOTHING")) {
          throw new Exception("URL Parameters not entered in MB_Request_Config.xml for the page " + str1);
        } 
        SMSlogger.debug("SMSControllerHelper:retrieveMesssage SMS message parameters obtained " + stringBuffer.toString());
        return;
      } 
      throw new FatalException(paramMBOpContext, "MBASMS003", "RICHSMS_MESSAGE is mandatory in the URL.");
    } catch (IllegalArgumentException illegalArgumentException) {
      throw new FatalException(10002, "", "Please provide the Valid input");
    } 
  }
  
  private void populateDeviceId(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext, Properties paramProperties) {
    String str = getParameterValue(paramIMbaRequest, (String)paramProperties.get("SMS_FROM"));
    if (str == null)
      throw new FatalException(paramMBOpContext, "MBASMS004", "RICHSMS_FROM  is mandatory in the URL."); 
    paramMBOpContext.setMobileNumber(new MobileNumber(str));
    SMSlogger.debug("SMSControllerHelper ::populateDeviceId" + str);
  }
  
  private void retrieveShortCode(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext, String paramString) {
    if (paramString == null)
      throw new FatalException(paramMBOpContext, "MBASMS005", "RICHSMS_TO  is mandatory in the URL."); 
    paramMBOpContext.setShortCode(new DeviceId(paramString));
    SMSlogger.debug("SMSControllerHelper ::retrieveShortCode" + paramString);
  }
  
  private String getProperty(String paramString1, String paramString2) {
    Properties properties = new Properties();
    properties = (Properties)this.smsProperyMap.get(paramString2);
    return (String)properties.get(paramString2 + "." + paramString1);
  }
  
  private void addContextToSession(OpContext paramOpContext, IMbaSession paramIMbaSession) {
    UserSessionData userSessionData = new UserSessionData();
    userSessionData.put("__MBA_CONTEXT__", paramOpContext);
    paramIMbaSession.setAttribute("SESSION_SCOPE_OBJECT", userSessionData);
  }
  
  private void populateUserPrincipal(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext, Properties paramProperties) {
    String str = getParameterValue(paramIMbaRequest, (String)paramProperties.get("SMS_FROM"));
    if (str == null)
      throw new FatalException(paramMBOpContext, "MBASMS004", "RICHSMS_FROM  is mandatory in the URL."); 
    paramMBOpContext.setUserPrincipal(new DeviceId(str));
  }
  
  private void populateIPAddress(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext) {
    String str = paramIMbaRequest.getRemoteAddr();
    paramMBOpContext.setIPAddress(new IPAddress(str));
  }
  
  private void populateIMSI(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext, Properties paramProperties) {
    String str = getParameterValue(paramIMbaRequest, "INM_IMSI_NUM");
    if (str == null)
      SMSlogger.debug("SMSControllerHelper ::IMSIS is Null "); 
    paramMBOpContext.setInContextData(new MBAUnboundString("INM_IMSI_NUM"), (IMBAType)new InMIMSI(str));
    SMSlogger.debug("SMSControllerHelper ::imsi" + str);
  }
  
  private void populateGenerateNewPinFlag(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext, Properties paramProperties) {
    String str = getParameterValue(paramIMbaRequest, "GENERATE_NEW_PIN");
    if (str == null)
      SMSlogger.debug("SMSControllerHelper ::generateNewPin is Null "); 
    paramMBOpContext.setInContextData(new MBAUnboundString("GENERATE_NEW_PIN"), (IMBAType)new MBAUnboundString(paramIMbaRequest.getParameter("GENERATE_NEW_PIN")));
    SMSlogger.debug("SMSControllerHelper ::generateNewPinFlag" + str);
  }
}
