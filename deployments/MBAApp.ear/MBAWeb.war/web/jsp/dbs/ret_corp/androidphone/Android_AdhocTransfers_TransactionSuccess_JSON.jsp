<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{
"adhocTransferResponse":"${ValueObject7}",

"fromAccount":"<mba:out name="FROM_ACCOUNT" object="cache" entity="ACCOUNTID"/>",
			
					
					
					"beneficiary":"<mba:out name="Beneficiary" object="cache"/>",

					
					"beneficiaryaccountNo":"<mba:out name="CREDIT_ACCOUNT" object="cache" entity="PAYEEACCOUNTID"/>",
					
					"networkDisplay":"<mba:out name="NETWORK_DISPLAY" object="cache"/>",
					
					"beneficiaryBank":"<mba:out name="BENEFICIARY_BANK" object="cache"/>",
					
					<mba:cget var="freqType" name="REC_FREQ"/>
        			<mba:set var="freqDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'MDMF',freqType)}" />
            		"recFreq":"${freqDesc}",
				 <mba:cget var="holCrit" name="HOL_CRIT"/>
            		<mba:set var="holCritDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'HOL',holCrit)}" />
            		"holCrit":"${holCritDesc}",
					
					"amount":"<mba:out name="AMT_CUR_DISP" object="cache"/>",
					
				
					"txnDate":"<mba:out name="TXN_DATE_DISPLAY" object="cache"/>",
					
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

	
					"remarks":"<mba:out name="REMARKS" object="cache"/>",

"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}
