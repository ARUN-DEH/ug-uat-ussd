<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="com.infosys.mba.framework.cachemanager.ICacheManager" %>
<%@ page import="com.infosys.mba.framework.common.logging.LogManager;" %>
<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<mba:include/>

<%
System.out.println("hi..............");
	ICacheManager cm = ((com.infosys.mba.framework.controller.StackManager)session.getAttribute("MBA_STACK")).peek().getCacheManager();


%>