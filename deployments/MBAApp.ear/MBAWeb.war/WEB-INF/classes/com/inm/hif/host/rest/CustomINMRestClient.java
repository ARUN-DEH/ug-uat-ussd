package com.inm.hif.host.rest;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.UnsupportedEncodingException;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.URISyntaxException;
import java.net.URL;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Map;
import java.util.Properties;
import java.util.UUID;
import java.util.logging.Level;

import org.json.JSONException;
import org.json.JSONObject;

import com.infosys.mba.framework.common.logging.LogManager;
import com.infosys.mba.framework.cachemanager.ICacheManager;
import com.infosys.mba.framework.common.ApplicationCache;
import com.infosys.mba.framework.common.IContext;
import com.infosys.mba.framework.common.MBAConstants;
import com.infosys.mba.framework.common.MBArchConstant;
import com.infosys.mba.framework.common.exception.CriticalException;
import com.infosys.mba.framework.common.exception.FatalException;
import com.infosys.mba.framework.commonweb.context.OpContext;
import com.infosys.mba.framework.security.CryptManager;
import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.radien6.subframework.integration.model.HostMessage;
import com.infosys.radien6.subframework.integration.model.impl.HostMessageImpl;

public class CustomINMRestClient {

	public Properties properties;

	public synchronized void setProperties(Properties pProperties) {
		properties = pProperties;
	}

	/**
	 * This method is responsible for fetching the bearer token.
	 * 
	 * @param context
	 * @param pHostMessage
	 * @return
	 * @throws CriticalException
	 */
	public String getBearerToken(OpContext context, HostMessage pHostMessage) throws CriticalException {

		HostMessageImpl reqObj = (HostMessageImpl) pHostMessage;
		ICacheManager cm = reqObj.getCacheManager();

		String tokenCallResponse = "";
		JSONObject responseJson = new JSONObject();
		String token = "";

		try {
			tokenCallResponse = invoke(context, pHostMessage, "POST", null);
			responseJson = new JSONObject(tokenCallResponse);
			JSONObject response = (JSONObject) responseJson.get("response_msg");
			token = (String) response.get("access_token");
			System.out.println("::::::::: Token " + token);
			System.out.println( "::::::::: Token " + token);
		} catch (Exception e) {
			e.printStackTrace();
			LogManager.logError(context, e);
			throw new CriticalException(context, "Error while fetching Bearer token", 0);
		}

		return token;
	}

