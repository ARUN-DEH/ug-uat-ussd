<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{
<mba:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

<mba:set var="weak"  value="${requestScope['UI_CACHE_MANAGER'].cache['WEAK_PWD_RULE']}" />
	<mba:set var="fair"  value="${requestScope['UI_CACHE_MANAGER'].cache['FAIR_PWD_RULE']}" />
	<mba:set var="strong"  value="${requestScope['UI_CACHE_MANAGER'].cache['STRONG_PWD_RULE']}" />
	<mba:set var="ironClad"  value="${requestScope['UI_CACHE_MANAGER'].cache['VSTRONG_PWD_RULE']}" />
    "pwdFields":"<mba:out name="PWD_FIELDS" object="cache"/>",
   
    "rules" :[
	{
	            "weak": { 
                "char":"${cfn:split(weak,'\\|')[0]}", 
                "specials":"${cfn:split(weak,'\\|')[1]}",
                "digits": "${cfn:split(weak,'\\|')[2]}" 
            }, 
            
             "fair": { 
                "char":"${cfn:split(fair,'\\|')[0]}", 
                "specials":"${cfn:split(fair,'\\|')[1]}",
                "digits": "${cfn:split(fair,'\\|')[2]}" 
            }, 
            
             "strong": { 
                "char":"${cfn:split(strong,'\\|')[0]}", 
                "specials":"${cfn:split(strong,'\\|')[1]}",
                "digits": "${cfn:split(strong,'\\|')[2]}" 
            }, 
            
            "ironclad":{ 
                "char":"${cfn:split(ironClad,'\\|')[0]}", 
                "specials":"${cfn:split(ironClad,'\\|')[1]}",
                "digits": "${cfn:split(ironClad,'\\|')[2]}" 
            },
            
	 "minLengthOfPassword":"<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>"	
	}
	],

	<mba:set var="setTxnPwd"  value="false" />

	<mba:if test="${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TRAN_AUTH_MODE_CHANNEL_G') eq 'TPWD'}" >
	<mba:set var="setTxnPwd"  value="true" />
"transactionPasswordRules":[
{
		"minLength":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TPWD_MIN_LENGTH_OF_PASSWORD')}",
		"maxLength":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TPWD_MAX_LENGTH_OF_PASSWORD')}",
		"splCharMandatory":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TPWD_PWD_SPECIAL_CHAR_MANDATORY')}",
		<mba:set var="escapedJSONData"  value="${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TPWD_PWD_SPECIAL_CHARSET')}" />	
		"splCharset":"${fn:escapeJSONData(escapedJSONData)}",
		"digitMandatory":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TPWD_PWDDIGITMAND')}",
		"numericCharactersExclude":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TPWD_PWD_NUM_CHARACTERS_EXCLUDE')}",
		"alphaMandatory":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TPWD_PWDALPHAMAND')}",
		"charactersCaseType":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TPWD_PWD_CHARACTERS_CASE_TYPE')}",
		"alphaCharactersExclude":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TPWD_PWD_ALPHA_CHARACTERS_EXCLUDE')}",
		"fourDistinctChar":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TPWD_PWDFOURCHARMAND')}",
		"uniqueCharacterRequired":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TPWD_PASSWORD_UNIQUE_CHAR_REQD')}"
	}
],

</mba:if>

"loginPasswordRules":[
{
		"minLength":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SPWD_MIN_LENGTH_OF_PASSWORD')}",
		"maxLength":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SPWD_MAX_LENGTH_OF_PASSWORD')}",
		"splCharMandatory":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SPWD_PWD_SPECIAL_CHAR_MANDATORY')}",
		<mba:set var="escapedJSONData"  value="${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SPWD_PWD_SPECIAL_CHARSET')}" />	
		"splCharset":"${fn:escapeJSONData(escapedJSONData)}",
		"digitMandatory":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SPWD_PWDDIGITMAND')}",
		"numericCharactersExclude":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SPWD_PWD_NUM_CHARACTERS_EXCLUDE')}",
		"alphaMandatory":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SPWD_PWDALPHAMAND')}",
		"charactersCaseType":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SPWD_PWD_CHARACTERS_CASE_TYPE')}",
		"alphaCharactersExclude":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SPWD_PWD_ALPHA_CHARACTERS_EXCLUDE')}",
		"fourDistinctChar":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SPWD_PWDFOURCHARMAND')}",
		"uniqueCharacterRequired":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SPWD_PASSWORD_UNIQUE_CHAR_REQD')}"
	}
],	
	<mba:if test="${buildtype eq 'OTP'}">
	
			"License":[
			{
				"userId":"<mba:out name="LICENSE_USERID" object="cache" />",			
				"clientId":"<mba:out name="LICENSE_CLIENTID" object="cache" />",		
				"seed":"<mba:out name="LICENSE_SEED" object="cache" />"
			}		
		],		
			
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
"setTxnPwd":"${setTxnPwd}",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}