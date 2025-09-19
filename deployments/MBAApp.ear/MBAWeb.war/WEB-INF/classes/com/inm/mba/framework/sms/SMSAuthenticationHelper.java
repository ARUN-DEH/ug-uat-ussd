package com.inm.mba.framework.sms;
import com.infosys.mba.framework.common.exception.CriticalException;
import com.infosys.mba.framework.common.exception.FatalException;
import com.infosys.mba.framework.common.interfaces.IMbaRequest;
import com.infosys.mba.framework.common.interfaces.IMbaSession;
import com.infosys.mba.framework.commonweb.context.OpContext;
import com.infosys.mba.framework.controller.MbaReservedParams;
import com.infosys.mba.framework.controller.UserSessionData;
import com.infosys.mba.framework.types.primitives.MBASessionId;
import com.infosys.mbanking.common.context.MBOpContext;
import com.infosys.mbanking.types.primitives.ApplicationId;
import com.infosys.mbanking.types.primitives.BankId;
import com.infosys.mbanking.types.primitives.ChannelId;
import com.infosys.mbanking.types.primitives.DeviceId;
import com.infosys.mbanking.types.primitives.LanguageId;
import com.inm.mba.framework.sms.SMSAuthenticationHelper;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.util.Enumeration;
import java.util.Properties;
import java.util.StringTokenizer;

public class SMSAuthenticationHelper {
  public static final String PRINCIPAL_LANG_ID = "PRINCIPAL_LANG_ID";
  
  Properties pro = new Properties();
  
  public static final String fileName = "SMSApplication.properties";
  
  String smsShortCode = "";
  
  public void addSessionIDToContext(OpContext paramOpContext, IMbaRequest paramIMbaRequest) {
    MBOpContext mBOpContext = (MBOpContext)paramOpContext;
    IMbaSession iMbaSession = paramIMbaRequest.restoreSession();
    mBOpContext.setSessionId(new MBASessionId(iMbaSession.getId()));
  }
  
  public SMSAuthenticationHelper() {
    try {
      String str1 = System.getProperty("PROPERTY_PATH") + "/data/";
      String str2 = str1 + "SMSApplication.properties";
      FileInputStream fileInputStream = new FileInputStream(str2);
      this.pro.load(fileInputStream);
    } catch (IOException iOException) {
      iOException.printStackTrace();
    } 
  }
  
  public void populateLanguageID(OpContext paramOpContext) {
    MBOpContext mBOpContext = (MBOpContext)paramOpContext;
    String str = getProperty("LANGUAGE_ID");
    mBOpContext.setLanguageId(new LanguageId(str));
  }
  
  private void populateBankID(MBOpContext paramMBOpContext) throws CriticalException {
    String str = getProperty("BANK_ID");
    if (str == null)
      throw new FatalException(paramMBOpContext, "MBASMS001", "BANK_ID (in caps) is mandatory in the URL."); 
    paramMBOpContext.setBankId(new BankId(str.toUpperCase()));
  }
  
  private void populateChannelID(MBOpContext paramMBOpContext) {
    String str = getProperty("CHANNEL_ID");
    ChannelId channelId = new ChannelId(str);
    paramMBOpContext.setAccessChannelId(channelId);
  }
  
  public OpContext createContext(IMbaRequest paramIMbaRequest) {
    MBOpContext mBOpContext = new MBOpContext();
    IMbaSession iMbaSession = null;
    iMbaSession = paramIMbaRequest.createSession();
    addContextToSession((OpContext)mBOpContext, iMbaSession);
    addSessionIDToContext((OpContext)mBOpContext, paramIMbaRequest);
    try {
      retrieveShortCode(paramIMbaRequest, mBOpContext);
      populateDeviceId(paramIMbaRequest, mBOpContext);
      populateChannelID(mBOpContext);
      populateBankID(mBOpContext);
      populateApplicationID(mBOpContext);
      retrieveMesssage(paramIMbaRequest, mBOpContext);
    } catch (CriticalException criticalException) {
      throw new FatalException(mBOpContext, "MBASMS006", "Could not fetch property", criticalException);
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new FatalException(mBOpContext, "MBASMS007", "please provide valid input", unsupportedEncodingException);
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
  
  private void populateApplicationID(MBOpContext paramMBOpContext) throws CriticalException {
    String str = getProperty("ApplicationId");
    if (str == null)
      throw new FatalException(paramMBOpContext, "MBASMS002", "APPLICATION_ID (in caps) is mandatory in the URL."); 
    paramMBOpContext.setApplicationId(new ApplicationId(str));
  }
  
  public boolean isAuthenticationRequest(MbaReservedParams paramMbaReservedParams) {
    return true;
  }
  
  public void retrieveMesssage(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext) throws UnsupportedEncodingException {
    try {
      String str = URLDecoder.decode(getParameterValue(paramIMbaRequest, "smsmsg"), "UTF-8");
      if (str == null)
        throw new FatalException(paramMBOpContext, "MBASMS003", "SMS_MESSAGE is mandatory in the URL."); 
      StringTokenizer stringTokenizer = new StringTokenizer(str, " ");
      if (stringTokenizer.hasMoreTokens()) {
        String str1 = stringTokenizer.nextToken();
        paramIMbaRequest.addParameter("SMS_REQUESTID", str1.toUpperCase());
      } 
      for (byte b = 1; stringTokenizer.hasMoreTokens(); b++)
        paramIMbaRequest.addParameter("smsparam" + b, stringTokenizer.nextToken()); 
    } catch (IllegalArgumentException illegalArgumentException) {
      throw new FatalException(10002, "", "Please provide the Valid input");
    } 
  }
  
  private void populateDeviceId(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext) throws CriticalException {
    String str = getParameterValue(paramIMbaRequest, "smsfrom");
    if (str == null)
      throw new FatalException(paramMBOpContext, "MBASMS004", "SMS_FROM  is mandatory in the URL."); 
    paramMBOpContext.setDeviceId(new DeviceId(str));
  }
  
  private void retrieveShortCode(IMbaRequest paramIMbaRequest, MBOpContext paramMBOpContext) throws CriticalException {
    this.smsShortCode = getParameterValue(paramIMbaRequest, "smsto");
    if (this.smsShortCode == null)
      throw new FatalException(paramMBOpContext, "MBASMS005", "SMS_TO  is mandatory in the URL."); 
    paramMBOpContext.setShortCode(new DeviceId(this.smsShortCode));
  }
  
  private String getProperty(String paramString) {
    return (String)this.pro.get(this.smsShortCode + "." + paramString);
  }
  
  private void addContextToSession(OpContext paramOpContext, IMbaSession paramIMbaSession) {
    UserSessionData userSessionData = new UserSessionData();
    userSessionData.put("__MBA_CONTEXT__", paramOpContext);
    paramIMbaSession.setAttribute("SESSION_SCOPE_OBJECT", userSessionData);
  }
}
