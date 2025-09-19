package com.inm.mba.framework.ussd;

import com.inm.mba.framework.ussd.InvalidInputException;
import com.inm.mba.framework.ussd.Page;
import com.inm.mba.framework.ussd.Receivable;
import com.inm.mba.framework.ussd.ResponseHandler;
import com.inm.mba.framework.ussd.Screen;
import com.inm.mba.framework.ussd.Service;
import com.inm.mba.framework.ussd.USSDSession;
import java.util.HashMap;
import org.apache.log4j.Logger;

public class Screen {
  private String successText;
  
  private int prevScreenId;
  
  private int screenId;
  
  private Receivable receivable;
  
  private Service[] services;
  
  private HashMap<String, Integer> actions = new HashMap<>();
  
  private HashMap<String, String> userOptions = new HashMap<>();
  
  private static HashMap<String, Integer> commonActions;
  
  public static String mainMenu;
  
  public static String nextPageOption;
  
  public static String previousPageOption;
  
  private boolean endOfUsecase = false;
  
  private String errorText;
  
  private int recordsPerPage;
  
  private static Logger logger = Logger.getLogger(Screen.class.getName());
  
  public int getResponsePerPage() {
    return this.recordsPerPage;
  }
  
  public void setResponsePerPage(int paramInt) {
    this.recordsPerPage = paramInt;
  }
  
  public static void setCommonActions(HashMap<String, Integer> paramHashMap) {
    commonActions = paramHashMap;
  }
  
  public HashMap<String, Integer> getActions() {
    return this.actions;
  }
  
  public void setActions(HashMap<String, Integer> paramHashMap) {
    this.actions = paramHashMap;
  }
  
  public HashMap<String, String> getUserOptions() {
    return this.userOptions;
  }
  
  public void setUserOptions(HashMap<String, String> paramHashMap) {
    this.userOptions = paramHashMap;
  }
  
  public int getScreenId() {
    return this.screenId;
  }
  
  public void setScreenId(int paramInt) {
    this.screenId = paramInt;
  }
  
  public String getText() {
    return this.successText;
  }
  
  public void setText(String paramString) {
    this.successText = paramString;
  }
  
  public int getPrevScreenId() {
    return this.prevScreenId;
  }
  
  public void setPrevScreenId(int paramInt) {
    this.prevScreenId = paramInt;
  }
  
  public Screen(int paramInt1, int paramInt2, String paramString1, String paramString2, Receivable paramReceivable, Service[] paramArrayOfService, HashMap<String, Integer> paramHashMap, HashMap<String, String> paramHashMap1, Boolean paramBoolean, int paramInt3) {
    this.screenId = paramInt1;
    this.prevScreenId = paramInt2;
    this.successText = paramString1;
    this.errorText = paramString2;
    this.actions = paramHashMap;
    this.userOptions = paramHashMap1;
    this.receivable = paramReceivable;
    this.services = paramArrayOfService;
    this.endOfUsecase = paramBoolean.booleanValue();
    this.recordsPerPage = paramInt3;
  }
  
  public String process(USSDSession paramUSSDSession, String paramString) {
    ResponseHandler responseHandler = new ResponseHandler();
    paramUSSDSession.clearPages();
    paramUSSDSession.setRecordsPerPage(this.recordsPerPage);
    if (this.services.length == 0) {
      responseHandler.handleStaticResponse(paramUSSDSession, this.successText);
      paramUSSDSession.getPageAtIndex(0).setUserOptions(this.userOptions);
    } else {
      for (Service service : this.services) {
        if (!service.invoke(paramUSSDSession, this.errorText, paramString).booleanValue()) {
          if (this.screenId != paramUSSDSession.getCurrentScreenId()) {
            logger.debug("In Screen. Added If clause for Conditional error flow in service action map");
            if (conditionalFlow(paramUSSDSession.getCurrentScreenId(), service.getServiceActionMap()) == true) {
              Screen screen = null;
              HashMap hashMap = paramUSSDSession.getScreenMap();
              screen = (Screen)hashMap.get(Integer.valueOf(paramUSSDSession.getCurrentScreenId()));
              screen.process(paramUSSDSession, paramString);
            } 
          } 
          break;
        } 
      } 
    } 
    if (this.endOfUsecase == true)
      paramUSSDSession.clearServiceParameters(); 
    Page page = paramUSSDSession.getPageAtIndex(0);
    paramUSSDSession.setUserOptions(page.getUserOptions());
    return page.getText();
  }
  
