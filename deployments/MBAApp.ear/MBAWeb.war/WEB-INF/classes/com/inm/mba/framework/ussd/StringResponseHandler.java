package com.inm.mba.framework.ussd;

import com.infosys.mbanking.util.MBankingUtility;
import com.inm.mba.framework.ussd.Page;
import com.inm.mba.framework.ussd.ParseUtility;
import com.inm.mba.framework.ussd.ResponseHandler;
import com.inm.mba.framework.ussd.Screen;
import com.inm.mba.framework.ussd.StringResponseHandler;
import com.inm.mba.framework.ussd.USSDSession;
import java.util.ArrayList;
import java.util.HashMap;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;
import org.apache.commons.lang.StringEscapeUtils;
import org.w3c.dom.Document;

public class StringResponseHandler extends ResponseHandler {
  String templateText = null;
  
  public USSDSession ussdSession;
  
  String[] maskableFields = null;
  
  String entityType = null;
  
  static String nextAndPrevious = "$NXT_NUM$.next$LINE_FEED$$PRV_NUM$.prev$LINE_FEED$$MAIN_MENU$.Main Menu";
  
  static String previous = "$PRV_NUM$.prev";
  
  static String next = "$NXT_NUM$.next$LINE_FEED$$MAIN_MENU$.Main Menu";
  
  static String lineFeed = null;
  
  String userOptionKey = null;
  
