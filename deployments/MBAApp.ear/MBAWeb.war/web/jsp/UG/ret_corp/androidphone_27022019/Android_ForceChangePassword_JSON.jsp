<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
{
	<mba:set var="weak"  value="${requestScope['UI_CACHE_MANAGER'].cache['WEAK_PWD_RULE']}" />
	<mba:set var="fair"  value="${requestScope['UI_CACHE_MANAGER'].cache['FAIR_PWD_RULE']}" />
	<mba:set var="strong"  value="${requestScope['UI_CACHE_MANAGER'].cache['STRONG_PWD_RULE']}" />
	<mba:set var="ironClad"  value="${requestScope['UI_CACHE_MANAGER'].cache['VSTRONG_PWD_RULE']}" />
    "pwdFields":"<mba:out name="PWD_FIELDS" object="cache"/>",
   
    "rules" :[
	{
	
	
	            "weak": { 
                "char":"${fn:split(weak,'\\|')[0]}", 
                "specials":"${fn:split(weak,'\\|')[1]}",
                "digits": "${fn:split(weak,'\\|')[2]}" 
            }, 
            
             "fair": { 
                "char":"${fn:split(fair,'\\|')[0]}", 
                "specials":"${fn:split(fair,'\\|')[1]}",
                "digits": "${fn:split(fair,'\\|')[2]}" 
            }, 
            
             "strong": { 
                "char":"${fn:split(strong,'\\|')[0]}", 
                "specials":"${fn:split(strong,'\\|')[1]}",
                "digits": "${fn:split(strong,'\\|')[2]}" 
            }, 
            
            "ironclad":{ 
                "char":"${fn:split(ironClad,'\\|')[0]}", 
                "specials":"${fn:split(ironClad,'\\|')[1]}",
                "digits": "${fn:split(ironClad,'\\|')[2]}" 
            },
            
	
	 "minLengthOfPassword":"<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>"	
	}
	],

   "forceLoginPassword":"<mba:out name="LGIN_PWD_EXP" object="cache"/>",
    "forceTxnPassword":"<mba:out name="TXN_PWD_EXP" object="cache"/>",
	"errorMessage":"<mba:out name="EXPIRED" object="cache"/>",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"		
}