<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="com.infosys.mba.framework.cachemanager.ICacheManager" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<mba:include/>


<%
/* 	CacheManager added here so that it is available to all jsp's including this file.<Review Comment:13:SEP:2012-Sowmya>*/
	ICacheManager cm = (ICacheManager) request.getAttribute("UI_CACHE_MANAGER");
	
	
%>
<mba:include/>
