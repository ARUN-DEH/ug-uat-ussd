package com.inm.mba.framework.ussd;

import com.infosys.mbanking.common.MBankingConstants;
import com.inm.mba.framework.ussd.Page;
import com.inm.mba.framework.ussd.ParseUtility;
import com.inm.mba.framework.ussd.ResponseHandler;
import com.inm.mba.framework.ussd.Screen;
import com.inm.mba.framework.ussd.USSDSession;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Properties;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

public class ResponseHandler {
  static Properties props = new Properties();
  
  static String xmlTemplate = null;
  
  void Init(String paramString1, String[] paramArrayOfString, String paramString2, String paramString3) throws Exception {
    String str1 = System.getProperty("MBANK_SYS_PATH");
    String str2 = str1 + MBankingConstants.fileSeparator + "USSD.properties";
    try {
      props.load(new FileInputStream(str2));
      xmlTemplate = props.getProperty("DEFAULT_XML_TEMPLATE");
    } catch (FileNotFoundException fileNotFoundException) {
      fileNotFoundException.printStackTrace();
    } catch (IOException iOException) {
      iOException.printStackTrace();
    } 
  }
  
  public Page handleResponse(USSDSession paramUSSDSession, String paramString) {
    String str1 = xmlTemplate;
    String str2 = paramUSSDSession.getMobileNo();
    String str3 = paramUSSDSession.getSessionId();
    str1 = str1.replace("$text$", paramString);
    str1 = str1.replace("$sessionId$", str3);
    str1 = str1.replace("$msisdn$", str2);
    return new Page(str1);
  }
  
  public void handleResponse(USSDSession paramUSSDSession, String paramString1, String paramString2) {
    String str1 = paramUSSDSession.getMobileNo();
    String str2 = paramUSSDSession.getSessionId();
    paramString2 = paramString2.replace("$text$", paramString1);
    paramString2 = paramString2.replace("$sessionId$", str2);
    paramString2 = paramString2.replace("$msisdn$", str1);
    Page page = new Page(paramString2);
  }
  
  String insertErrorResponse(USSDSession paramUSSDSession) {
    String str1 = null;
    String str2 = paramUSSDSession.getBankId();
    String str3 = paramUSSDSession.getLangId();
    String str4 = "";
    String str5 = "";
    if (str2 != null && str2.equalsIgnoreCase("TZ") && str3 != null && str3.equalsIgnoreCase("SW")) {
      str4 = "Chaguo Lako Sio Sahihi.";
      str5 = props.getProperty("ERROR_MESSAGE_160_TZ_SW");
    } else {
      str4 = "Invalid Value entered.Please try again.";
      str5 = props.getProperty("ERROR_MESSAGE_160");
    } 
    int i = Integer.parseInt(props.getProperty("FIRSTSCREEN_ID"));
    if (paramUSSDSession.getCurrentScreenId() == i) {
      Screen screen = (Screen)paramUSSDSession.getScreenMap().get(Integer.valueOf(paramUSSDSession.getCurrentScreenId()));
      str4 = str4 + screen.getText();
    } 
    try {
      str1 = paramUSSDSession.getPageAtIndex(paramUSSDSession.getCurrentPageNumber()).getText();
      int j = str1.indexOf("<string>") + 8;
      int k = str1.indexOf("</string>");
      String str6 = str1.substring(j, k);
      String str7 = str6.replaceFirst("Error:\\[.*\\]", "");
      if ((str4 + str7).length() > 160)
        str4 = str5; 
      str7 = str4 + str7;
      return str1.replace(str6, str7);
    } catch (IndexOutOfBoundsException indexOutOfBoundsException) {
      Page page = handleResponse(paramUSSDSession, str4);
      return page.getText();
    } 
  }
  
  public void handleStaticResponse(USSDSession paramUSSDSession, String paramString) {
    String str1 = xmlTemplate;
    String str2 = paramUSSDSession.getMobileNo();
    String str3 = paramUSSDSession.getSessionId();
    str1 = str1.replace("$text$", paramString);
    str1 = str1.replace("$sessionId$", str3);
    str1 = str1.replace("$msisdn$", str2);
    Page page = new Page(str1);
    paramUSSDSession.addPage(page);
  }
  
