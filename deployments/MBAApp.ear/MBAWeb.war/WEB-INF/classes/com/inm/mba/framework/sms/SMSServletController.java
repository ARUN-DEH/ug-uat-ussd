package com.inm.mba.framework.sms;

import com.infosys.mba.framework.common.exception.BusinessException;
import com.infosys.mba.framework.common.exception.FatalException;
import com.infosys.mba.framework.common.interfaces.IMbaRequest;
import com.infosys.mba.framework.common.interfaces.IMbaResponse;
import com.infosys.mba.framework.common.logging.LogManager;
import com.infosys.mba.framework.common.logging.MBALogEnzineWrapper;
import com.infosys.mba.framework.controller.MbaServletRequest;
import com.infosys.mba.framework.controller.MbaServletResponse;
import com.infosys.mba.framework.controller.ResponsePage;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.mba.utils.UTF8Writer;
import com.inm.mba.framework.sms.SMSControllerHelper;
import com.inm.mba.framework.sms.SMSMessageTerminal;
import com.inm.mba.framework.sms.SMSServletController;
import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.util.Properties;
import java.util.StringTokenizer;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.log4j.Logger;

public class SMSServletController extends HttpServlet {
  SMSControllerHelper authHelper = null;
  
  private static final long serialVersionUID = 1L;
  
  private Properties smsAggregatorConfig = new Properties();
  
  private static Logger SMSlogger = Logger.getLogger(SMSServletController.class.getName());
  
  public void init() throws ServletException {
    try {
      this.authHelper = new SMSControllerHelper("SMSApplication.properties");
    } catch (Exception exception) {
      exception.printStackTrace();
      SMSlogger.debug("Error while loading SMSControllerHelper :" + exception.getMessage());
      throw new ServletException("Error while loading SMSControllerHelper :" + exception.getMessage());
    } 
  }
  
  public void doGet(HttpServletRequest paramHttpServletRequest, HttpServletResponse paramHttpServletResponse) throws ServletException, IOException {
    SMSlogger.debug("New request from aggregator");
    processRequest(paramHttpServletRequest, paramHttpServletResponse);
  }
  
  public void doPost(HttpServletRequest paramHttpServletRequest, HttpServletResponse paramHttpServletResponse) throws ServletException, IOException {
    processRequest(paramHttpServletRequest, paramHttpServletResponse);
  }
  
