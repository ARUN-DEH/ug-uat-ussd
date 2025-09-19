package com.inm.mba.framework.ussd;

import java.io.IOException;
import java.io.StringReader;
import java.io.StringWriter;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import org.w3c.dom.Document;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

public class ParseUtility {
  public static Document getDocument(String paramString) {
    DocumentBuilderFactory documentBuilderFactory = DocumentBuilderFactory.newInstance();
    Document document = null;
    try {
      if (paramString != null && !"".equalsIgnoreCase(paramString)) {
        DocumentBuilder documentBuilder = documentBuilderFactory.newDocumentBuilder();
        document = documentBuilder.parse(new InputSource(new StringReader(paramString)));
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return document;
  }
  
  public static StringBuffer parseXML(String paramString) {
    String str1 = paramString;
    DocumentBuilderFactory documentBuilderFactory = DocumentBuilderFactory.newInstance();
    StringWriter stringWriter = null;
    try {
      DocumentBuilder documentBuilder = documentBuilderFactory.newDocumentBuilder();
      Document document = documentBuilder.parse(str1);
      DOMSource dOMSource = new DOMSource(document);
      stringWriter = new StringWriter();
      StreamResult streamResult = new StreamResult(stringWriter);
      TransformerFactory transformerFactory = TransformerFactory.newInstance();
      Transformer transformer = transformerFactory.newTransformer();
      transformer.transform(dOMSource, streamResult);
    } catch (SAXException sAXException) {
      sAXException.printStackTrace();
    } catch (IOException iOException) {
      iOException.printStackTrace();
    } catch (ParserConfigurationException parserConfigurationException) {
      parserConfigurationException.printStackTrace();
    } catch (TransformerConfigurationException transformerConfigurationException) {
      transformerConfigurationException.printStackTrace();
    } catch (TransformerException transformerException) {
      transformerException.printStackTrace();
    } 
    String str2 = stringWriter.toString();
    if (str2.indexOf("<?xml") != -1)
      str2 = str2.substring(str2.indexOf("?>") + 2); 
    return new StringBuffer(str2);
  }
}
