<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{
	
	"transferBeneficiaryResponse":"<mba:out name="MESSAGE_DESCRIPTION" object="cache"/>",
	
	<mba:set var="account" value="${ValueObject8}"></mba:set>			
		
					"accountID":"<mba:out value="${account.accountNumber}" entity="ACCOUNTID"/>",
					
	<mba:set var="beneficiary" value="${ValueObject9}"></mba:set>
	
					"beneficaryNickName":"<mba:out value="${beneficiary.beneficiaryNickName}"/>",
					
					"entryAmount":"<mba:out name="ENTRY_AMT" object="cache"/>",
					
	
	<mba:set var="exchange" value="${ValueObject6}"></mba:set>

	<mba:set var="dummyVal" value=""></mba:set>

	<mba:choose>

	<mba:when test="${exchange != dummyVal}">

					
					"exchangeRate":"<mba:out name="EXCHANGE_RATE" object="cache"/>",
					
	
	</mba:when>

</mba:choose>

			
					"txnCurrency":"<mba:out name="TXN_CRN" object="cache"/>",

					
					"networkID":"<mba:out name="NETWORK_ID" object="cache"/>",

					"txnDate":"<mba:out name="TXN_DATE_DISPLAY" object="cache"/>",
					
					<mba:cget var="freqType" name="REC_FREQ"/>
        			<mba:set var="freqDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'MDMF',freqType)}" />
            		"recFreq":"${freqDesc}",
            		
            		"holCrit":"<mba:out name="HOL_CRIT_DISPLAY" object="cache"/>",

					"remarks":"<mba:out name="REMARKS" object="cache"/>",
					
					"notificationDetailsList":[
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL1}",
            "notificationAddress": "${NOTIFICATION_ADDRESS1}"
			},
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL2}",
            "notificationAddress": "${NOTIFICATION_ADDRESS2}"
			},
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL3}",
            "notificationAddress": "${NOTIFICATION_ADDRESS3}"
			},
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL4}",
            "notificationAddress": "${NOTIFICATION_ADDRESS4}"
			},
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL5}",
            "notificationAddress": "${NOTIFICATION_ADDRESS5}"
			},
			{
			"notificationChannel": "${NOTIFICATION_CHANNEL6}",
            "notificationAddress": "${NOTIFICATION_ADDRESS6}"
			}				
],	
			
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	
}