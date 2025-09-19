/*
 * Created on Nov 29, 2013
 * COPYRIGHT NOTICE:
 * Copyright (c) 2013 Infosys Limited, Electronic City,
 * Hosur Road, Bangalore - 560 100, India.
 * All Rights Reserved.
 *
 * This software is the confidential and proprietary information of
 * Infosys Technologies Ltd. ("Confidential Information"). You shall
 * not disclose such Confidential Information and shall use it only
 * in accordance with the terms of the license agreement you entered
 * into with Infosys.
 */
package com.infosys.mba.framework.controller.hostlookup;




import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.logging.Level;
import java.util.logging.Logger;

import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathExpressionException;
import javax.xml.xpath.XPathFactory;

import org.w3c.dom.Document;

import com.infosys.mba.framework.common.MBAErrorConstants;
import com.infosys.mba.framework.common.MBArchConstant;
import com.infosys.mba.framework.common.PRPMCache;
import com.infosys.mba.framework.common.exception.CriticalException;
import com.infosys.mba.framework.common.exception.FatalException;
import com.infosys.mba.framework.common.util.DateUtil;
import com.infosys.mba.framework.security.CryptManager;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.mbanking.util.MBankingUtility;


/**This class is used to create request xml for making a service call to PRPM to get the
 * application data for PRPM based on bankId and populate to PRPMCache. 
 * @author sudharsan_g
 *
 */
public class PRPMFetchTransformer
{
	
	Hashtable<String, Timestamp> htPRPMTime;
	Hashtable<String, String> htPRPMData;
	Hashtable<String, String> ht = new Hashtable<String, String>();
	
	/**
	 * This method process the host response and populate the PRPM data to PRPMCache
	 * @param hostResponse
	 * @param reData
	 * @throws CriticalException
	 */
	
	public void fromHostMessage(String  hostResponse, HashMap <String,String> reData,Logger logger) throws CriticalException, ParseException{

		
		int loopCount = 0;		
		String bankId = reData.get("BankId");
		String prpmKey = null;		
		prpmKey = bankId+reData.get("APPLICATION_ID"); 
		String vmDateFormat=reData.get("VM_DATE_FORMAT");		
	
		Object queryResult = null;
		String queryString = null;
	
		XPathExpression xPathExpression = null;

		try {
			Document responseXmlDoc = MBankingUtility.getDocument(hostResponse);

			XPath xPath = XPathFactory.newInstance().newXPath();

			
			queryString = "ApplicationDataResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";
			xPathExpression = xPath.compile(queryString.concat("/text()"));
			queryResult = xPathExpression.evaluate(responseXmlDoc);

			if(!("SU".equalsIgnoreCase(queryResult.toString()) || "BC".equalsIgnoreCase(queryResult.toString()))){
				throw new CriticalException(MBAErrorConstants.Generic_Critical_Exception,"","Error in fetching PRPM data");
			}

			queryString = "ApplicationDataResponse/ApplicationData/REFRESH_TIME";
			xPathExpression = xPath.compile(queryString.concat("/text()"));
			queryResult = xPathExpression.evaluate(responseXmlDoc);			
			
			
			Timestamp ts = MBankingUtility.getRefreshTime(queryResult);
			
			htPRPMTime=(Hashtable<String, Timestamp>)PRPMCache.getHtPRPMTime();
			
			htPRPMTime.put("PRPM" + prpmKey, ts);
			PRPMCache.setHtPRPMTime(htPRPMTime,"PRPMTimeHT");
			
			logger.log(Level.INFO,"PRPMFetchTransformer::fromHostMessage() htPRPMTime==>"+htPRPMTime,"");
			
			htPRPMData=PRPMCache.getHtPRPMData();

			
			

			xPathExpression = xPath.compile("count(ApplicationDataResponse/PropertyManagerList/PropertyManagerList_REC)");
			queryResult = xPathExpression.evaluate(responseXmlDoc);
			loopCount = Integer.parseInt(queryResult.toString());

			for (int iCount = 1; iCount <= loopCount; iCount++){

				queryString = "ApplicationDataResponse/PropertyManagerList/PropertyManagerList_REC["+iCount+"]/PROPERTY_NAME";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				String propertyName = (String) queryResult;

				queryString = "ApplicationDataResponse/PropertyManagerList/PropertyManagerList_REC["+iCount+"]/PROPERTY_VAL";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				String propertyValue = xPathExpression.evaluate(responseXmlDoc);
				
				queryString = "ApplicationDataResponse/PropertyManagerList/PropertyManagerList_REC["+iCount+"]/PROPERTY_DESC";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				String propertyDesc = xPathExpression.evaluate(responseXmlDoc);
				

				//add the property into the hashtable
				htPRPMData.put(bankId + propertyName + "_DESC", propertyDesc);
				htPRPMData.put(bankId+propertyName, propertyValue);		

			}
			logger.log(Level.SEVERE,"htPRPMData==>"+htPRPMData,"PRPMFetchTransformer");
			PRPMCache.setHtPRPMData(htPRPMData, "PRPMDataHT");
		}
		catch (CriticalException e) {	
			logger.log(Level.SEVERE,"htPRPMData==>"+htPRPMData,"PRPMFetchTransformer");
			throw e;
		} catch (XPathExpressionException e) {
			throw new CriticalException(MBAErrorConstants.Generic_Critical_Exception,"","Error in  PRPM Host Response");
		}

		
			
	}

