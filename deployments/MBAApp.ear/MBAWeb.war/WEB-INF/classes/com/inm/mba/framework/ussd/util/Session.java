package com.inm.mba.framework.ussd.util;

import com.infosys.mbanking.common.util.DBConnectionHelper;
import com.inm.mba.framework.ussd.Screen;
import com.inm.mba.framework.ussd.USSDSession;
import com.inm.mba.framework.ussd.util.ApplicationConstants;
import com.inm.mba.framework.ussd.util.ApplicationNonFatalException;
import com.inm.mba.framework.ussd.util.Session;
import com.inm.mba.framework.ussd.util.SessionInfo;
import com.inm.mba.framework.ussd.util.SessionKey;
import com.inm.mba.framework.ussd.util.USSDSessionDAO;
import java.io.Serializable;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.Date;
import java.util.HashMap;
import javax.servlet.http.HttpServletRequest;

public class Session implements Serializable {
	private static final long serialVersionUID = 1L;

	public USSDSession searchForSession(HttpServletRequest paramHttpServletRequest,
			HashMap<Integer, Screen> paramHashMap) throws SQLException {
		Connection connection = null;
		USSDSession uSSDSession = null;
		try {

			connection = DBConnectionHelper.getConnection();
			USSDSessionDAO uSSDSessionDAO = new USSDSessionDAO(connection);
			SessionInfo sessionInfo = null;
			SessionKey sessionKey = new SessionKey();
			sessionKey.setMobileNo(paramHttpServletRequest.getParameter("source"));
			try {
				sessionInfo = uSSDSessionDAO.findByPrimaryKey(sessionKey);
				if (sessionInfo != null && !sessionInfo.getSessionId().trim()
						.equals(paramHttpServletRequest.getParameter("sessionId"))) {
					USSDSession uSSDSession1 = new USSDSession(paramHttpServletRequest, paramHashMap);
					uSSDSession1.setCreationTime(new Date());
					uSSDSession1 = refreshSession(uSSDSession1, ApplicationConstants.FALSE);
					if (sessionInfo.getFreeText1() != null) {
						uSSDSession1.setLangId(sessionInfo.getFreeText1());
					} else {
						uSSDSession1.setLangId("EN");
					}
					return uSSDSession1;
				}
			} catch (ApplicationNonFatalException applicationNonFatalException) {
				if (applicationNonFatalException.getErrorCode() == ApplicationConstants.RECORD_DOESNOT_EXISTS)
					return null;
			}
			uSSDSession = new USSDSession(paramHttpServletRequest, paramHashMap);
			uSSDSession = constructUSSDSession(uSSDSession, sessionInfo);
			if (null != sessionInfo.getFreeText1() && !"".equalsIgnoreCase(sessionInfo.getFreeText1())) {
				uSSDSession.setLangId(sessionInfo.getFreeText1());
			} else {
				uSSDSession.setLangId("EN");
			}
		} catch (Exception sQLException) {
			DBConnectionHelper.closeConnection(connection);
			System.err.println("Exception: " + sQLException.getMessage());
			sQLException.printStackTrace();
			try {
				System.out.println(":::::::::: connection.isClosed() :::::::::::" + connection.isClosed());
				if (!connection.isClosed()) {
					System.out.println(":::::::::: Closing connection :::::::::::");
					DBConnectionHelper.closeConnection(connection);
				}
			} catch (SQLException sQLException1) {
				System.out.println(":::::::::: Error while closing connection :::::::::::");
				sQLException1.printStackTrace();
			}
		} finally {
			try {
				System.out.println(":::::::::: connection.isClosed() :::::::::::" + connection.isClosed());
				if (!connection.isClosed()) {
					System.out.println(":::::::::: Closing connection :::::::::::");
					DBConnectionHelper.closeConnection(connection);
				}
			} catch (SQLException sQLException) {
				System.out.println(":::::::::: Error while closing connection :::::::::::");
				sQLException.printStackTrace();
			}
		}

		return uSSDSession;
	}

