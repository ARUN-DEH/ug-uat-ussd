<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
<mba:cget name="Channal_List_CheckBox" var="channelSelected" />
<mba:choose>
<mba:when test="${not empty channelSelected && (fn:contains(channelSelected,'S') || fn:contains(channelSelected,'U')) && not empty isFinalChannel && isFinalChannel eq 'false'}">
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

 <mba:cget name="NEXT_CHANNEL_PAGE" var="flag" />
    
    "setPwdForChannel": [ 
    <mba:choose>
    <mba:when test="${flag eq 'SMSUSSD' }">
    "USSD" , "SMS"
    </mba:when>
    <mba:when test="${flag eq 'USSD' }">
    "SMS"
    </mba:when>
    <mba:when test="${flag eq 'SMS' }">
    "USSD"
    </mba:when>
    </mba:choose>
    ],
    
</mba:when>
<mba:when test="${(empty channelSelected)  || (not empty isFinalChannel && isFinalChannel eq 'true') || channelSelected eq ',I,'}">
<mba:cget name="SELF_ENROLL_ACCOUNT_LIST" var="accountData" />

	"accountList":
[
<mba:forEach items="${accountData}" var="accounts" varStatus="position">
	{
	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
        "accountIndex":${position.index},
	    "accountNumberUnmasked":"<mba:out value="${accounts.accountNumber}" />",
		"accountType":"<mba:out value="${accounts.accountType}"/>", 
		"accountStatus":"<mba:out value="${accounts.statusAcc}"/>"
	}${!position.last ? ',' : ''}
</mba:forEach>

],

<mba:if test="${empty accountData || fn:length(accountData) <= 0}">
    "message":"${SELF_ENROLL_SUCCESS}",
</mba:if>

</mba:when>

<mba:when test="${not empty channelSelected && channelSelected eq 'G' && not empty ALREADY_EB_FLOW && ALREADY_EB_FLOW eq 'YES'}">
    "message":"${SELF_ENROLL_SUCCESS}",
</mba:when>

<mba:when test="${not empty channelSelected && fn:containsIgnoreCase(channelSelected, 'I')}">
    "message":"${SELF_ENROLL_SUCCESS}",
</mba:when>

</mba:choose>

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}