  private void processRequest(HttpServletRequest paramHttpServletRequest, HttpServletResponse paramHttpServletResponse) throws ServletException, IOException {
    Properties properties = this.authHelper.multiFileLoad;
    ResponsePage responsePage = null;
    MbaServletRequest mbaServletRequest = null;
    MbaServletResponse mbaServletResponse = null;
    String str = null;
    try {
      MBALogEnzineWrapper.tlBankID.set(paramHttpServletRequest.getParameter("INM_BANK_ID"));
      String str1 = paramHttpServletRequest.getParameter("__EVENT_ID__");
      String str2 = paramHttpServletRequest.getParameter("CHANNEL_ID");
      SMSlogger.debug("SMSServletController :: processRequest getEventID - " + str1);
      if (str1 == null)
        paramHttpServletRequest.setAttribute("__EVENT_ID__", "SMS_EVENT"); 
      paramHttpServletRequest.setAttribute("CHANNEL_ID", str2);
      mbaServletRequest = new MbaServletRequest(paramHttpServletRequest, true);
      mbaServletResponse = new MbaServletResponse(paramHttpServletResponse);
      String str3 = "en";
      String str4 = "001";
      for (Object str7 : mbaServletRequest.getParameterMap().keySet()) {
        String str8 = mbaServletRequest.getParameter(str7.toString());
        if ("SMStext".equalsIgnoreCase(str7.toString())) {
          String[] arrayOfString = str8.split("\\ ");
          StringBuffer stringBuffer = new StringBuffer();
          if (arrayOfString.length >= 2) {
            String str9 = (String)properties.get(arrayOfString[1]);
            if (str9 != null && !"".equalsIgnoreCase(str9)) {
              String[] arrayOfString1 = str9.split("\\|");
              str3 = arrayOfString1[1];
              str4 = arrayOfString1[2];
              for (byte b1 = 0; b1 < arrayOfString.length; b1++) {
                if (b1 == 1) {
                  stringBuffer.append(arrayOfString1[0]);
                } else {
                  stringBuffer.append(arrayOfString[b1]);
                } 
                stringBuffer.append(" ");
              } 
              mbaServletRequest.addParameter(str7.toString(), stringBuffer.toString());
            } 
          } 
        } 
      } 
      mbaServletRequest.addParameter("MULTI_LANG_ID", str4);
      mbaServletRequest.addParameter("MULTI_LANG_LOCALE", str3);
      String str5 = FilePropertyManager.getProperty("SMS_NAMEVALUE", "SMSApplication.properties");
      StringTokenizer stringTokenizer = new StringTokenizer(str5, "|");
      int i = stringTokenizer.countTokens();
      for (byte b = 0; b < i; b++) {
        String str7 = paramHttpServletRequest.getParameter(stringTokenizer.nextToken());
        if (str7 != null) {
          str = str7;
          break;
        } 
      } 
      this.smsAggregatorConfig = (Properties)this.authHelper.smsProperyMap.get(str);
      responsePage = this.authHelper.processRequest((IMbaRequest)mbaServletRequest, (IMbaResponse)mbaServletResponse, str);
      String str6 = this.smsAggregatorConfig.getProperty("SMS_DEPLOYMENT_MODE");
      if (str2 != null && str2.equalsIgnoreCase("U")) {
        String str7 = this.smsAggregatorConfig.getProperty("SMS_STRING_TOUSSDSERVER");
        PrintWriter printWriter = paramHttpServletResponse.getWriter();
        str7 = str7.replaceAll("%RESPONSE%", responsePage.getResponseXML());
        printWriter.println(str7);
        printWriter.flush();
        printWriter.close();
      } else if ("DEFERRED".equalsIgnoreCase(str6)) {
        SMSMessageTerminal.sendMessage(responsePage, (IMbaRequest)mbaServletRequest, (IMbaResponse)mbaServletResponse, this.authHelper, str);
        PrintWriter printWriter = paramHttpServletResponse.getWriter();
        printWriter.println(responsePage.getResponseXML());
        printWriter.flush();
        printWriter.close();
      } else {
        PrintWriter printWriter = paramHttpServletResponse.getWriter();
        printWriter.println(responsePage.getResponseXML());
        printWriter.flush();
        printWriter.close();
      } 
    } catch (BusinessException businessException) {
      String str1 = businessException.getAdditionalMessage();
      SMSMessageTerminal.sendErrorMessage(str1, (IMbaRequest)mbaServletRequest, (IMbaResponse)mbaServletResponse, this.authHelper, str);
      showFatalScreen(paramHttpServletRequest, paramHttpServletResponse, str1);
    } catch (FatalException fatalException) {
      String str1 = fatalException.getAdditionalMessage();
      SMSMessageTerminal.sendErrorMessage(str1, (IMbaRequest)mbaServletRequest, (IMbaResponse)mbaServletResponse, this.authHelper, str);
      showFatalScreen(paramHttpServletRequest, paramHttpServletResponse, str1);
    } catch (Throwable throwable) {
      throwable.printStackTrace();
      paramHttpServletRequest.setAttribute("FATAL_EXCEPTION_OBJECT", throwable);
      SMSlogger.debug("SMSServletController :: Exception Caught - " + throwable);
    } finally {
      HttpSession httpSession = paramHttpServletRequest.getSession(false);
      if (httpSession != null)
        httpSession.invalidate(); 
    } 
  }
  
  public static String encode(String paramString) {
    return paramString;
  }
  
  private void showFatalScreen(HttpServletRequest paramHttpServletRequest, HttpServletResponse paramHttpServletResponse, String paramString) {
    try {
      if (paramHttpServletRequest.getParameter("CHANNEL_ID") != null && paramHttpServletRequest.getParameter("CHANNEL_ID").equalsIgnoreCase("U")) {
        String str = this.smsAggregatorConfig.getProperty("SMS_USSD_FATALERROR");
        str = str.replaceAll("%RESPONSE%", paramString);
        UTF8Writer.writeHttpOutputStream((OutputStream)paramHttpServletResponse.getOutputStream(), str);
      } else {
        paramString = this.smsAggregatorConfig.getProperty("SERVER_ERROR");
        UTF8Writer.writeHttpOutputStream((OutputStream)paramHttpServletResponse.getOutputStream(), paramString);
      } 
    } catch (Exception exception) {
      LogManager.logError(null, exception);
    } 
  }
}
