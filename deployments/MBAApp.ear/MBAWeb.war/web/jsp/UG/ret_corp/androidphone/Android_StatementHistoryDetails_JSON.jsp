<%@ include file="CommonInclude.jsp" %>


<mba:set var="miniStatement" value="${DETAILED_STATMENT}"/>	
<mba:set var="i" value="${SELECT_ID}"></mba:set>
{

    "transactionId" : "<mba:out value="${SELECT_ID}"/>",
    "transactionDate": "<mba:out value="${miniStatement[i].txnDate}"/>",
    "referenceID": "-",
    "valueDate" : "<mba:out value="${miniStatement[i].valueDate}"/>",
    "transactionRemarks" : "<mba:out value="${miniStatement[i].transRemarks}"/>",
    "transactionAmount" : "<mba:out value="${miniStatement[i].amount}"/>",
    "transactionType" : "<mba:out value="${miniStatement[i].amtType}"/>",
    
	<mba:choose>
		<mba:when test="${not empty (miniStatement[i].instrumentId)}">
		"instrumentId" : "<mba:out value="${miniStatement[i].instrumentId}"/>",
		</mba:when>
	</mba:choose>
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}