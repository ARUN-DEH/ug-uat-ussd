/**
 * This class is used to create request xml for making a service call to get the
 * application data for COCD for a specific to a code type.
 */
package com.inm.hif.host.fb1102.transformer;

import java.sql.Timestamp;
import java.util.Hashtable;

import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;

import org.w3c.dom.Document;

import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.common.MBAConstants;
import com.infosys.mba.framework.common.MBAErrorConstants;
import com.infosys.mba.framework.common.MBArchConstant;
import com.infosys.mba.framework.common.exception.CriticalException;
import com.infosys.mba.framework.common.logging.LogManager;
import com.infosys.mba.framework.common.util.DateUtil;
import com.infosys.mba.framework.commonweb.context.OpContext;
import com.infosys.mba.framework.controller.MbaPropertyLoader;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.mbanking.types.valueobjects.CommonCodeValue;
import com.infosys.mbanking.util.MBankingUtility;
import com.infosys.radien6.subframework.integration.config.HostMessageConfig;
import com.infosys.radien6.subframework.integration.core.MessageTransformer;
import com.infosys.radien6.subframework.integration.core.error.MessageTransformerException;
import com.infosys.radien6.subframework.integration.model.HostMessage;
import com.infosys.radien6.subframework.integration.model.Message;
import com.infosys.radien6.subframework.integration.model.impl.HostMessageImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageBodyImpl;
import com.infosys.radien6.subframework.integration.model.impl.MessageImpl;
import com.infosys.tool.CryptManager;

/**
 * @author Veena
 *
 */
public class InMUSSDMobileMoneyFetchCategoryListTransformer implements MessageTransformer
{
	private HostMessageConfig hostMessageConfig;
	String respStr = null;
	String reqStr = null;
	OpContext ctx = null;
	Hashtable<String, Timestamp> htCOCDTime;
	Hashtable<String, Hashtable<String, String>> htCOCDData;
	Hashtable<String, String> ht = new Hashtable<String, String>();