	/**
	 * This method is responsible for posting the request to third party system.
	 * 
	 * @param context
	 * @param pHostMessage
	 * @param REQUEST_METHOD
	 * @param bearerToken
	 * @return
	 * @throws JSONException
	 */
	public String invoke(OpContext context, HostMessage pHostMessage, String REQUEST_METHOD, String bearerToken)
			throws JSONException {
		try {
			HostMessageImpl reqObj = (HostMessageImpl) pHostMessage;
			ICacheManager cm = reqObj.getCacheManager();

			String bankId = context.getContextData().get("BANK_ID").toString();
			String langId = context.getContextData().get("LANGUAGE_ID").toString();
			String channelId = context.getContextData().get("CHANNEL_ID").toString();
			String loginFlag = "1";// context.getContextData().get("USER_TYPE").toString();
			String loginType = "1";// context.getContextData().get("SSOLOGIN").toString();
			String userId = context.getContextData().get("SMS_DEVICEID").toString();
			String corpPrincipal = context.getContextData().get("SMS_DEVICEID").toString();
			String accessCode = null;
			if (null != cm.getSessionData("actualUssdPin"))
				accessCode = cm.getSessionData("actualUssdPin").toString();
			System.out.println(":::::::::: PIN " + accessCode);

			String vrmid = FilePropertyManager.getProperty("MB_VRM_ID", MBArchConstant.ME_PROPERTIES,
					bankId.toString());
			String vrmid_secret = FilePropertyManager.getProperty("MB_VRM_ID_SECRET", MBArchConstant.ME_PROPERTIES,
					bankId.toString());
			if (vrmid_secret != null && vrmid != null) {
				vrmid_secret = CryptManager.decrypt(vrmid_secret);
			} else {
				throw new FatalException(null, null,
						"MB_VRM_ID/MB_VRM_ID_SECRET not maintained in data/ME/bankId/bankConfig.properties");
			}

			HttpURLConnection urlConn = null;
			String opData = null;
			String response = null;
			String endpointURL = null;
			String responseString = null;

			BufferedWriter writer = null;
			OutputStream os = null;

			try {

				if (bearerToken == null) {
					endpointURL = prepareAuthURL(pHostMessage);
				} else {
					endpointURL = prepareURL(pHostMessage);
				}

				int connectTimeOut = Integer.parseInt(properties.getProperty("CONNECT_TIMEOUT"));
				int readTimeOut = Integer.parseInt(properties.getProperty("REQUEST_TIMEOUT"));

				String requestMessage = "";
				String clientId = "";
				String clientSecret = "";
				String grantType = "";

				// Read the property values from PRPM
				/*
				 * clientId = ApplicationCache.getPRPM("DEH_CLIENT_ID", cm); clientSecret =
				 * ApplicationCache.getPRPM("DEH_CLIENT_SECRET", cm); grantType =
				 * ApplicationCache.getPRPM("DEH_GRANT_TYPE", cm);
				 */
				clientId = FilePropertyManager.getProperty("CLIENT_ID", MBAConstants.MBANKING_PROPERTIES_FILE)
						.toString();
				clientSecret = FilePropertyManager.getProperty("CLIENT_SECRET", MBAConstants.MBANKING_PROPERTIES_FILE)
						.toString();
				grantType = FilePropertyManager.getProperty("GRANT_TYPE", MBAConstants.MBANKING_PROPERTIES_FILE)
						.toString();

				urlConn = (HttpURLConnection) (new URL(endpointURL)).openConnection();

				urlConn.setReadTimeout(readTimeOut);
				urlConn.setConnectTimeout(connectTimeOut);
				urlConn.setAllowUserInteraction(false);
				urlConn.setDoOutput(true);
				urlConn.setUseCaches(false);
				urlConn.setRequestMethod(REQUEST_METHOD);

				if (bearerToken == null) {
					HashMap<String, String> reqMap = new HashMap<String, String>();
					reqMap.put("client_id", clientId);
					reqMap.put("client_secret", clientSecret);
					reqMap.put("grant_type", grantType);
					reqMap.put("LOGIN_TYPE", loginType);
					reqMap.put("channel_id", channelId);
					reqMap.put("bank_id", bankId);
					if (accessCode != null && !"".equals(accessCode)) {
						reqMap.put("username", userId);
						reqMap.put("password", accessCode);
					} else {
						reqMap.put("username", vrmid);
						reqMap.put("password", vrmid_secret);
					 } 
					reqMap.put("language_id", langId);
					requestMessage = getDataString(reqMap);

					urlConn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
				}

				// If we already have the Token
				if (bearerToken != null) {

					urlConn.setRequestProperty("Content-Type", (String) cm.get("CONTENT_TYPE"));
					urlConn.setRequestMethod((String) cm.get("REQUEST_METHOD"));
					urlConn.setRequestProperty("Authorization", bearerToken);

					if (!REQUEST_METHOD.toString().equalsIgnoreCase("GET")) {
						requestMessage = (String) cm.get("REQUEST_BODY");
						if (requestMessage == null || "null".equalsIgnoreCase(requestMessage)) {
							requestMessage = "";
						}

						String channelContext = (String) cm.get("ChannelContext");
						if (null != channelContext && !"null".equalsIgnoreCase(channelContext)
								&& channelContext.length() > 0) {
							urlConn.setRequestProperty("ChannelContext", channelContext);
							cm.put("ChannelContext", "");
						}

					}
				}

				System.out.println("::::::::: Request string " + requestMessage);

				if (!REQUEST_METHOD.toString().equalsIgnoreCase("GET") && requestMessage.length() != 0) {

					try (DataOutputStream wr = new DataOutputStream(urlConn.getOutputStream())) {
						wr.writeBytes(requestMessage);
						wr.flush();
						wr.close();
					} catch (Exception e) {
						e.printStackTrace();
						LogManager.logError(context, e);
					}
				}

				BufferedReader in = new BufferedReader(new InputStreamReader(urlConn.getInputStream()));
				StringBuffer strBuff = new StringBuffer();

				// Parse the Response
				while ((opData = in.readLine()) != null) {
					responseString = String.valueOf(opData);
					strBuff.append(responseString);
				}

				if (bearerToken != null) {
					response = strBuff.toString();
				}

				if (bearerToken == null) {
					response = strBuff.toString();
				}
				System.out.println("::::::::::::: Response String: " + response);

			} catch (MalformedURLException e) {
				e.printStackTrace();
				LogManager.logError(context, e);

			} catch (IOException e) {
				e.printStackTrace();
				LogManager.logError(context, e);
				return "{\"response_status\": \"" + urlConn.getResponseCode() + "\", \"response_msg\":"
				+ urlConn.getHeaderField("ChannelContext") + "}";
			} catch (Exception e) {
				e.printStackTrace();
				LogManager.logError(context, e);
				return "{\"response_status\": \"" + urlConn.getResponseCode() + "\", \"response_msg\":"
						+ urlConn.getHeaderField("ChannelContext") + "}";
			} finally {
				if (urlConn != null) {
					urlConn.disconnect();
				}
				if (os != null) {
					try {
						os.close();
					} catch (IOException e) {
						e.printStackTrace();
						LogManager.logError(context, e);
						throw new CriticalException(context, e.getLocalizedMessage(), 0);
					}
				}
				if (writer != null) {
					try {
						os.close();
					} catch (IOException e) {
						e.printStackTrace();
						LogManager.logError(context, e);
						throw new CriticalException(context, e.getLocalizedMessage().toString(), 0);
					}
				}
			}

			if (response != null)
				return "{\"response_status\": \"200\", \"response_msg\":" + response + "}";
		} catch (Exception e) {
			e.printStackTrace();
			LogManager.logError(context, e);
		}
		return null;
	}

