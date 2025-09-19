<%@include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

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

    <mba:fpmtc property="WEAK_PWD_RULE" fileName="mBanking.properties"/>
	<mba:set var="weak"  value="${WEAK_PWD_RULE}" />
	<mba:fpmtc property="FAIR_PWD_RULE" fileName="mBanking.properties"/>
	<mba:set var="fair"  value="${FAIR_PWD_RULE}" />
	<mba:fpmtc property="STRONG_PWD_RULE" fileName="mBanking.properties"/>
	<mba:set var="strong"  value="${STRONG_PWD_RULE}" />
	<mba:fpmtc property="VSTRONG_PWD_RULE" fileName="mBanking.properties"/>
	<mba:set var="ironClad"  value="${VSTRONG_PWD_RULE}" />
   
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
            
	 "minLengthOfPassword":""	
	}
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
<mba:if test="${fn:getPRPM(requestScope['UI_CACHE_MANAGER'],'TRAN_AUTH_MODE_CHANNEL_G') eq 'TPWD'}" >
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

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"

}