  public void handleErrorResponse(USSDSession paramUSSDSession, String paramString1, String paramString2, String paramString3, String paramString4) {}
  
  public void handleErrorResponse(USSDSession paramUSSDSession, String paramString1, String paramString2, String paramString3) {
    String str1 = paramUSSDSession.getMobileNo();
    String str2 = paramUSSDSession.getSessionId();
    paramString1 = paramString1 + paramString2;
    paramString3 = paramString3.replace("$text$", paramString1);
    paramString3 = paramString3.replace("$sessionId$", str2);
    paramString3 = paramString3.replace("$msisdn$", str1);
    if (paramString3.contains("50176/") || paramString3.contains("97000/") || paramString3.contains("14784/") || paramString3.contains("unsuccessful attempt(s). The maximum") || paramString3.contains("USSD mode is disabled"))
      paramString3 = paramString3.replace("<string>cont</string>", "<string>end</string>"); 
    Page page = new Page(paramString3);
    paramUSSDSession.addPage(page);
  }
  
  public String getResponseCode(String paramString) {
	  System.out.println("ResponseHandler: getResponseCode Param String: " + paramString);
    Document document = ParseUtility.getDocument(paramString);
    Object object = null;
    String str = "";
    try {
      NodeList nodeList = document.getElementsByTagName("ResponseCode");
      Element element = (Element)nodeList.item(0);
      if (element != null)
        str = element.getTextContent(); 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return str;
  }
  
  public String getResponseMessage(String paramString) {
	  System.out.println("ResponseHandler: getResponseCode Param String: " + paramString);
    Document document = ParseUtility.getDocument(paramString);
    Object object = null;
    String str = "";
    try {
      NodeList nodeList = document.getElementsByTagName("ResponseMsg");
      Element element = (Element)nodeList.item(0);
      if (element != null)
        str = element.getTextContent(); 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return str;
  }
  
  public String getFormId(String paramString) {
	  System.out.println("ResponseHandler: getFormId Param String: " + paramString);
    Document document = ParseUtility.getDocument(paramString);
    Object object = null;
    String str = "";
    try {
      NodeList nodeList = document.getElementsByTagName("FormId");
      Element element = (Element)nodeList.item(0);
      if (element != null)
        str = element.getTextContent(); 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return str;
  }
  
  public String getEbankingSessionId(String paramString) {
	  System.out.println("ResponseHandler: getEbankingSessionId Param String: " + paramString);
    Document document = ParseUtility.getDocument(paramString);
    Object object = null;
    String str = "";
    try {
      NodeList nodeList = document.getElementsByTagName("SessionId");
      Element element = (Element)nodeList.item(0);
      if (element != null)
        str = element.getTextContent(); 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return str;
  }
  
  public String getIndividualId(String paramString) {
	  System.out.println("ResponseHandler: getIndividualId Param String: " + paramString);
    Document document = ParseUtility.getDocument(paramString);
    String str = "";
    try {
      NodeList nodeList = document.getElementsByTagName("IndividualId");
      Element element = (Element)nodeList.item(0);
      if (element != null)
        str = element.getTextContent(); 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return str;
  }
  
  public String getLangId(String paramString) {
	  System.out.println("ResponseHandler: getLangId Param String: " + paramString);
    Document document = ParseUtility.getDocument(paramString);
    String str = "";
    try {
      NodeList nodeList = document.getElementsByTagName("Langid");
      Element element = (Element)nodeList.item(0);
      if (element != null)
        str = element.getTextContent(); 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return str;
  }

public String getActualUserId(String paramString) {
	System.out.println("ResponseHandler: getLangId Param String: " + paramString);
    Document document = ParseUtility.getDocument(paramString);
    String str = "";
    try {
      NodeList nodeList = document.getElementsByTagName("ActualUserId");
      Element element = (Element)nodeList.item(0);
      if (element != null)
        str = element.getTextContent(); 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return str;
}

public String getActualUssdPin(String paramString) {
	System.out.println("ResponseHandler: getLangId Param String: " + paramString);
    Document document = ParseUtility.getDocument(paramString);
    String str = "";
    try {
      NodeList nodeList = document.getElementsByTagName("ActualUssdPin");
      Element element = (Element)nodeList.item(0);
      if (element != null)
        str = element.getTextContent(); 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return str;
}
}
