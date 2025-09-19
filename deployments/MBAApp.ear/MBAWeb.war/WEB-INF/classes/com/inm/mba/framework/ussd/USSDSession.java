package com.inm.mba.framework.ussd;

import com.inm.mba.framework.ussd.Page;
import com.inm.mba.framework.ussd.Screen;
import com.inm.mba.framework.ussd.USSDSession;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import javax.servlet.http.HttpServletRequest;
import org.apache.log4j.Logger;

public class USSDSession implements Serializable {
  private static final long serialVersionUID = 1L;
  
  private static Logger logger = Logger.getLogger(USSDSession.class.getName());
  
  private int currentScreenId;
  
  private String mobileNo;
  
  private HashMap<String, String> userOptions;
  
  private HashMap<String, String> serviceParameters = new HashMap<>();
  
  private String sessionId;
  
  private boolean isAuthenticated = false;
  
  private int noOfRetries;
  
  private Date creationTime;
  
  private int recordsPerPage;
  
  private boolean serviceError = false;
  
  private String formId;
  
  private String ebankingSessionId;
  
  private String userDateFormat;
  
  private String ussdPin;
  
  private String individualId;
  
  private String langId;
  
  private String bankId;
  
  private String imsi;
  
  private String generateNewPin;
  
  private HashMap<Integer, Screen> screenMap;
  
  private ArrayList<Page> pages = new ArrayList<>();
  
  private int currentPageNumber;
  
  private String actualUserID;
  
  private String actualUssdPIN;
  
  public HashMap<String, String> getServiceParameters() {
    return this.serviceParameters;
  }
  
  public void clearPages() {
    this.pages.clear();
    this.currentPageNumber = 0;
  }
  
  public void addPage(Page paramPage) {
    this.pages.add(paramPage);
  }
  
  public void clearServiceParameters() {
    this.serviceParameters.clear();
  }
  
  public int getMaxPageNumber() {
    return this.pages.size() - 1;
  }
  
  public boolean isServiceError() {
    return this.serviceError;
  }
  
  public void setServiceError(boolean paramBoolean) {
    this.serviceError = paramBoolean;
  }
  
  public Page getUserRequestedPage(String paramString) {
    int i = paramString.equals(Screen.nextPageOption) ? (this.currentPageNumber + 1) : (this.currentPageNumber - 1);
    logger.debug("In getUserRequestedPage method of USSDSession class, nextPageNumber = " + i);
    if (i < 0 || i >= this.pages.size() || this.pages.size() == 1)
      return null; 
    this.currentPageNumber = i;
    Page page = this.pages.get(i);
    setUserOptions(page.getUserOptions());
    return this.pages.get(i);
  }
  
  public void setPages(ArrayList<Page> paramArrayList) {
    this.pages = paramArrayList;
  }
  
  public ArrayList<Page> getPages() {
    return this.pages;
  }
  
  public int getCurrentPageNumber() {
    return this.currentPageNumber;
  }
  
  public void setCurrentPageNumber(int paramInt) {
    this.currentPageNumber = paramInt;
  }
  
  public Page getPageAtIndex(int paramInt) {
    return this.pages.get(paramInt);
  }
  
  public void addServiceParameter(String paramString1, String paramString2) {
    this.serviceParameters.put(paramString1, paramString2);
  }
  
  public HashMap<String, String> getUserOptions() {
    return this.userOptions;
  }
  
  public void setUserOptions(HashMap<String, String> paramHashMap) {
    this.userOptions = paramHashMap;
  }
  
  public int getCurrentScreenId() {
    return this.currentScreenId;
  }
  
  public void setCurrentScreenId(int paramInt) {
    this.currentScreenId = paramInt;
  }
  
  public HashMap<Integer, Screen> getScreenMap() {
    return this.screenMap;
  }
  
  public void setScreenMap(HashMap<Integer, Screen> paramHashMap) {
    this.screenMap = paramHashMap;
  }
  
