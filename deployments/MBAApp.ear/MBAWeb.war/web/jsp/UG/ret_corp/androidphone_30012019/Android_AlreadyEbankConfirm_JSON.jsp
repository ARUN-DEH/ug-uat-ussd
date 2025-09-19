<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>

{
<mba:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<mba:set var="channels" value="${CHANNAL_ARRAY}"/>	
<mba:set var="CorpId"  value="${requestScope['UI_CACHE_MANAGER'].cache['CorpId']}" />

<mba:choose>
	<mba:when test="${not empty channels}">	
	"txnPwdText":"false",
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

	</mba:when>

	<mba:otherwise>
			"message":"${alreadyEBUserMessage}",
	</mba:otherwise>
	</mba:choose>

	<mba:if test="${buildtype eq 'OTP'}">	
			"regenerateOTPTimeoutInSeconds":120,
			"SMSOTPMessage":"<mba:out name="SMS_ON_SCREEN" object="cache"/>",
			"txnPwdText":"true",
	</mba:if>
	"userId":"${CorpId}",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}