	public USSDSession createSession(HttpServletRequest paramHttpServletRequest, HashMap<Integer, Screen> paramHashMap)
			throws SQLException {
		USSDSession uSSDSession = new USSDSession(paramHttpServletRequest, paramHashMap);
		uSSDSession.setCreationTime(new Date());
		Connection connection = null;
		try {
			connection = DBConnectionHelper.getConnection();
			USSDSessionDAO uSSDSessionDAO = new USSDSessionDAO(connection);
			SessionInfo sessionInfo = constructSessionInfo(uSSDSession);
			SessionKey sessionKey = new SessionKey();
			sessionKey.setMobileNo(paramHttpServletRequest.getParameter("source"));
			sessionKey.setSessionId(paramHttpServletRequest.getParameter("sessionId"));
			sessionKey.setBankId(paramHttpServletRequest.getParameter("bankId"));
			sessionInfo.setValidSession(ApplicationConstants.TRUE);
			sessionInfo.setCreationTime(new Timestamp((new Date()).getTime()));
			sessionInfo.setRModTime(new Timestamp((new Date()).getTime()));
			try {
				uSSDSessionDAO.delete(sessionKey);
				sessionInfo = uSSDSessionDAO.create(sessionInfo);
			} catch (ApplicationNonFatalException applicationNonFatalException) {
				if (applicationNonFatalException.getErrorCode() == ApplicationConstants.RECORD_DOESNOT_EXISTS)
					return null;
			}
			uSSDSession = constructUSSDSession(uSSDSession, sessionInfo);
			if (null != sessionInfo.getFreeText1() && !"".equalsIgnoreCase(sessionInfo.getFreeText1())) {
				uSSDSession.setLangId(sessionInfo.getFreeText1());
			} else {
				uSSDSession.setLangId("EN");
			}
		} catch (Exception sQLException) {
			DBConnectionHelper.closeConnection(connection);
			System.err.println("Exception: " + sQLException.getMessage());
			sQLException.printStackTrace();
			try {
				System.out.println(":::::::::: connection.isClosed() :::::::::::" + connection.isClosed());
				if (!connection.isClosed()) {
					System.out.println(":::::::::: Closing connection :::::::::::");
					DBConnectionHelper.closeConnection(connection);
				}
			} catch (SQLException sQLException1) {
				System.out.println(":::::::::: Error while closing connection :::::::::::");
				sQLException1.printStackTrace();
			}
		} finally {
			try {
				System.out.println(":::::::::: connection.isClosed() :::::::::::" + connection.isClosed());
				if (!connection.isClosed()) {
					System.out.println(":::::::::: Closing connection :::::::::::");
					DBConnectionHelper.closeConnection(connection);
				}
			} catch (SQLException sQLException) {
				System.out.println(":::::::::: Error while closing connection :::::::::::");
				sQLException.printStackTrace();
			}
		}
		return uSSDSession;
	}

