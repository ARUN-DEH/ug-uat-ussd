<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>

{
<mba:set var="NewRegisteredChannels" value="${NEW_REG_FLAVORS}"/>
<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>

<mba:choose>
	<mba:when test="${BUILD_TYPE ne 'null' && cfn:containsIgnoreCase(BUILD_TYPE, 'Pwd')}">
		<mba:set var="setPwdChannel" value="MobileAppPwdBuild"/>
	</mba:when>
	<mba:otherwise>
		<mba:set var="setPwdChannel" value="MobileAppMpinBuild"/>
	</mba:otherwise>
</mba:choose>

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

<mba:if test="${not empty NewRegisteredChannels}">						
"enabledChannelList":
[
<mba:set var="regCounter" value="0"/>
<mba:set var="regListSize" value="${cfn:length(NewRegisteredChannels)}"/>

	<mba:forEach items="${CHANNAL_ARRAY}" var="channel" varStatus="counter">
	<mba:if test="${NewRegisteredChannels.contains(channel.getChannal_code())}">
				{
					"channelName":"<mba:out value="${channel.getChannal_Name()}"/>"
					<mba:set var="regCounter" value="${regCounter + 1}"/>
				}${regCounter eq regListSize ? '' : ','}
	</mba:if>
	</mba:forEach>
],
</mba:if>

<mba:if test="${not empty NewDeRegisteredChannels}">					

"disabledChannelList":
[
<mba:set var="deRegCounter" value="0"/>
<mba:set var="deRegListSize" value="${cfn:length(NewDeRegisteredChannels)}"/>

	<mba:forEach items="${CHANNAL_ARRAY}" var="channel" varStatus="counter">
	<mba:if test="${NewDeRegisteredChannels.contains(channel.getChannal_code())}">
				{
					"channelName":"<mba:out value="${channel.getChannal_Name()}"/>"
					<mba:set var="deRegCounter" value="${deRegCounter + 1}"/>
				}${deRegCounter eq deRegListSize ? '' : ','}
	</mba:if>
	</mba:forEach>
],
</mba:if>
	
<mba:choose>
	<mba:when test="${NewDeRegisteredChannels.contains('G')}">
		"logout":"true",
	</mba:when>
		<mba:otherwise>
		"logout":"false",
		</mba:otherwise>
</mba:choose>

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

<mba:if test="${not empty NewRegisteredChannels && NewRegisteredChannels.size()!=0}">
<mba:choose>
	<mba:when test="${NewRegisteredChannels.contains('U') && NewRegisteredChannels.contains('S')}">
	"setPwdChannel":"SMSUSSD",
	"setPwdFlag":"true",
	</mba:when>
	<mba:when test="${NewRegisteredChannels.contains('U') && !NewRegisteredChannels.contains('S')}">
	"setPwdChannel":"USSD",
	"setPwdFlag":"true",
	</mba:when>
	<mba:when test="${!NewRegisteredChannels.contains('U') && NewRegisteredChannels.contains('S')}">
	"setPwdChannel":"SMS",
	"setPwdFlag":"true",
	</mba:when>
	<mba:otherwise>
	"setPwdChannel":"${setPwdChannel}",
	"setPwdFlag":"false",
	"setTxnPwdFlag":"${setTxnPwd}",
	</mba:otherwise>
</mba:choose>
</mba:if>

"auth":"<mba:authorization/>",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}