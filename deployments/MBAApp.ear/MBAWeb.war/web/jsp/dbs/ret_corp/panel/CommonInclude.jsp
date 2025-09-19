<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="com.infosys.mba.framework.cachemanager.ICacheManager" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<mba:setLocale value="${sessionScope.MBLocale}" scope="session" />
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<%@ taglib prefix="cfn" uri="http://java.sun.com/jsp/jstl/functions" %>
<mba:setBundle basename="conf.multilingual.ret_corp.Messages" scope="application" />
<mba:set var="MBPanel_DateFormat"><mba:message key="MBPanel_DateFormat"/></mba:set>
<mba:include/>
