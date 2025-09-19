package com.inm.mba.framework.ussd;

import com.infosys.bankaway.common.fi.ci.ons.cistruct.PaymentSysDtlModOutput;
import com.infosys.mbanking.common.MBankingConstants;
import com.inm.mba.framework.ussd.InvalidInputException;
import com.inm.mba.framework.ussd.InvalidSessionException;
import com.inm.mba.framework.ussd.Page;
import com.inm.mba.framework.ussd.ResponseHandler;
import com.inm.mba.framework.ussd.Screen;
import com.inm.mba.framework.ussd.ScreenMapLoader;
import com.inm.mba.framework.ussd.Service;
import com.inm.mba.framework.ussd.SessionCleanupTask;
import com.inm.mba.framework.ussd.USSDServletController;
import com.inm.mba.framework.ussd.USSDSession;
import com.inm.mba.framework.ussd.util.ApplicationConstants;
import com.inm.mba.framework.ussd.util.Session;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Date;
import java.util.HashMap;
import java.util.Properties;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.ConcurrentHashMap;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.apache.log4j.Logger;

public class USSDServletController extends HttpServlet {
  private static final long serialVersionUID = 1L;
  
  private ConcurrentHashMap<String, USSDSession> sessionMap = new ConcurrentHashMap<>();
  
  private Integer cleanupFrequency = Integer.valueOf(0);
  
  private HashMap<Integer, Screen> screenMap = new HashMap<>();
  
  private HashMap<Integer, Screen> screenMapTZEn = new HashMap<>();
  
  private HashMap<Integer, Screen> screenMapTZSw = new HashMap<>();
  
  private HashMap<Integer, Screen> screenMapKEEn = new HashMap<>();
  
  private HashMap<Integer, Screen> screenMapRWEn = new HashMap<>();
  
  private HashMap<Integer, Screen> screenMapRWFr = new HashMap<>();
  
  private HashMap<Integer, Screen> screenMapUGEn = new HashMap<>();
  
  private static Logger logger = Logger.getLogger(USSDServletController.class.getName());
  
  private static String authenticationType = null;
  
  public void init(ServletConfig paramServletConfig) throws ServletException {
    try {
      Service.initialize();
      ScreenMapLoader screenMapLoader = new ScreenMapLoader();
//      this.screenMapTZEn = screenMapLoader.loadScreenMap("TZ", "EN");
//      this.screenMapTZSw = screenMapLoader.loadScreenMap("TZ", "SW");
//      this.screenMapKEEn = screenMapLoader.loadScreenMap("KE", "EN");
//      this.screenMapRWEn = screenMapLoader.loadScreenMap("RW", "EN");
//      this.screenMapRWFr = screenMapLoader.loadScreenMap("RW", "KR");
      this.screenMapUGEn = screenMapLoader.loadScreenMap("RW", "EN");
      Timer timer = new Timer();
      Properties properties = new Properties();
      String str1 = System.getProperty("MBANK_SYS_PATH");
      String str2 = str1 + MBankingConstants.fileSeparator + "USSD.properties";
      try {
        properties.load(new FileInputStream(str2));
      } catch (FileNotFoundException fileNotFoundException) {
        fileNotFoundException.printStackTrace();
        throw new ServletException(fileNotFoundException.getMessage());
      } catch (IOException iOException) {
        iOException.printStackTrace();
        throw new ServletException(iOException.getMessage());
      } 
      this.cleanupFrequency = Integer.valueOf(Integer.parseInt(properties.getProperty("FREQUENCY")) * 60 * 1000);
      timer.schedule((TimerTask)new SessionCleanupTask(this.sessionMap), 1L, this.cleanupFrequency.intValue());
      authenticationType = properties.getProperty("AUTHENTICATION_PATTERN");
    } catch (Exception exception) {
      logger.debug("Unable to start the USSD Servlet. Error[" + exception.getMessage() + "]");
      exception.printStackTrace();
      throw new ServletException("Unable to start the USSD Servlet. Error[" + exception.getMessage() + "]");
    } 
  }
  
  protected void doGet(HttpServletRequest paramHttpServletRequest, HttpServletResponse paramHttpServletResponse) throws ServletException, IOException {
    process(paramHttpServletRequest, paramHttpServletResponse);
  }
  
  protected void doPost(HttpServletRequest paramHttpServletRequest, HttpServletResponse paramHttpServletResponse) throws ServletException, IOException {
    process(paramHttpServletRequest, paramHttpServletResponse);
  }
  
