<%@ include file="CommonInclude.jsp"%>

<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

<mba:set var="selectedTxn" value="${SELECTEDAPPROVALTXNS}"></mba:set>
<mba:set var="txnDet" value="${TXNDET}"></mba:set>
<mba:set var="txnRule" value="${TXNRULE}"></mba:set>
<mba:set var="totalamount"  value="${selectedTxn.amount}" />
				
{	
	"message":"<mba:out name="SUCCESS_MESSAGE" object="cache"/>",
	"extnRef":"<mba:out name="EXT_REF_NO" object="cache"/>",
	<mba:choose>
	<mba:when test="${selectedTxn.transType eq 'PMT'}">
	"destinationId":"<mba:out value="${txnDet.destDetail}" />",
	</mba:when>
	<mba:otherwise>
	"destinationId":"<mba:out value="${txnDet.destId}"/>",
	</mba:otherwise>
	</mba:choose>
	
	"fromAccount":"<mba:out value="${txnDet.initorAccount}"/>",
	"txnDate": "<mba:out value="${selectedTxn.txnDate}"/>",
	"txnAmount":"${fn:split(totalamount,'\\|')[1]}",
	"txnCurrency":"<mba:out value="${txnDet.txnCrn}"/>",
	"refId": "<mba:out value="${selectedTxn.refId}"/>",
		
	<mba:choose>
	<mba:when test="${txnDet.freqType eq 'R'}">
	"frequencyType":"Recurring",
	"frequency":"<mba:out value="${txnDet.recFreq}"/>",
	"noOfInstallments":"<mba:out value="${txnDet.noOfInstallments}"/>",
	</mba:when>
	<mba:otherwise>
	"frequencyType":"One Time",
	</mba:otherwise>
	</mba:choose>
	
	"noOfEntries": "<mba:out value="${selectedTxn.entries}"/>",
	"entryId":"<mba:out value="${txnDet.entryId}"/>",
	"status":"Pending for my approval",
	"markedForStop":"<mba:out value="${txnDet.markedForStopStats}"/>",
	"approvalRule":"<mba:out value="${txnRule.ruleAuthority}"/>",
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
			
			
}