package com.inm.mba.framework.ussd.util;

import com.inm.mba.framework.ussd.Page;
import com.inm.mba.framework.ussd.util.SessionInfo;
import java.io.Serializable;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashMap;

public class SessionInfo implements Serializable {
  private static final long serialVersionUID = 1L;
  
  private String sMobileNo = null;
  
  private HashMap<String, String> hmUserOptions = new HashMap<>();
  
  private HashMap<String, String> hmServiceParams = new HashMap<>();
  
  private String sSessionId = null;
  
  private boolean isAuthenticated = false;
  
  private Timestamp tmCreationTime = null;
  
  private int iRecordsPerPage = 0;
  
  private boolean bServiceError = false;
  
  private String sFormId = null;
  
  private String sEbankingSessionId = null;
  
  private String sUDF = null;
  
  private String sLoginSession = null;
  
  private String sNetworkId = null;
  
  private int iCurrentScreenId = -1;
  
  private boolean isValidSession = false;
  
  private int iCurrentPageNumber = 0;
  
  private Timestamp tmRModTime;
  
  private String sFreeText1 = null;
  
  private String sFreeText2 = null;
  
  private String sFreeText3 = null;
  
  private String sUserDateFormat = null;
  
  private ArrayList<Page> pages = new ArrayList<>();
  
  public HashMap<Object, Object> hmCache = new HashMap<>();
  
  private String individualId = null;
  
  private String langId = null;
  
  private String bankId = null;
  
  public String getActualUserId() {
	return actualUserId;
}

public void setActualUserId(String actualUserId) {
	this.actualUserId = actualUserId;
}

public String getActualUssdPin() {
	return actualUssdPin;
}

public void setActualUssdPin(String actualUssdPin) {
	this.actualUssdPin = actualUssdPin;
}

private String actualUserId = null;
  
  private String actualUssdPin = null;
  
  public String getMobileNo() {
    return this.sMobileNo;
  }
  
  public void setMobileNo(String paramString) {
    this.sMobileNo = paramString;
  }
  
  public HashMap<String, String> getUserOptions() {
    return this.hmUserOptions;
  }
  
  public void setUserOptions(HashMap<String, String> paramHashMap) {
    this.hmUserOptions = paramHashMap;
  }
  
  public HashMap<String, String> getServiceParams() {
    return this.hmServiceParams;
  }
  
  public void setServiceParams(HashMap<String, String> paramHashMap) {
    this.hmServiceParams = paramHashMap;
  }
  
  public String getSessionId() {
    return this.sSessionId;
  }
  
  public void setSessionId(String paramString) {
    this.sSessionId = paramString;
  }
  
  public boolean isAuthenticated() {
    return this.isAuthenticated;
  }
  
  public void setAuthenticated(boolean paramBoolean) {
    this.isAuthenticated = paramBoolean;
  }
  
  public Timestamp getCreationTime() {
    return this.tmCreationTime;
  }
  
  public void setCreationTime(Timestamp paramTimestamp) {
    this.tmCreationTime = paramTimestamp;
  }
  
  public int getRecordsPerPage() {
    return this.iRecordsPerPage;
  }
  
  public void setRecordsPerPage(int paramInt) {
    this.iRecordsPerPage = paramInt;
  }
  
  public boolean isServiceError() {
    return this.bServiceError;
  }
  
  public void setServiceError(boolean paramBoolean) {
    this.bServiceError = paramBoolean;
  }
  
  public String getFormId() {
    return this.sFormId;
  }
  
  public void setFormId(String paramString) {
    this.sFormId = paramString;
  }
  
  public String getEbankingSessionId() {
    return this.sEbankingSessionId;
  }
  
  public void setEbankingSessionId(String paramString) {
    this.sEbankingSessionId = paramString;
  }
  
  public String getUDF() {
    return this.sUDF;
  }
  
  public void setUDF(String paramString) {
    this.sUDF = paramString;
  }
  
  public String getLoginSession() {
    return this.sLoginSession;
  }
  
  public void setLoginSession(String paramString) {
    this.sLoginSession = paramString;
  }
  
  public String getNetworkId() {
    return this.sNetworkId;
  }
  
  public void setNetworkId(String paramString) {
    this.sNetworkId = paramString;
  }
  
  public int getCurrentScreenId() {
    return this.iCurrentScreenId;
  }
  
  public void setCurrentScreenId(int paramInt) {
    this.iCurrentScreenId = paramInt;
  }
  
  public boolean isValidSession() {
    return this.isValidSession;
  }
  
  public void setValidSession(boolean paramBoolean) {
    this.isValidSession = paramBoolean;
  }
  
  public Timestamp getRModTime() {
    return this.tmRModTime;
  }
  
  public void setRModTime(Timestamp paramTimestamp) {
    this.tmRModTime = paramTimestamp;
  }
  
  public String getFreeText1() {
    return this.sFreeText1;
  }
  
  public void setFreeText1(String paramString) {
    this.sFreeText1 = paramString;
  }
  
  public String getFreeText2() {
    return this.sFreeText2;
  }
  
  public void setFreeText2(String paramString) {
    this.sFreeText2 = paramString;
  }
  
  public String getFreeText3() {
    return this.sFreeText3;
  }
  
  public void setFreeText3(String paramString) {
    this.sFreeText3 = paramString;
  }
  
  public int getCurrentPageNumber() {
    return this.iCurrentPageNumber;
  }
  
  public void setCurrentPageNumber(int paramInt) {
    this.iCurrentPageNumber = paramInt;
  }
  
  public String getIndividualId() {
    return this.individualId;
  }
  
  public void setIndividualId(String paramString) {
    this.individualId = paramString;
  }
  
  public void clearPages() {
    this.pages.clear();
    this.iCurrentPageNumber = 0;
  }
  
  public void addPage(Page paramPage) {
    this.pages.add(paramPage);
  }
  
  public ArrayList<Page> getPages() {
    return this.pages;
  }
  
  public void setPages(ArrayList<Page> paramArrayList) {
    this.pages = paramArrayList;
  }
  
  public void SetCache(HashMap<Object, Object> paramHashMap) {
    this.hmCache = paramHashMap;
  }
  
  public HashMap<Object, Object> GetCache() {
    return this.hmCache;
  }
  
  public void setUserDateFormat(String paramString) {
    this.sUserDateFormat = paramString;
  }
  
  public String getUserDateFormat() {
    return this.sUserDateFormat;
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
}
