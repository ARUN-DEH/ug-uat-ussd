package com.inm.mba.framework.sms;
import com.infosys.mba.framework.cachemanager.CacheManager;
import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.command.BaseCommand;
import com.infosys.mba.framework.command.MBABaseCommand;
import com.infosys.mba.framework.common.exception.BusinessException;
import com.infosys.mba.framework.common.exception.FatalException;
import com.infosys.mba.framework.common.exception.MBAException;
import com.infosys.mba.framework.common.interfaces.IMbaRequest;
import com.infosys.mba.framework.common.util.FieldUtil;
import com.infosys.mba.framework.commonweb.context.OpContext;
import com.infosys.mba.framework.controller.ControllerUtil;
import com.infosys.mba.framework.controller.MbaPropertyLoader;
import com.infosys.mba.framework.controller.ResponsePage;
import com.infosys.mba.framework.controller.StackManager;
import com.infosys.mba.framework.types.IMBAType;
import com.infosys.mba.framework.types.primitives.MBAUnboundString;
import com.infosys.mba.utils.FilePropertyManager;
import com.inm.mba.framework.sms.SMSCommandManager;
import java.util.StringTokenizer;
import org.apache.log4j.Logger;

public class SMSCommandManager {
  private static Logger SMSlogger = Logger.getLogger(SMSCommandManager.class.getName());
  
  StackManager stackMgr;
  
  public ResponsePage processCommand(IMbaRequest paramIMbaRequest) throws BusinessException {
    SMSlogger.debug("RichSMSCommandManager :: processCommand called");
    ResponsePage responsePage = new ResponsePage();
    CacheManager cacheManager = null;
    String str1 = null;
    String str2 = "";
    try {
      OpContext opContext = ControllerUtil.getContext(paramIMbaRequest);
      if (opContext == null)
        throw new FatalException(100014, "", ""); 
      String str = getRequestIdFromRequest(paramIMbaRequest);
      paramIMbaRequest.addParameter("page_name", str);
      paramIMbaRequest.addParameter("eventExecuted", "Default");
      SMSlogger.debug("RichSMSCommandManager :: processCommand richSmsRequestId - " + str);
      cacheManager = new CacheManager();
      cacheManager.init(paramIMbaRequest);
      cacheManager.setSessionData("__EVENT_ID__", "SMS_EVENT");
      cacheManager.setSessionData("__MBA_CONTEXT__", opContext);
      cacheManager.getSession().setAttribute("MBLocale", paramIMbaRequest.getParameter("MULTI_LANG_LOCALE"));
      cacheManager.getSession().setAttribute("BANK_ID", opContext.getContextData().get("BANK_ID").toString());
      opContext.setInContextData("LANGUAGE_ID", (IMBAType)new MBAUnboundString(paramIMbaRequest.getParameter("MULTI_LANG_ID")));
      if (paramIMbaRequest.getParameter("CHANNEL_ID") != null && paramIMbaRequest.getParameter("CHANNEL_ID").equals("U")) {
        cacheManager.setSessionData("USSD_FORM_ID", paramIMbaRequest.getParameter("FORM_ID"));
        cacheManager.setSessionData("EBANKING_SESSION_ID", paramIMbaRequest.getParameter("SESSION_ID"));
        cacheManager.setSessionData("USSD_STATE_MODE", paramIMbaRequest.getParameter("STATE_MODE"));
        cacheManager.setSessionData("USSD_PIN", paramIMbaRequest.getParameter("PIN"));
        cacheManager.setSessionData("USER_DATE_FORMAT", paramIMbaRequest.getParameter("DATE_FORMAT"));
        cacheManager.setSessionData("INDIVIDUAL_ID", paramIMbaRequest.getParameter("INDIVIDUAL_ID"));
        opContext.setInContextData("INM_LANG_ID", (IMBAType)new MBAUnboundString(paramIMbaRequest.getParameter("INM_LANG_ID")));
        cacheManager.setSessionData("actualUserId", paramIMbaRequest.getParameter("actualUserId"));
        cacheManager.setSessionData("actualUssdPin", paramIMbaRequest.getParameter("actualUssdPin"));
      } 
      str1 = getCommandId(str);
      StringTokenizer stringTokenizer = new StringTokenizer(str1, ",");
      while (stringTokenizer.hasMoreTokens()) {
        str2 = stringTokenizer.nextToken();
        cacheManager.put("__FORMSGROUP_ID__", str2);
        if (str2 != null) {
          executeCommand(str2, (ICacheManager)cacheManager);
          if (cacheManager.get("ERROR_MESSAGE") != null) {
            cacheManager.put("SMS_MESG", cacheManager.get("ERROR_MESSAGE").toString());
            responsePage.setResponseXML(cacheManager.get("SMS_MESG").toString());
            return responsePage;
          } 
        } 
      } 
      responsePage.setResponseXML(cacheManager.get("SMS_MESG").toString());
    } catch (BusinessException businessException) {
      SMSlogger.error("BusinessException RichSMSCommandManager :: processCommand - " + businessException.getMessage());
      throw new BusinessException(businessException.getErrorCode(), "", businessException.getAdditionalMessage());
    } 
    return responsePage;
  }
  
  private String getRequestIdFromRequest(IMbaRequest paramIMbaRequest) {
    return paramIMbaRequest.getParameter("SMS_REQUESTID");
  }
  
  public void executeCommand(String paramString, ICacheManager paramICacheManager) {
    Class<?> clazz = null;
    if (paramString == null)
      return; 
    try {
      String str = (String)MbaPropertyLoader.propertiesMap.get("DEPLOYMENT_MODE");
      if ("EJB".equalsIgnoreCase(str)) {
        MBABaseCommand mBABaseCommand = new MBABaseCommand();
        mBABaseCommand.execute(paramICacheManager);
      } else {
        clazz = Class.forName(paramString);
        BaseCommand baseCommand = (BaseCommand)clazz.newInstance();
        baseCommand.execute(paramICacheManager);
      } 
    } catch (ClassNotFoundException classNotFoundException) {
      throw new FatalException(10002, "", classNotFoundException.getMessage());
    } catch (IllegalAccessException illegalAccessException) {
      throw new FatalException(10002, "", illegalAccessException.getMessage());
    } catch (InstantiationException instantiationException) {
      throw new FatalException(10002, "", instantiationException.getMessage());
    } catch (MBAException mBAException) {
      throw new FatalException(10002, "", mBAException.getMessage());
    } 
  }
  
  private String getCommandId(String paramString) throws BusinessException {
    String str = null;
    try {
      str = FilePropertyManager.getProperty(paramString.trim(), "SMSMapping.properties");
    } catch (Exception exception) {
      if (FieldUtil.isNullOrBlank(str))
        throw new BusinessException(10003, "", "Dear Customer,This is not a valid SMS Banking keyword. Please refer to the list of SMS Banking keywords published by bank"); 
    } 
    return str;
  }
}
