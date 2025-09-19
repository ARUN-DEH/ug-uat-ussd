<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<mba:set var="index" value="${ACCOUNT_IDX}"/>

{
	"transactionList": [
		<mba:forEach items="${DETAILED_STATMENT}" var="TransHistoryArray" varStatus="loop" >
		<mba:choose>					
		<mba:when test='${loop.last}'>
		{
				"transactionDate": "<mba:out value="${TransHistoryArray.txnDate}"/>",
				"date": "<mba:out value="${TransHistoryArray.txnDate}"/>",
				"dateTime": "<mba:out value="${TransHistoryArray.transactionDateTime}"/>",
				"transactionRemarks": "<mba:out value="${TransHistoryArray.transRemarks}"/>",
				"remarks": "<mba:out value="${TransHistoryArray.transRemarks}"/>",
				"transactionAmtType": "<mba:out value="${TransHistoryArray.amtType}"/>",
				"amountType": "<mba:out value="${TransHistoryArray.amtType}"/>",
				"transactionAmount": "<mba:out value="${TransHistoryArray.amount}"/>",
				"amount": "<mba:out value="${TransHistoryArray.amount}"/>",
				"instrumentID": "<mba:out value="${TransHistoryArray.instrumentId}"/>",
				"transactionIndex":"<mba:out value="${loop.index}"/>",
				"index":"<mba:out value="${loop.index}"/>",
				"runningBalance": "<mba:out value="${TransHistoryArray.transBalance}"/>"
		}
		</mba:when>
		<mba:otherwise>
		{
				"transactionDate": "<mba:out value="${TransHistoryArray.txnDate}"/>",
				"date": "<mba:out value="${TransHistoryArray.txnDate}"/>",
				"dateTime": "<mba:out value="${TransHistoryArray.transactionDateTime}"/>",
				"transactionRemarks": "<mba:out value="${TransHistoryArray.transRemarks}"/>",
				"remarks": "<mba:out value="${TransHistoryArray.transRemarks}"/>",
				"transactionAmtType": "<mba:out value="${TransHistoryArray.amtType}"/>",
				"amountType": "<mba:out value="${TransHistoryArray.amtType}"/>",
				"transactionAmount": "<mba:out value="${TransHistoryArray.amount}"/>",
				"amount": "<mba:out value="${TransHistoryArray.amount}"/>",
				"instrumentID": "<mba:out value="${TransHistoryArray.instrumentId}"/>",
				"transactionIndex":"<mba:out value="${loop.index}"/>",
				"index":"<mba:out value="${loop.index}"/>",
				"runningBalance": "<mba:out value="${TransHistoryArray.transBalance}"/>"
		},
		</mba:otherwise>
		</mba:choose>
		</mba:forEach>
		],
	"sessKey": "<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam": "<mba:mbparam/>"
}