	private String getDataString(HashMap<String, String> params) throws UnsupportedEncodingException {
		StringBuilder result = new StringBuilder();
		boolean first = true;
		for (Map.Entry<String, String> entry : params.entrySet()) {
			if (first)
				first = false;
			else
				result.append("&");
			result.append(URLEncoder.encode(entry.getKey(), "UTF-8"));
			result.append("=");
			result.append(URLEncoder.encode(entry.getValue(), "UTF-8"));
		}
		return result.toString();
	}

	public String get(OpContext context, HostMessage pHostMessage, String bearerToken) throws CriticalException {

		String responseString = null;

		try {

			responseString = invoke(context, pHostMessage, "GET", bearerToken);

		} catch (Exception e) {
			e.printStackTrace();
			LogManager.logError(context, e);
			throw new CriticalException(context, "FEBAHF0099", "JSON on HTTP transmission to["
					+ properties.getProperty("BASE_URL") + properties.getProperty("END_POINT_URL") + "] failed.", 1532,
					e);
		}

		return responseString;
	}

	public String post(OpContext context, HostMessage pHostMessage, String bearerToken) throws CriticalException {

		String responseString = null;

		try {

			responseString = invoke(context, pHostMessage, "POST", bearerToken);

		} catch (Exception e) {
			e.printStackTrace();
			LogManager.logError(context, e);
			throw new CriticalException(context, "FEBAHF0046", "JSON on HTTP transmission to["
					+ properties.getProperty("BASE_URL") + properties.getProperty("END_POINT_URL") + "] failed.", 1526,
					e);

		}

		return responseString;

	}

	public String put(OpContext context, HostMessage pHostMessage, String bearerToken) throws CriticalException {

		String responseString = null;

		try {

			responseString = invoke(context, pHostMessage, "PUT", bearerToken);

		} catch (Exception e) {
			e.printStackTrace();
			LogManager.logError(context, e);
			throw new CriticalException(context, "FEBAHF0098", "JSON on HTTP transmission to["
					+ properties.getProperty("BASE_URL") + properties.getProperty("END_POINT_URL") + "] failed.", 1531,
					e);
		}
		return responseString;
	}

	public String delete(OpContext context, HostMessage pHostMessage, String bearerToken) throws CriticalException {

		String responseString = null;

		try {
			responseString = invoke(context, pHostMessage, "DELETE", bearerToken);

		} catch (Exception e) {
			e.printStackTrace();
			LogManager.logError(context, e);
			throw new CriticalException(context, "FEBAHF0100", "JSON on HTTP transmission to["
					+ properties.getProperty("BASE_URL") + properties.getProperty("END_POINT_URL") + "] failed.", 1532,
					e);
		}
		return responseString;
	}

	private String prepareURL(HostMessage pHostMessage) throws MalformedURLException, URISyntaxException {
		HostMessageImpl reqObj = (HostMessageImpl) pHostMessage;
		ICacheManager cm = reqObj.getCacheManager();
		String sURL = properties.getProperty("BASE_URL");
		String urlPath = (String) cm.get("END_POINT_URL");
		if (urlPath != null)
			sURL = String.valueOf(sURL) + urlPath;
		validateURI(sURL);
		return sURL;
	}

	private String prepareAuthURL(HostMessage pHostMessage) throws MalformedURLException, URISyntaxException {
		String sURL = properties.getProperty("BASE_URL");
		String urlPath = properties.getProperty("AUTH_END_POINT_URL");
		if (urlPath != null)
			sURL = String.valueOf(sURL) + urlPath;
		validateURI(sURL);
		return sURL;
	}

	private void validateURI(String url) throws MalformedURLException, URISyntaxException {
		URL u = null;
		try {
			u = new URL(url);
		} catch (MalformedURLException e) {
			throw e;
		}
		try {
			u.toURI();
		} catch (URISyntaxException e) {
			e.printStackTrace();
			System.out.println( e);
			throw e;
		}
	}

	public String getRestCorrelationId(OpContext hostContext) {
		UUID globalUUID = UUID.randomUUID();
		return globalUUID.toString();
	}

}
