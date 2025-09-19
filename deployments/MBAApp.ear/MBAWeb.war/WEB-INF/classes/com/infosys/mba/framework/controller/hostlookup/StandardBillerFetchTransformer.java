/*
 * Created on March 18, 2016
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




import java.text.ParseException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.logging.Level;
import java.util.logging.Logger;

import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;

import org.w3c.dom.Document;

import com.infosys.mba.framework.common.MBArchConstant;
import com.infosys.mba.framework.common.exception.CriticalException;
import com.infosys.mba.framework.common.exception.FatalException;
import com.infosys.mba.framework.common.logging.LogManager;
import com.infosys.mba.framework.security.CryptManager;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.mbanking.util.MBankingUtility;
import com.infosys.radien6.subframework.integration.core.error.MessageTransformerException;


public class StandardBillerFetchTransformer
{




	public List<String> fromHostMessage(String  hostResponse, HashMap <String,String> reData,Logger logger) throws CriticalException, ParseException{

		Object queryResult = null;
		String queryString = null;
		HashMap<String, String>  ht =null;
		Map <String, HashMap<String, String>> billerDetails = new TreeMap<String, HashMap<String, String>>();
		XPathExpression xPathExpression = null;
		int loopCount = 0;
		List StandardBiller=new ArrayList();
		try{
			Document responseXmlDoc = MBankingUtility.getDocument(hostResponse);


			XPath xPath = XPathFactory.newInstance().newXPath();
			xPathExpression = xPath.compile("count(BillerListResponse/BillerList/BillerList_REC/BILLER_NAME_INFO)");
			queryResult = xPathExpression.evaluate(responseXmlDoc);
			loopCount = Integer.parseInt(queryResult.toString());



			for (int iCount = 1; iCount <= loopCount; iCount++){
				queryString =  "BillerListResponse/BillerList/BillerList_REC["+iCount+"]/BILLER_ID_INFO" ;
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				StandardBiller.add(queryResult.toString());

			}

		}
		catch (Exception e) {
			//e.printStackTrace();	//checkmarx fix for TOL 894644
			LogManager.logError(null, e);
			throw new MessageTransformerException();
		}

		return StandardBiller;

	}


	public String toHostMessage(HashMap <String,String> reData ,Logger logger) throws FatalException
	{
		//bank id
		String bankId=reData.get("BankId");
		//lang id
		String langId=reData.get("LangId");


		//Use Virtual User Creds 
		StringBuffer sbf = new StringBuffer();
		String vrmid = FilePropertyManager.getProperty("MB_VRM_ID",MBArchConstant.ME_PROPERTIES,bankId.toString());
		String vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET",MBArchConstant.ME_PROPERTIES,bankId.toString());

		if(vrmid_secret!=null && vrmid!=null){
			vrmid_secret = CryptManager.decrypt(vrmid_secret);
		}else{
			throw new FatalException(null,null,"MB_VRM_ID/MB_VRM_ID_SECRET not maintained in data/ME/bankId/bankConfig.properties");
		}



		sbf.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
		sbf.append("<BillerListRequest xmlns=\"http://www.infosys.com/request/BillerList\"\n");
		sbf.append("xmlns:hd=\"http://www.infosys.com/request/header\"\n");						
		sbf.append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
		sbf.append("xsi:schemaLocation=\"http://www.infosys.com/request/BillerList BillerListRequest.xsd\">\n");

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
		sbf.append("<hd:__SRVCID__>RSTDPL</hd:__SRVCID__>\n");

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



		sbf.append("<BillerList>\n");
		sbf.append("<BILLER_NAME>").append("").append("</BILLER_NAME>\n");

		sbf.append("<BILLER_TYPE>").append("").append("</BILLER_TYPE>\n");

		sbf.append("<BILLER_CITY>").append("").append("</BILLER_CITY>\n");

		sbf.append("<BILLER_STATE>").append("").append("</BILLER_STATE>\n");

		sbf.append("<BILLER_COUNTRY>").append("").append("</BILLER_COUNTRY>\n");

		sbf.append("<BUSINESS_CATEGORY>").append("").append("</BUSINESS_CATEGORY>\n");
		sbf.append("</BillerList>");

		sbf.append("</BillerListRequest>");


		logger.log(Level.INFO,"StandardBillerFetchTransformer::toHostMessage()==>"+sbf.toString(),"StandardBillerFetchTransformer");


		return sbf.toString().trim();
	}



}