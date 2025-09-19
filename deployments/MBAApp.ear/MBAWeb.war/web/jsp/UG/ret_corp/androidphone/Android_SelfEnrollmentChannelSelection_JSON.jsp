<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{
	<mba:if test="${BUILD_TYPE eq 'OTP'}">
	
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

	<mba:set var="already_eb_flow"  value="${requestScope['UI_CACHE_MANAGER'].cache['ALREADY_EB_FLOW']}" />		   
	<mba:if test="${already_eb_flow ne 'YES'}">
	 "userId":"<mba:out name="USER_ID" object="cache"/>",
	 "SUC_MSG":"<mba:out name="SUC_MSG" object="cache"/>",
	</mba:if>

<mba:if test="${not empty CHANNAL_ARRAY}">
	"channelList":
	[ 
	<mba:forEach items="${CHANNAL_ARRAY}" var="channel" varStatus="counter">
		{
			"channelCode":"<mba:out value="${channel.getChannal_code()}"/>",						
		    "selectionStatus":"<mba:out value="${channel.getChannal_Selection_Status()}"/>",
			"channelName":"<mba:out value="${channel.getChannal_Name()}" />"
		}${!counter.last ? ',' : ''}
	</mba:forEach>
	],

	"smsRules":[
{
		"minLength":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_MIN_LENGTH_OF_PASSWORD')}",
		"maxLength":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_MAX_LENGTH_OF_PASSWORD')}",
		"splCharMandatory":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_PWD_SPECIAL_CHAR_MANDATORY')}",
		<mba:set var="escapedJSONData"  value="${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_PWD_SPECIAL_CHARSET')}" />	
		"splCharset":"${fn:escapeJSONData(escapedJSONData)}",
		"digitMandatory":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_PWDDIGITMAND')}",
		"numericCharactersExclude":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_PWD_NUM_CHARACTERS_EXCLUDE')}",
		"alphaMandatory":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_PWDALPHAMAND')}",
		"charactersCaseType":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_PWD_CHARACTERS_CASE_TYPE')}",
		"alphaCharactersExclude":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_PWD_ALPHA_CHARACTERS_EXCLUDE')}",
		"fourDistinctChar":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_PWDFOURCHARMAND')}",
		"uniqueCharacterRequired":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_PASSWORD_UNIQUE_CHAR_REQD')}",
		"isNumericOnly":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'SMSP_ONLY_NUMBERS_ALLOWED')}"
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

"ussdRules":[
{
		"pinRequired":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'USSD_PIN_AUTH_REQD')}",
		"pinLength":"${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'USSD_PIN_LENGTH')}"
	}
],

</mba:if>
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}