  public String getMobileNo() {
    return this.mobileNo;
  }
  
  public void setMobileNo(String paramString) {
    this.mobileNo = paramString;
  }
  
  public String getSessionId() {
    return this.sessionId;
  }
  
  public void setSessionId(String paramString) {
    this.sessionId = paramString;
  }
  
  public boolean getIsAuthenticated() {
    return this.isAuthenticated;
  }
  
  public void setIsAuthenticated(boolean paramBoolean) {
    this.isAuthenticated = paramBoolean;
  }
  
  public boolean isAuthenticatedSession() {
    return (this.isAuthenticated == true);
  }
  
  public int getNoOfRetries() {
    return this.noOfRetries;
  }
  
  public void setNoOfRetries(int paramInt) {
    this.noOfRetries = paramInt;
  }
  
  public void setCreationTime(Date paramDate) {
    this.creationTime = paramDate;
  }
  
  public Date getCreationTime() {
    return this.creationTime;
  }
  
  public int getRecordsPerPage() {
    return this.recordsPerPage;
  }
  
  public void setRecordsPerPage(int paramInt) {
    this.recordsPerPage = paramInt;
  }
  
  public String getFormId() {
    return this.formId;
  }
  
  public void setFormId(String paramString) {
//    this.formId = paramString;
	  this.formId = "1234";
  }
  
  public String getEbankingSessionId() {
    return this.ebankingSessionId;
  }
  
  public void setEbankingSessionId(String paramString) {
//    this.ebankingSessionId = paramString;
	  this.ebankingSessionId = "DUMMY";
  }
  
  public String getUserDateFormat() {
    return this.userDateFormat;
  }
  
  public void setUserDateFormat(String paramString) {
    this.userDateFormat = paramString;
  }
  
  public String getUSSDPin() {
    return this.ussdPin;
  }
  
  public void setUSSDPin(String paramString) {
    this.ussdPin = paramString;
  }
  
  public String getIndividualId() {
    return this.individualId;
  }
  
  public void setIndividualId(String paramString) {
    this.individualId = paramString;
  }
  
  public String getLangId() {
    return this.langId;
  }
  
  public void setLangId(String paramString) {
    this.langId = paramString;
  }
  
  public String getBankId() {
    return this.bankId;
  }
  
  public void setBankId(String paramString) {
    this.bankId = paramString;
  }
  
  public String getIMSI() {
    return this.imsi;
  }
  
  public void setIMSI(String paramString) {
    this.imsi = paramString;
  }
  
  public String getGenerateNewPin() {
    return this.generateNewPin;
  }
  
  public void setGenerateNewPin(String paramString) {
    this.generateNewPin = paramString;
  }
  
  public USSDSession(HttpServletRequest paramHttpServletRequest, HashMap<Integer, Screen> paramHashMap) {
    this.screenMap = paramHashMap;
    this.currentScreenId = 1;
    this.noOfRetries = 0;
    setMobileNo(paramHttpServletRequest.getParameter("source"));
    setSessionId(paramHttpServletRequest.getParameter("sessionId"));
    setBankId(paramHttpServletRequest.getParameter("bankId"));
    setIMSI(paramHttpServletRequest.getParameter("imsi"));
    setGenerateNewPin(paramHttpServletRequest.getParameter("gennewpin"));
    setActualUserID(paramHttpServletRequest.getParameter("actualUserId"));
    setActualUserID(paramHttpServletRequest.getParameter("actualUssdPin"));
    String str = paramHttpServletRequest.getParameter("text");
    if (str != null && !str.equals(""))
      setUSSDPin(str); 
  }

public String getActualUserID() {
	return actualUserID;
}

public void setActualUserID(String actualUserID) {
	this.actualUserID = actualUserID;
}

public String getActualUssdPIN() {
	return actualUssdPIN;
}

public void setActualUssdPIN(String actualUssdPIN) {
	this.actualUssdPIN = actualUssdPIN;
}
}
