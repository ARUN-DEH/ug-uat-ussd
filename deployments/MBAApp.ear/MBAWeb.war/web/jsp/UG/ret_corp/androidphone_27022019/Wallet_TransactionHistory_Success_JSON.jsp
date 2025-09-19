<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<mba:set var="index" value="${ACCOUNT_IDX}"/>

{
	"transactionList": [
		<mba:forEach items="${TRANSACTION_RECORDS}" var="TransHistoryArray" varStatus="loop" >
		<mba:choose>					
		<mba:when test='${loop.last}'>
		{
				"transactionDate": "<mba:out value="${TransHistoryArray.TXNDATE}"/>",
				"transactionRemarks": "<mba:out value="${TransHistoryArray.TRANSREMARKS}"/>",
				"transactionAmtType": "<mba:out value="${TransHistoryArray.AMTTYPE}"/>",
				"transactionAmount": "<mba:out value="${TransHistoryArray.AMOUNT}"/>",
				"transactionIndex":"<mba:out value="${loop.index}"/>"
		}
		</mba:when>
		<mba:otherwise>
		{
				"transactionDate": "<mba:out value="${TransHistoryArray.TXNDATE}"/>",
				"transactionRemarks": "<mba:out value="${TransHistoryArray.TRANSREMARKS}"/>",
				"transactionAmtType": "<mba:out value="${TransHistoryArray.AMTTYPE}"/>",
				"transactionAmount": "<mba:out value="${TransHistoryArray.AMOUNT}"/>",
				"transactionIndex":"<mba:out value="${loop.index}"/>"
		},
		</mba:otherwise>
		</mba:choose>
		</mba:forEach>
		],
	"sessKey": "<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam": "<mba:mbparam/>"
}