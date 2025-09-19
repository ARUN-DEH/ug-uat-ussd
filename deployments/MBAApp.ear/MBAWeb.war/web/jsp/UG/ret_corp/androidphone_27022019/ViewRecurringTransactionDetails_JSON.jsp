<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{
	<mba:set var="txnRecords" value="${RecurringTxnDetailsREC}"/>			
							"noOfInstallments":"<mba:out value="${txnRecords.noOfInstallments}"/>",
							"recFreq":"<mba:out name="REC_FREQ" object="cache"/>",
							<mba:set var="recFreq" value="${txnRecords.recurringFrequency}"/>
		<mba:set var="recurringFrequencyDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'MDMF',recFreq)}" />
							"recurringFrequency":"${recurringFrequencyDesc}",
							"nDays":"<mba:out value="${txnRecords.noOfDays}"/>",
							"existingFreqType":"R",
							"selectedHolidayCriteria":"<mba:out value="${txnRecords.holidayCriteria}"/>",
							"selectedHolCriteriaDesc":"<mba:out name="HolidayCriteria" object="cache"/>",							
							"selectedNetworkId":"<mba:out value="${txnRecords.network}"/>",
							"selectedNetworkIdDesc":"<mba:out name="NETWORK_DESC" object="cache"/>",
							"enteredRemarks":"<mba:out value="${txnRecords.remarks}"/>",	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
	
	}

	
	