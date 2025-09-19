<%@ include file="CommonInclude.jsp" %>

<mba:set var="i" value="${receiptPage}" />
{
 <mba:if test="${receiptPage eq 'accountsPage'}">
    <mba:set var="miniStatement" value="${ValueObject1}"/>	
	<mba:set var="i" value="${SELECT_ID}"></mba:set>	
	    "transactionId" : "<mba:out value="${SELECT_ID}"/>",
		"transactionDate": "<mba:out value="${miniStatement[i].transactionDate}"/>",
		"referenceID": "<mba:out value="${miniStatement[i].lastTxnId}"/>",
		"valueDate" : "<mba:out value="${miniStatement[i].valueDate}"/>",
		"transactionRemarks" : "<mba:out value="${miniStatement[i].transactionRemarks}"/>",
		"transactionAmount" : "<mba:out value="${miniStatement[i].amount}"/>",
		"transactionType" : "<mba:out value="${miniStatement[i].amountType}"/>",
		
		<mba:choose>
			<mba:when test="${not empty (miniStatement[i].instrumentId)}">
			"instrumentId" : "<mba:out value="${miniStatement[i].instrumentId}"/>",
			</mba:when>
		</mba:choose>
 </mba:if>
 <mba:if test="${receiptPage eq 'detailsPage'}">
    <mba:set var="miniStatement" value="${DETAILED_STATMENT}"/>	
	<mba:set var="i" value="${SELECT_ID}"></mba:set>	
	    "transactionId" : "<mba:out value="${SELECT_ID}"/>",
	    "transactionDate": "<mba:out value="${miniStatement[i].txnDate}"/>",    
	    "valueDate" : "<mba:out value="${miniStatement[i].valueDate}"/>",
	    "transactionRemarks" : "<mba:out value="${miniStatement[i].transRemarks}"/>",
	    "transactionAmount" : "<mba:out value="${miniStatement[i].amount}"/>",
	    "transactionType" : "<mba:out value="${miniStatement[i].amtType}"/>",
	    
		<mba:choose>
			<mba:when test="${not empty (miniStatement[i].instrumentId)}">
			"instrumentId" : "<mba:out value="${miniStatement[i].instrumentId}"/>",
			</mba:when>
		</mba:choose>
 </mba:if>
 
        "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
}