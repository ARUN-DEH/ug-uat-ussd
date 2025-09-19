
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



import com.infosys.mba.framework.common.MBAErrorConstants;
import com.infosys.mba.framework.common.MBArchConstant;
import com.infosys.mba.framework.common.exception.CriticalException;
import com.infosys.mba.framework.common.exception.FatalException;

import com.infosys.mba.framework.common.util.DateUtil;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.mbanking.types.valueobjects.CommonCodeValue;
import com.infosys.mbanking.util.MBankingUtility;
import java.sql.Timestamp;
import java.text.ParseException;
import java.util.HashMap;
import java.util.Hashtable;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathExpressionException;
import javax.xml.xpath.XPathFactory;
import org.w3c.dom.Document;
import com.infosys.mba.framework.common.COCDCache;
import com.infosys.mba.framework.security.CryptManager;

import java.util.logging.Level;
import java.util.logging.Logger;

/*
 * 
 * This class is used to create request xml for making a service call to COCD get the
 * application data for COCD for a specific  code type and populate to COCDCache. 
 * @author sudharsan_g
 *
 */
public class COCDFetchTransformer
{
	
	Hashtable<String, Timestamp> htCOCDTime;
	Hashtable<String, Hashtable<String, String>> htCOCDData;
	
	
	/**
	 * This method process the host response and populate the COCD data to COCDCache
	 * @param hostResponse
	 * @param reData
	 * @throws CriticalException
	 * @throws XPathExpressionException 
	 */
	public void fromHostMessage(String  hostResponse, HashMap <String,String> reData,Logger logger) throws CriticalException, XPathExpressionException, ParseException
	{

		Object queryResult = null;
		String queryString = null;
		StringBuffer sbf= new StringBuffer();
		int loopCount = 0;
		XPathExpression xPathExpression = null;
		XPath xPath = XPathFactory.newInstance().newXPath();
	
		String codeType = reData.get("CodeType");		 
		//key to check the next refresh time and to populate the hash table
		String cocdKey = reData.get("BankId")+reData.get("LangId")+codeType;
		String vmDateFormat=reData.get("VM_DATE_FORMAT");
		Hashtable<String, String> ht = null;
		
		try {
			Document responseXmlDoc = MBankingUtility.getDocument(hostResponse);
		
				queryString = "ApplicationDataResponse/header/SESSION/SESSION_ID";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				String sessionId = queryResult.toString();

				// Form Id
				queryString = "ApplicationDataResponse/header/SESSION/FORM_ID";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				String formId = queryResult.toString();

				queryString = "ApplicationDataResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);

				if(!("SU".equalsIgnoreCase(queryResult.toString()) || "BC".equalsIgnoreCase(queryResult.toString())))
				{
					logger.log(Level.SEVERE, "Error in fetching COCD data");
					throw new CriticalException(MBAErrorConstants.Generic_Critical_Exception,"","Error in fetching COCD data");
				}

				sbf.append("<ResponseCode>0000</ResponseCode>");
				sbf.append("<SessionId>");
				sbf.append(sessionId);
				sbf.append("</SessionId>");
				sbf.append("<FormId>");
				sbf.append(formId);
				sbf.append("</FormId>");
				//Get the count for looping

				queryString = "ApplicationDataResponse/ApplicationData/REFRESH_TIME";

				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
			
				htCOCDTime=(Hashtable<String, Timestamp>)COCDCache.getHtCOCDTime();

				/*if(queryResult!=""){					
					Timestamp ts = DateUtil.dateFormat((String) queryResult,vmDateFormat+" hh:mm:ss a");					
					//the refresh time being added to the hashtable
					htCOCDTime.put("COCD"+cocdKey, ts);
				}*/
				
				Timestamp ts = MBankingUtility.getRefreshTime(queryResult);
				
				logger.log(Level.INFO,"COCDFetchTransformer :: fromHostMessage ::  Add timestamp to code key :" + cocdKey + " [ " + ts + " ]","COCDFetchTransformer");
					htCOCDTime.put("COCD"+cocdKey, ts);
				
				COCDCache.setHtCOCDTime(htCOCDTime,"COCDTimeHT");

				logger.log(Level.INFO,"COCDFetchTransformer::fromHostMessage() htCOCDTime==>"+htCOCDTime,"COCDFetchTransformer");
				
				xPathExpression = xPath.compile("count(ApplicationDataResponse/CommonCodeList/CommonCodeList_REC)");
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				loopCount = Integer.parseInt(queryResult.toString());

				
				htCOCDData=COCDCache.getHtCOCDData();
				ht = new Hashtable<String, String>();
				for (int iCount = 1; iCount <= loopCount; iCount++)
				{

					queryString = "ApplicationDataResponse/CommonCodeList/CommonCodeList_REC["+iCount+"]/CM_CODE";

					xPathExpression = xPath.compile(queryString.concat("/text()"));
					queryResult = xPathExpression.evaluate(responseXmlDoc);
					String key = (String) queryResult;
					logger.log(Level.FINE,"COCDFetchTransformer :: CM_CODE :"+ key ,"COCDFetchTransformer");

					queryString = "ApplicationDataResponse/CommonCodeList/CommonCodeList_REC["+iCount+"]/CD_DESC";

					xPathExpression = xPath.compile(queryString.concat("/text()"));
					queryResult = xPathExpression.evaluate(responseXmlDoc);
					String value = (String) queryResult;

					logger.log(Level.FINE,"COCDFetchTransformer :: CD_DESC :"+ value,"COCDFetchTransformer" );
					ht.put(key, value);


				}
				htCOCDData.put(cocdKey, ht);
				logger.log(Level.FINE," htCOCDData==>"+htCOCDData,"COCDFetchTransformer");
				COCDCache.setHtCOCDData(htCOCDData, "COCDDataHT");
				
			
		}
		catch (CriticalException e) {
			logger.log(Level.SEVERE, "CriticalException in fromHostMessage "+e,"COCDFetchTransformer");
			throw e;
			
		}

		

		
	}
	