  private boolean conditionalFlow(int paramInt, HashMap<String, Integer> paramHashMap) {
    return paramHashMap.values().contains(Integer.valueOf(paramInt));
  }
  
  private boolean isValidInput(USSDSession paramUSSDSession, String paramString) {
    boolean bool = true;
    logger.debug("In is valid input method of Screen class");
    if ("index".equals(this.receivable.getType())) {
      if (paramUSSDSession.isServiceError() == true)
        bool = false; 
      if (this.actions.get("pass") != null && !paramUSSDSession.isServiceError()) {
        Page page = paramUSSDSession.getPageAtIndex(paramUSSDSession.getCurrentPageNumber());
        HashMap hashMap = page.getUserOptions();
        if (hashMap.get(paramString) == null)
          bool = false; 
      } else if (this.actions.get(paramString) == null) {
        bool = false;
      } 
    } else if (paramString == null || paramString.length() == 0 || !paramString.matches(this.receivable.getValidatePattern())) {
      bool = false;
    } 
    return bool;
  }
  
  public boolean extractReceivable(USSDSession paramUSSDSession, String paramString) {
    logger.debug("In extract receivable method of screem class");
    String str = null;
    boolean bool = false;
    HashMap<String, String> hashMap = null;
    bool = !isValidInput(paramUSSDSession, paramString) ? true : false;
    if (bool)
      return true; 
    if (this.receivable.getType().equals("index")) {
      try {
        Page page = paramUSSDSession.getPageAtIndex(paramUSSDSession.getCurrentPageNumber());
        hashMap = page.getUserOptions();
        logger.debug("In extract receivable method of screen class, receivable type = Index");
      } catch (IndexOutOfBoundsException indexOutOfBoundsException) {
        hashMap = this.userOptions;
      } 
      try {
        str = hashMap.get(paramString);
      } catch (NullPointerException nullPointerException) {}
    } else if (this.receivable.getReceivableName().equals("PIN")) {
      paramUSSDSession.setUSSDPin(paramString);
      str = paramString;
    } else {
      logger.debug("In extract receivable method of screen class, receivable type = Value");
      str = paramString;
    } 
    paramUSSDSession.addServiceParameter(this.receivable.getReceivableName(), str);
    return false;
  }
  
  public Integer getScreenIdIfCommonAction(String paramString, USSDSession paramUSSDSession) throws InvalidInputException {
    logger.debug("In getScreenIdIfCommonAction method of screen class");
    if (this.receivable.getType().equals("value"))
      return null; 
    int i = paramUSSDSession.getCurrentPageNumber();
    int j = paramUSSDSession.getMaxPageNumber();
    if (paramString.equals(previousPageOption)) {
      if (i == 0)
        throw new InvalidInputException(); 
    } else if (paramString.equals(nextPageOption) && i == j) {
      throw new InvalidInputException();
    } 
    if (paramString.equals(nextPageOption) || paramString.equals(previousPageOption))
      return Integer.valueOf(paramUSSDSession.getCurrentScreenId()); 
    logger.debug("In getScreenIdIfCommonAction method of screen class");
    Integer integer = commonActions.get(paramString);
    logger.debug("In getScreenIdIfCommonAction method of screen class, Common Action Screen Id = " + integer);
    return integer;
  }
  
  public Integer getNextScreenId(String paramString) {
    Integer integer = this.actions.get(paramString);
    logger.debug("In getNextScreenId method of screen class");
    if (integer == null)
      integer = this.actions.get("pass"); 
    return integer;
  }
  
  public String getErrorText(USSDSession paramUSSDSession) {
    ResponseHandler responseHandler = new ResponseHandler();
    String str = responseHandler.insertErrorResponse(paramUSSDSession);
    logger.debug("In geterrorText method of screen class, text = " + str);
    return str;
  }
}