	@SuppressWarnings("unchecked")
	public Message fromHostMessage(HostMessage hostMessage)
	{

		HostMessageImpl responseHostMessage = (HostMessageImpl)hostMessage;
		MessageImpl  responseMessage = new MessageImpl();

		ICacheManager cm = responseHostMessage.getCacheManager();
		String respStr = (String) responseHostMessage.getMessage();
		Object queryResult = null;
		String queryString = null;
		StringBuffer sbf= new StringBuffer();
		int loopCount = 0;

		XPathExpression xPathExpression = null;
		XPath xPath = XPathFactory.newInstance().newXPath();
		String channelid=ctx.getContextData().get("CHANNEL_ID").toString();
		String codeType = "";
		codeType = cm.get("Code_Type").toString();
		//key to check the next refresh time and to populate the hash table
		String cocdKey = ctx.getContextData().get("BANK_ID").toString()+ctx.getContextData().get("LANGUAGE_ID").toString()+codeType;

		try {
			Document responseXmlDoc = MBankingUtility.getDocument(respStr);
			if(channelid.equalsIgnoreCase("U")){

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
				htCOCDTime = (Hashtable<String, Timestamp>) cm.get("COCDTimeHT");
				
				if(htCOCDTime == null){
					htCOCDTime = new Hashtable<String, Timestamp>();
				}

				Timestamp ts = MBankingUtility.getRefreshTime(queryResult);
				
					htCOCDTime.put("COCD"+cocdKey, ts);

				
				cm.put("COCDTimeHT",htCOCDTime);

				String smsMsgProperties = (String) MbaPropertyLoader.propertiesMap.get("USSD_MB_MSG_PROPERTIES");
				String smsMsg = null;
				
				xPathExpression = xPath.compile("count(ApplicationDataResponse/CommonCodeList/CommonCodeList_REC)");
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				loopCount = Integer.parseInt(queryResult.toString());

				htCOCDData = (Hashtable) cm.get("COCDDataHT");
				for (int iCount = 1; iCount <= loopCount; iCount++)
				{
					smsMsg = FilePropertyManager.getProperty("MOBMONEYCATLIST",smsMsgProperties);
					
					queryString = "ApplicationDataResponse/CommonCodeList/CommonCodeList_REC["+iCount+"]/CM_CODE";

					xPathExpression = xPath.compile(queryString.concat("/text()"));
					queryResult = xPathExpression.evaluate(responseXmlDoc);
					String key = (String) queryResult;
					//smsMsg = smsMsg.replace("%CM_Code%", queryResult.toString());

					queryString = "ApplicationDataResponse/CommonCodeList/CommonCodeList_REC["+iCount+"]/CD_DESC";

					xPathExpression = xPath.compile(queryString.concat("/text()"));
					queryResult = xPathExpression.evaluate(responseXmlDoc);
					String value = (String) queryResult;
					smsMsg = smsMsg.replace("%mobMoneyCat%", queryResult.toString());

					ht.put(key, value);
					
					sbf.append(smsMsg);
					sbf.append("\n");

				}
				cm.put("SMS_MESG", sbf.toString());
				cm.put("RESPONSE_XML", sbf.toString());
				if(htCOCDData == null){
					htCOCDData = new Hashtable();
				}
				htCOCDData.put(cocdKey, ht);
				cm.put("COCDDataHT",htCOCDData);
			}
			else{
				//create XPath object
				xPath = XPathFactory.newInstance().newXPath();

				//Session Block
				queryString = "ApplicationDataResponse/header/SESSION/SESSION_ID";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				cm.setSessionData("EBANKING_SESSION_ID",queryResult.toString());

				//Form ID Block
				queryString = "ApplicationDataResponse/header/SESSION/FORM_ID";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				cm.setSessionData("EBANKING_FORM_ID",queryResult.toString());

				//check for the error type
				queryString = "ApplicationDataResponse/header/STATUS/MESSAGE/MESSAGE_TYPE";
				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);

				//if the error code is other than SU or BC, then throw CriticalException
				if(!("SU".equalsIgnoreCase(queryResult.toString()) || "BC".equalsIgnoreCase(queryResult.toString())))
				{
					throw new CriticalException(MBAErrorConstants.Generic_Critical_Exception,"","Error in fetching COCD data");
				}

				queryString = "ApplicationDataResponse/ApplicationData/REFRESH_TIME";

				xPathExpression = xPath.compile(queryString.concat("/text()"));
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				htCOCDTime = (Hashtable<String, Timestamp>) cm.get("COCDTimeHT");

				Timestamp ts = MBankingUtility.getRefreshTime(queryResult);
				
				
				LogManager.logDebug(cm,"CommonCodeFetchTransformer :: Add timestamp to code key :"+" cocdKey "+ " [ " + ts + " ]");
					htCOCDTime.put("COCD"+cocdKey, ts);

				cm.put("COCDTimeHT",htCOCDTime);

				//Get the count for looping
				xPathExpression = xPath.compile("count(ApplicationDataResponse/CommonCodeList/CommonCodeList_REC)");
				queryResult = xPathExpression.evaluate(responseXmlDoc);
				loopCount = Integer.parseInt(queryResult.toString());
				htCOCDData = (Hashtable) cm.get("COCDDataHT");
				CommonCodeValue [] cocdArray = new CommonCodeValue[loopCount];
				for (int iCount = 1; iCount <= loopCount; iCount++)
				{
					CommonCodeValue cocd  = new CommonCodeValue();
					//fetch the common code
					queryString = "ApplicationDataResponse/CommonCodeList/CommonCodeList_REC["+iCount+"]/CM_CODE";

					xPathExpression = xPath.compile(queryString.concat("/text()"));
					queryResult = xPathExpression.evaluate(responseXmlDoc);
					String key = (String) queryResult;
					cocd.setCode(queryResult.toString());
					//fetch the code description
					queryString = "ApplicationDataResponse/CommonCodeList/CommonCodeList_REC["+iCount+"]/CD_DESC";

					xPathExpression = xPath.compile(queryString.concat("/text()"));
					queryResult = xPathExpression.evaluate(responseXmlDoc);
					String value = (String) queryResult;
					cocd.setDescription(queryResult.toString());

					/** Added for corporate work flow identification Start **/
					if(codeType.equals("FRQT")){
						if(cm.getSessionData("USER_TYPE").toString().equals("2"))
							key = key+"C";
						else if(cm.getSessionData("USER_TYPE").toString().equals("1"))
							key = key+"R";
					}
					/** Added for corporate work flow identification End**/
					ht.put(key, value);
					try{
						cocdArray[iCount-1] = cocd;
					}
					catch(Exception e)
					{
						//e.printStackTrace();		//checkmarx fix for TOL 894644
						LogManager.logError(null, e);
						throw new MessageTransformerException();
					}
				}

				htCOCDData.put(cocdKey, ht);
				cm.put("COCDDataHT",htCOCDData);
				cm.setSessionData("COCD_OBJECTS", cocdArray);
			}
		}
		catch (Exception e) {
			//e.printStackTrace();		//checkmarx fix for TOL 894644
			LogManager.logError(null, e);
			throw new MessageTransformerException();
		}