	public USSDSession refreshSession(USSDSession paramUSSDSession, boolean paramBoolean) throws SQLException {
		Connection connection = null;
		SessionInfo sessionInfo = null;
		try {
			connection = DBConnectionHelper.getConnection();

			USSDSessionDAO uSSDSessionDAO = new USSDSessionDAO(connection);
			sessionInfo = constructSessionInfo(paramUSSDSession);
			sessionInfo.setValidSession(ApplicationConstants.TRUE);
			if (null != paramUSSDSession.getLangId() && !"".equalsIgnoreCase(paramUSSDSession.getLangId())) {
				sessionInfo.setFreeText1(paramUSSDSession.getLangId());
			} else {
				sessionInfo.setFreeText1("EN");
			}
			sessionInfo.setRModTime(new Timestamp((new Date()).getTime()));
			SessionKey sessionKey = new SessionKey();
			sessionKey.setMobileNo(paramUSSDSession.getMobileNo());
			sessionKey.setSessionId(paramUSSDSession.getSessionId());
			sessionKey.setBankId(paramUSSDSession.getBankId());
			try {
				sessionInfo = uSSDSessionDAO.store(sessionKey, sessionInfo, paramBoolean);
			} catch (ApplicationNonFatalException applicationNonFatalException) {
				if (applicationNonFatalException.getErrorCode() == ApplicationConstants.RECORD_DOESNOT_EXISTS)
					return null;
			}
		} catch (Exception sQLException) {
			DBConnectionHelper.closeConnection(connection);
			System.err.println("Exception: " + sQLException.getMessage());
			sQLException.printStackTrace();
			try {
				System.out.println(":::::::::: connection.isClosed() :::::::::::" + connection.isClosed());
				if (!connection.isClosed()) {
					System.out.println(":::::::::: Closing connection :::::::::::");
					DBConnectionHelper.closeConnection(connection);
				}
			} catch (SQLException sQLException1) {
				System.out.println(":::::::::: Error while closing connection :::::::::::");
				sQLException1.printStackTrace();
			}
		} finally {
			try {
				System.out.println(":::::::::: connection.isClosed() :::::::::::" + connection.isClosed());
				if (!connection.isClosed()) {
					System.out.println(":::::::::: Closing connection :::::::::::");
					DBConnectionHelper.closeConnection(connection);
				}
			} catch (SQLException sQLException) {
				System.out.println(":::::::::: Error while closing connection :::::::::::");
				sQLException.printStackTrace();
			}
		}
		return constructUSSDSession(paramUSSDSession, sessionInfo);
	}

	public boolean clearSession(SessionKey paramSessionKey) throws SQLException {
		Connection connection = null;
		try {
			connection = DBConnectionHelper.getConnection();

			USSDSessionDAO uSSDSessionDAO = new USSDSessionDAO(connection);
			try {
				uSSDSessionDAO.delete(paramSessionKey);
			} catch (ApplicationNonFatalException applicationNonFatalException) {
				if (applicationNonFatalException.getErrorCode() == ApplicationConstants.RECORD_DOESNOT_EXISTS)
					return false;
			}
		} catch (Exception sQLException) {
			DBConnectionHelper.closeConnection(connection);
			System.err.println("Exception: " + sQLException.getMessage());
			sQLException.printStackTrace();
			try {
				System.out.println(":::::::::: connection.isClosed() :::::::::::" + connection.isClosed());
				if (!connection.isClosed()) {
					System.out.println(":::::::::: Closing connection :::::::::::");
					DBConnectionHelper.closeConnection(connection);
				}
			} catch (SQLException sQLException1) {
				System.out.println(":::::::::: Error while closing connection :::::::::::");
				sQLException1.printStackTrace();
			}
		} finally {
			try {
				System.out.println(":::::::::: connection.isClosed() :::::::::::" + connection.isClosed());
				if (!connection.isClosed()) {
					System.out.println(":::::::::: Closing connection :::::::::::");
					DBConnectionHelper.closeConnection(connection);
				}
			} catch (SQLException sQLException) {
				System.out.println(":::::::::: Error while closing connection :::::::::::");
				sQLException.printStackTrace();
			}
		}
		return true;
	}

