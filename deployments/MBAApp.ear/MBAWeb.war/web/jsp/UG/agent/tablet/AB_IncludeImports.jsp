<%@page import="com.infosys.mba.framework.cachemanager.ICacheManager"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"	pageEncoding="UTF-8"%>
<%@ taglib uri="AB_Response" prefix="mbaParams"%>
<%@ taglib uri="AB_Fmt" prefix="fmt"%>
<%@ taglib prefix="mba" uri="/mba.tld"%>
<fmt:setLocale value="en" scope="application" />
<fmt:setBundle basename="conf.multilingual.Messages" scope="application" />
<mba:include />
<mbaParams:include />
	<% 
		System.out.println("1"); 
   %>