		MessageBodyImpl messageBody = new MessageBodyImpl();
		messageBody.setObject(cm);
		responseMessage.setMessageBody(messageBody);

		return responseMessage;
	}

	public HostMessageConfig getHostMessageConfig() {
		return hostMessageConfig;
	}

	public void setMessageConfig(HostMessageConfig hostMessageConfig) {
		this.hostMessageConfig = hostMessageConfig;
	}

	/**
	 *	Description: The method builds the request XML to invoke e-banking service
	 */
	public HostMessage toHostMessage(Message message)
	{

		MessageImpl  requestMessage =  (MessageImpl)message;
		ICacheManager cm = (ICacheManager)requestMessage.getMessageBody().getObject();

		HostMessageImpl requestHostMessage = new HostMessageImpl();
		requestHostMessage.setMessageName(requestMessage.getMessageName());
		StringBuffer sbf = new StringBuffer();

		try {
			/***
			 * MBK_008 SelfEnrollment enhancement start
			 */
			//get the Context object
			ctx = (OpContext)cm.getSessionData(MBAConstants.OPERATING_CONTEXT);
			String channelId=ctx.getContextData().get("CHANNEL_ID").toString();
			String vrmid = FilePropertyManager.getProperty("MB_VRM_ID",MBArchConstant.ME_PROPERTIES,ctx.getContextData().get("BANK_ID").toString()).trim();
			String encrypted_vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET",MBArchConstant.ME_PROPERTIES,ctx.getContextData().get("BANK_ID").toString());
			String vrmid_secret = CryptManager.decrypt(encrypted_vrmid_secret);	
			
			/***
			 * MBK_008 SelfEnrollment enhancement end
			 */
			String codeType = "";
			codeType = cm.get("Code_Type").toString();
			sbf.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
			sbf.append("<ApplicationDataRequest xmlns=\"http://www.infosys.com/request/ApplicationData\"\n");
			sbf.append("xmlns:hd=\"http://www.infosys.com/request/header\"\n");
			sbf.append("xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\"\n");
			sbf.append("xsi:schemaLocation=\"http://www.infosys.com/request/ApplicationData ApplicationDataRequest.xsd\">\n");

			sbf.append("<hd:header>\n");



			//BANK_ID mapping
			sbf.append("<hd:BANK_ID>").append(ctx.getContextData().get("BANK_ID").toString()).append("</hd:BANK_ID>\n");

			//LANGUAGE_ID mapping
			sbf.append("<hd:LANGUAGE_ID>").append(ctx.getContextData().get("LANGUAGE_ID").toString()).append("</hd:LANGUAGE_ID>\n");

			//CHANNEL_ID mapping
			//sbf.append("<hd:CHANNEL_ID>").append(ctx.getContextData().get("CHANNEL_ID").toString()).append("</hd:CHANNEL_ID>\n");

			//User Type mapping
			//sbf.append("<hd:LOGIN_FLAG>").append("2").append("</hd:LOGIN_FLAG>\n");

			//__SRVCID__ mapping
			sbf.append("<hd:__SRVCID__>GETAPP</hd:__SRVCID__>\n");

			//OPFMT mapping
			sbf.append("<hd:OPFMT>XML</hd:OPFMT>\n");

			//IPFMT mapping
			sbf.append("<hd:IPFMT>XML</hd:IPFMT>\n");

			if(ctx.getContextData().get("SSOLOGIN")!=null){
				
				sbf.append("<hd:LOGIN_TYPE>").append(ctx.getContextData().get("SSOLOGIN")).append("</hd:LOGIN_TYPE>\n");
			}else{
				
				sbf.append("<hd:LOGIN_TYPE>").append("").append("</hd:LOGIN_TYPE>\n");
			}

			sbf.append("<hd:ISMULTIREC>Y</hd:ISMULTIREC>\n");

			if(channelId != null && channelId.equals("U")){
				
				/* Bugzilla ticket 1325 - start */
				sbf.append("<hd:LOGIN_FLAG>").append("3").append("</hd:LOGIN_FLAG>\n");
				
				sbf.append("<hd:CHANNEL_ID>").append(ctx.getContextData().get("CHANNEL_ID").toString()).append("</hd:CHANNEL_ID>\n");
				/* Bugzilla ticket 1325 - end */
				
				sbf.append("<hd:USER_ID>").append(ctx.getContextData().get("SMS_DEVICEID").toString()).append("</hd:USER_ID>\n");
				
				sbf.append("<hd:USER_PRINCIPAL>").append(ctx.getContextData().get("BANK_ID").toString() + "." + vrmid).append("</hd:USER_PRINCIPAL>\n");

				sbf.append("<hd:CORP_PRINCIPAL>").append(ctx.getContextData().get("BANK_ID").toString()).append("</hd:CORP_PRINCIPAL>\n");

				sbf.append("<hd:ACCESS_CODE>").append(vrmid_secret).append("</hd:ACCESS_CODE>\n");

				sbf.append("<hd:STATEMODE>").append(cm.getSessionData("USSD_STATE_MODE").toString()).append("</hd:STATEMODE>\n");

				sbf.append("<hd:FORM_ID>").append(cm.getSessionData("USSD_FORM_ID").toString()).append("</hd:FORM_ID>\n");

			}else{
				//USER_PRINCIPAL is set taking data from context
				/***
				 * MBK_008 SelfEnrollment enhancement start
				 */
				if(ctx.getContextData().get("USER_PRINCIPAL")==null && ctx.getContextData().get("CORP_PRINCIPAL")==null)
				{
					
					//User Type mapping
					sbf.append("<hd:LOGIN_FLAG>").append("2").append("</hd:LOGIN_FLAG>\n");
					
					sbf.append("<hd:CHANNEL_ID>").append("I").append("</hd:CHANNEL_ID>\n");
					// USER_PRINCIPAL is set taking data from context
					sbf.append("<hd:USER_PRINCIPAL>").append(vrmid).append("</hd:USER_PRINCIPAL>\n");

					// CORP_PRINCIPAL is set taking data from context/
					sbf.append("<hd:CORP_PRINCIPAL>").append(ctx.getContextData().get("BANK_ID").toString()).append("</hd:CORP_PRINCIPAL>\n");

					// ACCESS Code is set taking data from context
					sbf.append("<hd:ACCESS_CODE>").append(vrmid_secret).append("</hd:ACCESS_CODE>\n");
					
					sbf.append("<hd:STATEMODE>N</hd:STATEMODE>\n");

					sbf.append("<hd:FORM_ID>").append("").append("</hd:FORM_ID>\n");
				}else{
					
					//User Type mapping
					sbf.append("<hd:LOGIN_FLAG>").append("1").append("</hd:LOGIN_FLAG>\n");
					
					sbf.append("<hd:CHANNEL_ID>").append(ctx.getContextData().get("CHANNEL_ID").toString()).append("</hd:CHANNEL_ID>\n");
					
					sbf.append("<hd:USER_PRINCIPAL>").append(ctx.getContextData().get("USER_PRINCIPAL").toString()).append("</hd:USER_PRINCIPAL>\n");
	
					//CORP_PRINCIPAL is set taking data from context/
					sbf.append("<hd:CORP_PRINCIPAL>").append(ctx.getContextData().get("CORP_PRINCIPAL").toString()).append("</hd:CORP_PRINCIPAL>\n");
	
					//ACCESS Code is set taking data from context
					sbf.append("<hd:ACCESS_CODE>").append("").append("</hd:ACCESS_CODE>\n");
					
					sbf.append("<hd:STATEMODE>Y</hd:STATEMODE>\n");

					sbf.append("<hd:FORM_ID>").append(cm.getSessionData("EBANKING_FORM_ID").toString()).append("</hd:FORM_ID>\n");
						
				}
			}
			/* Bugzilla ticket 1325 - start - moved to the else condition above */
//			sbf.append("<hd:STATEMODE>Y</hd:STATEMODE>\n");

//			sbf.append("<hd:FORM_ID>").append(cm.getSessionData("EBANKING_FORM_ID").toString()).append("</hd:FORM_ID>\n");
			/* Bugzilla ticket 1325 - end */
			/***
			 * MBK_008 SelfEnrollment enhancement start
			 */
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

			reqStr = sbf.toString();
		}
		catch (Exception e) {
			//e.printStackTrace();		//checkmarx fix for TOL 894644
			LogManager.logError(cm, e);
			throw new MessageTransformerException();
		}
		requestHostMessage.setMessage(reqStr);
		requestHostMessage.setCacheManager(cm);
		return requestHostMessage;
	}

}