  protected void process(HttpServletRequest paramHttpServletRequest, HttpServletResponse paramHttpServletResponse) {
    int i = 0;
    USSDSession uSSDSession = null;
    String str1 = null;
    String str2 = null;
    String str3 = null;
    Integer integer = null;
    String str4 = null;
    try {
      str3 = paramHttpServletRequest.getParameter("bankId");
      if (str3.equalsIgnoreCase("TZ")) {
        this.screenMap = this.screenMapTZEn;
      } else if (str3.equalsIgnoreCase("KE")) {
        this.screenMap = this.screenMapKEEn;
      } else if (str3.equalsIgnoreCase("RW")) {
        this.screenMap = this.screenMapRWEn;
      } else {
    	  this.screenMap = this.screenMapUGEn;
      }
      System.out.println("::::::::::::::::::::" + paramHttpServletRequest.getRequestURL() + "::::::" + paramHttpServletRequest.getRequestURI() + "::::::" + paramHttpServletRequest.getQueryString());
      
      String mobile = paramHttpServletRequest.getParameter("source");
      if(mobile=="" || mobile == null) {
    	  throw new Exception("Could not get the mobile number from Aggregator");
      }
      
      String str5 = paramHttpServletRequest.getParameter("sessionId");
      str4 = paramHttpServletRequest.getServerName();
      if (str5 == "" || str5 == null)
        throw new Exception("Could not get the Session Id from Aggregator"); 
      Session session2 = new Session();
      uSSDSession = session2.searchForSession(paramHttpServletRequest, this.screenMap);
      if (uSSDSession == null) {
    	  System.out.println("paramhttpservletrequest from servlet " + paramHttpServletRequest.toString());
        uSSDSession = session2.createSession(paramHttpServletRequest, this.screenMap);
        i = uSSDSession.getCurrentScreenId();
        uSSDSession.setCreationTime(new Date());
      } else if (!authenticationType.equalsIgnoreCase("OTA") || uSSDSession.getCurrentScreenId() == 1 || uSSDSession.isAuthenticatedSession() != true) {
      
      } 
      uSSDSession.setSessionId(str5);
      String str6 = paramHttpServletRequest.getParameter("text");
      boolean bool = false;
      i = uSSDSession.getCurrentScreenId();
      Screen screen = this.screenMap.get(Integer.valueOf(i));
      Integer integer1 = screen.getScreenIdIfCommonAction(str6, uSSDSession);
      if (integer1 != null && integer1.intValue() == i) {
        try {
          Page page = uSSDSession.getUserRequestedPage(str6);
          str1 = page.getText();
        } catch (IndexOutOfBoundsException indexOutOfBoundsException) {
          ResponseHandler responseHandler = new ResponseHandler();
          str1 = responseHandler.insertErrorResponse(uSSDSession);
        } catch (NullPointerException nullPointerException) {
          ResponseHandler responseHandler = new ResponseHandler();
          str1 = responseHandler.insertErrorResponse(uSSDSession);
        } 
      } else {
        if (integer1 == null) {
          bool = screen.extractReceivable(uSSDSession, str6);
          integer1 = screen.getNextScreenId(str6);
        } 
        logger.debug("Next screen id is [" + integer1 + "]");
        if (!bool) {
          str2 = uSSDSession.getLangId();
          if (str3.equalsIgnoreCase("RW")) {
            if (null != str2 && str2.equalsIgnoreCase("KR")) {
              this.screenMap = this.screenMapRWFr;
              uSSDSession.setScreenMap(this.screenMap);
            } 
          } else if (str3.equalsIgnoreCase("TZ") && null != str2 && str2.equalsIgnoreCase("SW")) {
            this.screenMap = this.screenMapTZSw;
            uSSDSession.setScreenMap(this.screenMap);
          } 
          uSSDSession.setServiceError(false);
          uSSDSession.setCurrentScreenId(integer1.intValue());
          screen = this.screenMap.get(integer1);
          str1 = screen.process(uSSDSession, str4);
          uSSDSession.setBankId(str3);
          integer = integer1;
        } else {
          str1 = screen.getErrorText(uSSDSession);
        } 
      } 
    } catch (InvalidSessionException invalidSessionException) {
      String str = "Please authenticate to proceed.%0A";
      uSSDSession.setCurrentScreenId(1);
      ResponseHandler responseHandler = new ResponseHandler();
      str1 = responseHandler.insertErrorResponse(uSSDSession);
    } catch (InvalidInputException invalidInputException) {
      ResponseHandler responseHandler = new ResponseHandler();
      str1 = responseHandler.insertErrorResponse(uSSDSession);
    } catch (Exception exception) {
      logger.debug("Unknown error encountered. Exiting. Please contact technical support");
      exception.printStackTrace();
    } finally {
      Session session = new Session();
      try {
        session.refreshSession(uSSDSession, ApplicationConstants.TRUE);
      } catch (SQLException sQLException) {
        sQLException.printStackTrace();
      } 
    } 
    try {
      String str = uSSDSession.getLangId();
      if (null != str2 && null != str && !"".equalsIgnoreCase(str) && !str2.equalsIgnoreCase(str))
        if (str3.equalsIgnoreCase("RW")) {
          if (null != str && str.equalsIgnoreCase("KR")) {
            this.screenMap = this.screenMapRWFr;
          } else {
            this.screenMap = this.screenMapRWEn;
          } 
          Screen screen = this.screenMap.get(integer);
          str1 = screen.process(uSSDSession, str4);
        } else if (str3.equalsIgnoreCase("TZ")) {
          if (null != str && str.equalsIgnoreCase("SW")) {
            this.screenMap = this.screenMapTZSw;
          } else {
            this.screenMap = this.screenMapTZEn;
          } 
          Screen screen = this.screenMap.get(integer);
          str1 = screen.process(uSSDSession, str4);
        }  
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    logger.debug("Final response [" + str1 + "]");
    try {
      paramHttpServletResponse.getWriter().write(str1);
      paramHttpServletResponse.flushBuffer();
    } catch (IOException iOException) {
      iOException.printStackTrace();
    } 
  }
}