	private USSDSession constructUSSDSession(USSDSession paramUSSDSession, SessionInfo paramSessionInfo) {
		System.out.println("USSD Session param in consdtuctUSSDSession: " + paramUSSDSession);
		System.out.println("USSD paramSessionInfo in consdtuctUSSDSession: " + paramSessionInfo);
		paramUSSDSession.setMobileNo(paramSessionInfo.getMobileNo());
		paramUSSDSession.setUserOptions(paramSessionInfo.getUserOptions());
		for (String str1 : paramSessionInfo.getServiceParams().keySet()) {
			String str2 = (String) paramSessionInfo.getServiceParams().get(str1);
			paramUSSDSession.addServiceParameter(str1, str2);
		}
		paramUSSDSession.setSessionId(paramSessionInfo.getSessionId());
		paramUSSDSession.setIsAuthenticated(paramSessionInfo.isAuthenticated());
		paramUSSDSession.setCreationTime(paramSessionInfo.getCreationTime());
		paramUSSDSession.setRecordsPerPage(paramSessionInfo.getRecordsPerPage());
		paramUSSDSession.setServiceError(paramSessionInfo.isServiceError());
		paramUSSDSession.setFormId(paramSessionInfo.getFormId());
		paramUSSDSession.setEbankingSessionId(paramSessionInfo.getEbankingSessionId());
		paramUSSDSession.setCurrentScreenId(paramSessionInfo.getCurrentScreenId());
		paramUSSDSession.setCurrentPageNumber(paramSessionInfo.getCurrentPageNumber());
		paramUSSDSession.setPages(paramSessionInfo.getPages());
		paramUSSDSession.setUserDateFormat(paramSessionInfo.getUserDateFormat());
		paramUSSDSession.setIndividualId(paramSessionInfo.getIndividualId());
		paramUSSDSession.setActualUserID(paramSessionInfo.getActualUserId());
		paramUSSDSession.setActualUssdPIN(paramSessionInfo.getActualUssdPin());
		if (null != paramSessionInfo.getFreeText1() && !"".equalsIgnoreCase(paramSessionInfo.getFreeText1()))
			paramUSSDSession.setLangId(paramSessionInfo.getFreeText1());
		if (null != paramSessionInfo.getBankId() && !"".equalsIgnoreCase(paramSessionInfo.getBankId()))
			paramUSSDSession.setBankId(paramSessionInfo.getBankId());
		return paramUSSDSession;
	}

	private SessionInfo constructSessionInfo(USSDSession paramUSSDSession) {
		SessionInfo sessionInfo = new SessionInfo();
		System.out.println("USSD sessionInfo in constructSessionInfo: " + sessionInfo);
		System.out.println("USSD paramUSSDSession in constructSessionInfo: " + paramUSSDSession);
		sessionInfo.setMobileNo(paramUSSDSession.getMobileNo());
		sessionInfo.setUserOptions(paramUSSDSession.getUserOptions());
		sessionInfo.setServiceParams(paramUSSDSession.getServiceParameters());
		sessionInfo.setSessionId(paramUSSDSession.getSessionId());
		sessionInfo.setAuthenticated(paramUSSDSession.isAuthenticatedSession());
		sessionInfo.setCreationTime(new Timestamp(paramUSSDSession.getCreationTime().getTime()));
		sessionInfo.setRecordsPerPage(paramUSSDSession.getRecordsPerPage());
		sessionInfo.setServiceError(paramUSSDSession.isServiceError());
		sessionInfo.setFormId(paramUSSDSession.getFormId());
		sessionInfo.setEbankingSessionId(paramUSSDSession.getEbankingSessionId());
		sessionInfo.setCurrentScreenId(paramUSSDSession.getCurrentScreenId());
		sessionInfo.setCurrentPageNumber(paramUSSDSession.getCurrentPageNumber());
		sessionInfo.setPages(paramUSSDSession.getPages());
		sessionInfo.setUserDateFormat(paramUSSDSession.getUserDateFormat());
		sessionInfo.setIndividualId(paramUSSDSession.getIndividualId());
		sessionInfo.setActualUserId(paramUSSDSession.getActualUserID());
		sessionInfo.setActualUssdPin(paramUSSDSession.getActualUssdPIN());
		if (null != paramUSSDSession.getLangId() && !"".equalsIgnoreCase(paramUSSDSession.getLangId()))
			sessionInfo.setFreeText1(paramUSSDSession.getLangId());
		if (null != paramUSSDSession.getBankId() && !"".equalsIgnoreCase(paramUSSDSession.getBankId()))
			sessionInfo.setBankId(paramUSSDSession.getBankId());
		return sessionInfo;
	}
	
}