  public ArrayList<String> parseResponse(String paramString) {
    ArrayList<String> arrayList = new ArrayList();
    try {
      String str1 = null;
      XPath xPath = XPathFactory.newInstance().newXPath();
      XPathExpression xPathExpression = null;
      Document document = ParseUtility.getDocument(paramString);
      String str2 = "count(USSDResponse/ResponseMsg)";
      xPathExpression = xPath.compile(str2);
      str1 = xPathExpression.evaluate(document);
      int i = Integer.parseInt(str1.toString());
      for (byte b = 1; b <= i; b++) {
        str2 = "USSDResponse/ResponseMsg[" + b + "]";
        xPathExpression = xPath.compile(str2);
        str1 = xPathExpression.evaluate(document);
        arrayList.add(StringEscapeUtils.escapeXml(str1.toString()));
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return arrayList;
  }
  
  public String[] getParameterForService(HashMap<String, String> paramHashMap) {
    String str = paramHashMap.get("Parameters");
    return str.split(",");
  }
  
  private ArrayList<Page> formText(String paramString, ArrayList<String> paramArrayList) {
    StringBuffer stringBuffer1 = new StringBuffer(this.templateText);
    int i = paramArrayList.size();
    int j = this.ussdSession.getRecordsPerPage();
    ArrayList<Page> arrayList = new ArrayList();
    StringBuffer stringBuffer2 = new StringBuffer("");
    String str1 = null;
    String str2 = null;
    String str3 = null;
    String[] arrayOfString = stringBuffer1.toString().split("\\|\\|");
    str1 = arrayOfString[0];
    try {
      str2 = arrayOfString[1];
    } catch (ArrayIndexOutOfBoundsException arrayIndexOutOfBoundsException) {}
    try {
      str3 = arrayOfString[2];
    } catch (ArrayIndexOutOfBoundsException arrayIndexOutOfBoundsException) {
      str3 = "";
    } 
    stringBuffer2.append(str1);
    String str4 = null;
    String str5 = null;
    HashMap<String, String> hashMap = null;
    String str6 = null;
    byte b1 = 0;
    String str7 = null;
    Boolean bool = Boolean.valueOf(false);
    hashMap = new HashMap<>();
    byte b2 = 1;
    String str8 = null;
    byte b3 = 0;
    String str9 = this.ussdSession.getLangId();
    String str10 = this.ussdSession.getBankId();
    if (null != str10 && str10.equalsIgnoreCase("RW")) {
      if (null != str9 && str9.equalsIgnoreCase("KR")) {
        nextAndPrevious = nextAndPrevious.replaceAll("next", "Ahakurikira").replaceAll("prev", "Gusubira inyuma").replaceAll("Main Menu", "Ahabanza");
        previous = previous.replaceAll("prev", "Gusubira inyuma");
        next = next.replaceAll("next", "Ahakurikira").replaceAll("Main Menu", "Ahabanza");
      } else {
        nextAndPrevious = nextAndPrevious.replaceAll("Ahakurikira", "next").replaceAll("Gusubira inyuma", "prev").replaceAll("Ahabanza", "Main Menu");
        previous = previous.replaceAll("Gusubira inyuma", "prev");
        next = next.replaceAll("Ahakurikira", "next").replaceAll("Ahabanza", "Main Menu");
      } 
    } else if (null != str10 && str10.equalsIgnoreCase("TZ")) {
      if (null != str9 && str9.equalsIgnoreCase("SW")) {
        nextAndPrevious = nextAndPrevious.replaceAll("next", "Ifuatayo").replaceAll("prev", "Iliyopita").replaceAll("Main Menu", "Orodha Kuu");
        previous = previous.replaceAll("prev", "Iliyopita");
        next = next.replaceAll("next", "Ifuatayo").replaceAll("Main Menu", "Orodha Kuu");
      } else {
        nextAndPrevious = nextAndPrevious.replaceAll("Ifuatayo", "next").replaceAll("Iliyopita", "prev").replaceAll("Orodha Kuu", "Main Menu");
        previous = previous.replaceAll("Iliyopita", "prev");
        next = next.replaceAll("Ifuatayo", "next").replaceAll("Orodha Kuu", "Main Menu");
      } 
    } else if (null != str10 && str10.equalsIgnoreCase("KE")) {
      nextAndPrevious = nextAndPrevious.replaceAll("Ahakurikira", "next").replaceAll("Gusubira inyuma", "prev").replaceAll("Ahabanza", "Main Menu");
      previous = previous.replaceAll("Gusubira inyuma", "prev");
      next = next.replaceAll("Ahakurikira", "next").replaceAll("Ahabanza", "Main Menu");
      nextAndPrevious = nextAndPrevious.replaceAll("Ifuatayo", "next").replaceAll("Iliyopita", "prev").replaceAll("Orodha Kuu", "Main Menu");
      previous = previous.replaceAll("Iliyopita", "prev");
      next = next.replaceAll("Ifuatayo", "next").replaceAll("Orodha Kuu", "Main Menu");
    } 
    boolean bool1 = true;
   // System.out.println(":::::: str2 " + str2);
    if (str2 != null && str2 != "")
      for (byte b = 0; b < i; b++) {
        b3++;
        str6 = paramArrayList.get(b);
       // System.out.println(":::::: str6 " + str6);
        str5 = str2;
        str8 = "";
        String[] arrayOfString1 = str6.split("#");
       // System.out.println(":::::: arrayOfString1 " + arrayOfString1.toString());
       // System.out.println(":::::: arrayOfString1 " + arrayOfString1);
        for (String str : arrayOfString1) {
          String[] arrayOfString2 = str.split("=");
          if (arrayOfString2.length >= 2) {
            if (arrayOfString2[0].trim().equals("Time"))
              arrayOfString2[1] = replaceDate(str6).toString(); 
            if (this.userOptionKey.toUpperCase().contains(arrayOfString2[0].toUpperCase()))
            	System.out.println(":::::: str8 " + str8);
           // System.out.println(":::::: str8 " + str8.length());
              if (str8.length() > 0) {
            	 // System.out.println(":::::: str8 2 " + str8);
            	  str8=str8.replaceAll(" ", "-");
            	 // System.out.println(":::::: str8 3 " + str8);
                str8 = str8.trim() + "###" + arrayOfString2[1];
               // System.out.println(":::::: str8 4 " + str8);
              } else {
                str8 = arrayOfString2[1];
               // System.out.println(":::::: str8 5 " + str8);
              }  
            for (String str11 : this.maskableFields)
              str4 = str11.contains(arrayOfString2[0]) ? MBankingUtility.maskEntity(this.entityType, arrayOfString2[1]) : arrayOfString2[1]; 
            if (arrayOfString2[0].trim().contains("{")) {
              int k = arrayOfString2[0].trim().indexOf("{");
              arrayOfString2[0] = arrayOfString2[0].substring(k + 1);
            } 
            str5 = str5.replace("$" + arrayOfString2[0].trim() + "$", str4);
            if (str5.contains("}")) {
              int k = str5.indexOf("}");
              str5 = str5.substring(0, k);
            } 
          } else {
            str8 = " ";
            str5 = str5.replace("$" + arrayOfString2[0].trim() + "$", "!!!ERROR in retriving data!!!");
          } 
        } 
        str7 = (b1 == 0) ? next : nextAndPrevious;
        if (b <= i - 1 && (b3 == j)) {
          int k = (stringBuffer2.toString() + str5 + str7).length();
          b3 = 0;
          if (b3 == j) {
            str5 = str5.replace("$counter$", b2 + "");
            stringBuffer2.append(str5);
          } 
          b2 = 1;
          String str = formXML(paramString, stringBuffer2.toString() + str7);
          Page page = new Page(str, hashMap);
          arrayList.add(page);
          b1++;
          hashMap = new HashMap<>();
          hashMap.put("1", str8);
          if (b3 == j) {
            stringBuffer2 = new StringBuffer("");
          } else {
            str5 = str5.replace("$counter$", b2 + "");
            stringBuffer2 = new StringBuffer(str5 + lineFeed);
          } 
        } else if (b == i - 1 && b1 > 0 && (b3 == j)) {
          int k = (stringBuffer2.toString() + str5 + previous + str3).length();
          b3 = 0;
          String str = null;
          if (b3 == j) {
            str5 = str5.replace("$counter$", b2 + "");
            stringBuffer2.append(str5);
            str = formXML(paramString, stringBuffer2.toString() + previous + str3);
            bool1 = false;
          } else {
            str = formXML(paramString, stringBuffer2.toString() + str7);
          } 
          b2 = 1;
          Page page = new Page(str, hashMap);
          arrayList.add(page);
          b1++;
          if (b3 == j) {
            stringBuffer2 = new StringBuffer("");
          } else {
            str5 = str5.replace("$counter$", b2 + "");
            stringBuffer2 = new StringBuffer(str5 + previous + lineFeed);
            bool = Boolean.valueOf(true);
          } 
          hashMap = new HashMap<>();
          hashMap.put("1", str8);
        } else if ((stringBuffer2.toString() + str5 + str7).length() <= 160000) {
          str5 = str5.replace("$counter$", b2 + "");
          hashMap.put(b2 + "", str8);
          stringBuffer2.append(str5 + lineFeed);
        } else {
          while (str5.length() > 0) {
            int k = 0;
            int m = 0;
            int n = str5.length();
            if (b1 == 0) {
              int i2 = stringBuffer2.toString().length();
              str7 = next;
              k = str7.length();
              m = k + i2;
            } else {
              k = str7.length();
              m = k;
            } 
            int i1 = 160 - m;
            String str11 = "";
            if (str5.length() <= i1) {
              str11 = str5.substring(0, str5.length());
              str5 = "";
              bool1 = false;
            } else {
              str11 = str5.substring(0, i1);
              str5 = str5.substring(i1, str5.length());
            } 
            if (b1 == 0) {
              stringBuffer2.append(str11 + lineFeed);
            } else {
              stringBuffer2 = new StringBuffer(str11 + lineFeed);
            } 
           // System.out.println(":::::ArrayList paramString 0 " + paramString);
           // System.out.println(":::::ArrayList stringBuffer2 0 " + stringBuffer2);
           // System.out.println(":::::ArrayList str7 0 " + str7);
            String str12 = formXML(paramString, stringBuffer2.toString() + str7);
            Page page = new Page(str12, hashMap);
            arrayList.add(page);
            b1++;
            stringBuffer2 = new StringBuffer("");
            str7 = nextAndPrevious;
            if (!str5.equals("")) {
              str7 = previous + str3;
              bool = Boolean.valueOf(true);
            } 
          } 
        } 
        b2++;
      }  
    if (b1 > 0 && !bool.booleanValue()) {
      str7 = previous;
    } else {
      str7 = "";
    } 
    if (bool1) {
      str3 = (str3 != null) ? str3 : "";
      String str = formXML(paramString, stringBuffer2.toString() + str7 + lineFeed + str3);
      Page page = new Page(str, hashMap);
      arrayList.add(page);
    } 
   // System.out.println(":::::ArrayList Stringresponsehandler 0 " + arrayList);
    return arrayList;
  }
  
  public static StringBuffer replaceDate(String paramString) {
    int i = paramString.indexOf("Time=");
    int j = paramString.lastIndexOf(",");
    StringBuffer stringBuffer = new StringBuffer();
    if (i > j) {
      String str1 = paramString.substring(i + 5);
      String str2 = str1.substring(0, str1.indexOf(" "));
      String str3 = str1.substring(str1.indexOf(" "), str1.indexOf(" ") + 6).trim();
      String str4 = str2 + " " + str3;
      stringBuffer.append(str4);
    } else if (i == 0) {
      String str1 = paramString.substring(i + 5, paramString.indexOf(","));
      String str2 = str1.substring(0, str1.indexOf(" "));
      String str3 = str1.substring(str1.indexOf(" "), str1.indexOf(" ") + 6).trim();
      String str4 = str2 + " " + str3;
      stringBuffer.append(str4);
    } else {
      String str1 = paramString.substring(i + 5, paramString.lastIndexOf(","));
      String str2 = str1.substring(0, str1.indexOf(" "));
      String str3 = str1.substring(str1.indexOf(" "), str1.indexOf(" ") + 6).trim();
      String str4 = str2 + " " + str3;
      stringBuffer.append(str4);
    } 
    return stringBuffer;
  }
  
  public String performMasking(String paramString) {
    int i = 0;
    int j = paramString.length();
    i = Integer.parseInt(props.getProperty("MASKABLE_LENGTH"));
    if (j > 5) {
      String str1 = paramString.substring(0, j - i);
      String str2 = paramString.substring(j - i);
      StringBuffer stringBuffer = new StringBuffer();
      for (byte b = 0; b < str1.length(); b++)
        stringBuffer.append("X"); 
      paramString = stringBuffer.toString() + str2;
    } 
    return paramString;
  }
  
  public String formXML(String paramString1, String paramString2) {
    String str1 = this.ussdSession.getMobileNo();
    String str2 = this.ussdSession.getSessionId();
    paramString1 = paramString1.replace("$text$", paramString2);
    paramString1 = paramString1.replace("$sessionId$", str2);
    return paramString1.replace("$msisdn$", str1);
  }
  
  public void handleResponse(USSDSession paramUSSDSession, String paramString1, String paramString2) {
    this.ussdSession = paramUSSDSession;
    ArrayList<String> arrayList = parseResponse(paramString1);
    ArrayList<Page> arrayList1 = formText(paramString2, arrayList);
    paramUSSDSession.setPages(arrayList1);
  }
  
  public void Init(String paramString1, String[] paramArrayOfString, String paramString2, String paramString3) {
    this.templateText = paramString1;
    this.maskableFields = paramArrayOfString;
    String str1 = Screen.nextPageOption;
    String str2 = Screen.previousPageOption;
    String str3 = Screen.mainMenu;
    lineFeed = props.getProperty("LINE_FEED");
    nextAndPrevious = nextAndPrevious.replace("$NXT_NUM$", str1);
    nextAndPrevious = nextAndPrevious.replace("$LINE_FEED$", lineFeed);
    nextAndPrevious = nextAndPrevious.replace("$PRV_NUM$", str2);
    nextAndPrevious = nextAndPrevious.replace("$MAIN_MENU$", str3);
    next = next.replace("$NXT_NUM$", str1);
    next = next.replace("$LINE_FEED$", lineFeed);
    next = next.replace("$MAIN_MENU$", str3);
    previous = previous.replace("$PRV_NUM$", str2);
    this.userOptionKey = paramString2;
    this.entityType = paramString3;
  }
  
  String insertErrorResponse(USSDSession paramUSSDSession) {
    return null;
  }
}
