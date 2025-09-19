<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

{
			<mba:cget name="EXISTING_DEVICE" var="exDev" />
			<mba:cget name="CLIENT_ID" var="cdeviceID" />
			<mba:cget name="DEVICE_TYPE" var="dtype" />
			<mba:cget name="isTouchIDWorkFlow" var="isTouchIdEnabled" />
		
<mba:if test="${empty isTouchIdEnabled}">
		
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
		
		<mba:choose>
		<mba:when test="${not empty exDev}">
						"deviceName":"<mba:out value="${exDev[1]}" />",		
		</mba:when>
		<mba:otherwise>
						"deviceName":"<mba:out value="${dtype}" />_<mba:out value="${cdeviceID}" />",
		</mba:otherwise>
		</mba:choose>
		
		"deviceId":"<mba:out value="${cdeviceID}" />",
				
"mpinRules":[
	{
		"minLength":"<mba:out name="MIN_LENGTH_OF_MPIN" object="cache"/>",
		"maxLength":"<mba:out name="MAX_LENGTH_OF_MPIN" object="cache"/>",
		"splCharMandatory":"<mba:out name="MPIN_SPECIAL_CHAR_MANDATORY" object="cache"/>",
		"splCharset":"<mba:out name="MPIN_SPECIAL_CHARSET" object="cache"/>",
		"digitMandatory":"<mba:out name="MPINDIGITMAND" object="cache"/>",
		"numericPatternExclude":"<mba:out name="MPIN_NUMERIC_PATTERN_EXCLUDE" object="cache"/>",
		"alphaMandatory":"<mba:out name="MPINALPHAMAND" object="cache"/>",
		"charactersCaseType":"<mba:out name="MPIN_CHARACTERS_CASE_TYPE" object="cache"/>",
		"alphaPatternExclude":"<mba:out name="MPIN_ALPHA_PATTERN_EXCLUDE" object="cache"/>",
		"fourDistinctChar":"<mba:out name="MPINFOURCHARMAND" object="cache"/>",
		"maxMpinHistory":"<mba:out name="RET_MAX_MPIN_IN_HISTORY" object="cache"/>",
		"isNumericOnly":"<mba:out name="ISNUMERICONLY" object="cache"/>"
	}
],

</mba:if>

"License":[
			{
				"userId":"<mba:out name="LICENSE_USERID" object="cache" />",			
				"clientId":"<mba:out name="LICENSE_CLIENTID" object="cache" />",		
				"seed":"<mba:out name="LICENSE_SEED" object="cache" />"
			}		
		],
		
"sessKey" :"<mba:out name="SESSION_KEY" object="cache"/>",

"mbParam":"<mba:mbparam/>"

}
	