	/**
	 * This method forms the request xml for host call for GETAPP service for PRPM data  and returns the xml string containing all the required data.
	 * @param reData
	 * @return sbf
	 * @throws FatalException
	 */
	public String toHostMessage(HashMap <String,String> reData ,Logger logger) throws FatalException
	{
			//bank id
			String bankId=reData.get("BankId");
			//lang id
			String langId=reData.get("LangId");
			//codeType
			
			StringBuffer sbf = new StringBuffer();
			
			//String vrmid = FilePropertyManager.getProperty("MB_VRM_ID","mBanking.properties").trim();
			//String vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET","mBanking.properties").trim();				
			//now it has been to bankConfig.properties specific to bank id in the path data/ME/bankId
			String vrmid = FilePropertyManager.getProperty("MB_VRM_ID",MBArchConstant.ME_PROPERTIES,bankId.toString());
			
			String vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET",MBArchConstant.ME_PROPERTIES,bankId.toString());
			
			if(vrmid_secret!=null && vrmid!=null){
				vrmid_secret = CryptManager.decrypt(vrmid_secret);
				}else{
					throw new FatalException(null,null,"MB_VRM_ID/MB_VRM_ID_SECRET not maintained in data/ME/bankId/bankConfig.properties");
				}
			
	
			
			sbf.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
			sbf.append("<ApplicationDataRequest xmlns=\"http://www.infosys.com/request/ApplicationData\"\n");
			sbf.append("xmlns:hd=\"http://www.infosys.com/request/header\"\n");						
			sbf.append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
			sbf.append("xsi:schemaLocation=\"http://www.infosys.com/request/ApplicationData ApplicationDataRequest.xsd\">\n");

			sbf.append("<hd:header>\n");

			//BANK_ID mapping
			sbf.append("<hd:BANK_ID>").append(bankId).append("</hd:BANK_ID>\n");

			//LANGUAGE_ID mapping
			sbf.append("<hd:LANGUAGE_ID>").append(langId).append("</hd:LANGUAGE_ID>\n");

			//CHANNEL_ID mapping
			sbf.append("<hd:CHANNEL_ID>").append("I").append("</hd:CHANNEL_ID>\n");

			//User Type mapping
			sbf.append("<hd:LOGIN_FLAG>").append("2").append("</hd:LOGIN_FLAG>\n");

			//__SRVCID__ mapping
			sbf.append("<hd:__SRVCID__>GETAPP</hd:__SRVCID__>\n");

			//OPFMT mapping
			sbf.append("<hd:OPFMT>XML</hd:OPFMT>\n");

			//IPFMT mapping
			sbf.append("<hd:IPFMT>XML</hd:IPFMT>\n");

			sbf.append("<hd:LOGIN_TYPE></hd:LOGIN_TYPE>\n");

			sbf.append("<hd:ISMULTIREC>Y</hd:ISMULTIREC>\n");

			
			sbf.append("<hd:USER_PRINCIPAL>").append(bankId).append(".").append(vrmid).append("</hd:USER_PRINCIPAL>\n");
			sbf.append("<hd:CORP_PRINCIPAL>").append(bankId).append("</hd:CORP_PRINCIPAL>\n");
				
				//ACCESS Code is set taking data from context
				sbf.append("<hd:ACCESS_CODE>").append(vrmid_secret).append("</hd:ACCESS_CODE>\n");

			
				//STATE
				sbf.append("<hd:STATEMODE>N</hd:STATEMODE>\n");

				//FORM ID
				sbf.append("<hd:FORM_ID></hd:FORM_ID>\n");
				
				

			sbf.append("</hd:header>\n");

			// sbf.append("<body>\n");

			sbf.append("<ApplicationData>\n");

			//Cache type
			sbf.append("<CACHE_TYPE>").append("PRPM").append("</CACHE_TYPE>\n");

			//code type
			sbf.append("<CODE_TYPE></CODE_TYPE>\n");

			sbf.append("<APPLICATION_ID>MBK</APPLICATION_ID>\n");

			sbf.append("</ApplicationData>\n");

			sbf.append("</ApplicationDataRequest>\n");

			
		
			logger.log(Level.INFO,"PRPMFetchTransformer::toHostMessage()==>"+sbf.toString(),"PRPMFetchTransformer");
		
		
		return sbf.toString().trim();
	}
	


}