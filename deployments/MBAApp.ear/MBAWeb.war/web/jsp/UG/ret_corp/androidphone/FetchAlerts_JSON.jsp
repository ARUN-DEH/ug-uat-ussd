<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
"alertList":
[
<mba:forEach items="${sortedAlertsMap}" var="entry" varStatus="outerLoop">
       {
       		"alertCategory":"${entry.key}",
       		"subAlerts":[
    <mba:forEach items="${entry.value}" var="alertDetails" varStatus="loop">	
	{
		"alertCategoryDescription":"${alertDetails.ALERTCATEGORYDESCRIPTION}",
		"alertId":"${alertDetails.ALERTID}",	
		"alertDescription":"${alertDetails.ALERTDESCRIPTION}",
		"alertStatus":"${alertDetails.ALERTSTATUS}",
		"accountAlert":"${alertDetails.ACCOUNTALERT}",
		"accountNumber":"${alertDetails.UNIQUEID}",
		"maskedAccountNumber":"<mba:out value="${alertDetails.UNIQUEID}" entity="ACCOUNTID"/>",
		<mba:set value="${ACCOUNT_LIST[alertDetails.UNIQUEID]}" var="accountArray" />
		"nickName":"<mba:out value="${accountArray['Account_NickName']}" scope="session"/>",
		"amountAlert":"${alertDetails.AMOUNTALERT}",
		<mba:set var="amount"  value="${alertDetails.AMOUNT}" />
		"currencyValue":"${fn:split(amount,'\\|')[0]}",
		"amountValue":"${fn:split(amount,'\\|')[1]}",
		"alertParamName":"${alertDetails.ALRTPARAMNAME}",
		"numberOfDays":"${alertDetails.NUMOFDAYS}",
		"frequencyAlert":"${alertDetails.FREQUENCY}",
		"alertFrequency":"${alertDetails.ALERTFREQUENCYSTRING}",

		"alertDeliveryChannels":
		{
			"inboxAlert":"${alertDetails.INTERNETBANKING}",
			"emailAlert":"${alertDetails.EMAIL}",
			"smsAlert":"${alertDetails.SMS}",
			"voiceAlert":"${alertDetails.VOICE}",
			"faxAlert":"${alertDetails.FAX}"
		}
	}${!loop.last ? ',' : ''}
	</mba:forEach>
	]
	}${!outerLoop.last ? ',' : ''}
</mba:forEach>
], 
"auth":"<mba:authorization/>",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}