	/**
	 * This method forms the request xml for host call for GETAPP service for COCD data and returns the xml string containing all the required data.
	 * @param reData
	 * @return sbf
	 * @throws FatalException
	 */
	public String toHostMessage(HashMap <String,String> reData,Logger logger ) throws FatalException
	{
			//bank id
			String bankId=reData.get("BankId");
			//lang id
			String langId=reData.get("LangId");
			//codeType
			String codeType=reData.get("CodeType");
			StringBuffer sbf = new StringBuffer();
			
			//String vrmid = FilePropertyManager.getProperty("MB_VRM_ID","mBanking.properties").trim();
			//String vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET","mBanking.properties").trim();
			
			//now it has been to bankConfig.properties specific to bank id in the path data/ME/bankId
			String vrmid = FilePropertyManager.getProperty("MB_VRM_ID",MBArchConstant.ME_PROPERTIES,bankId.toString());
			
			String vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET",MBArchConstant.ME_PROPERTIES,bankId.toString());
			if(vrmid_secret!=null && vrmid!=null){
			vrmid_secret = CryptManager.decrypt(vrmid_secret);
			}else{
				logger.log(Level.SEVERE, "MB_VRM_ID/MB_VRM_ID_SECRET not maintained in mBanking.properties","COCDFetchTransformer");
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
			sbf.append("<CACHE_TYPE>").append("COCD").append("</CACHE_TYPE>\n");

			//code type
			sbf.append("<CODE_TYPE>").append(codeType).append("</CODE_TYPE>\n");

			sbf.append("<APPLICATION_ID></APPLICATION_ID>\n");

			sbf.append("</ApplicationData>\n");

			sbf.append("</ApplicationDataRequest>\n");

			
			
			logger.log(Level.INFO,"Request for COCD Type "+codeType+" for ==>"+langId,"COCDFetchTransformerForStartup");
		
		
		
		return sbf.toString().trim();
	}
	


}