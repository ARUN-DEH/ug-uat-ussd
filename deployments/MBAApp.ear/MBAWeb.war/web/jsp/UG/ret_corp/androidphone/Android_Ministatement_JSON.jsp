<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{
	"transactions": [
	<mba:choose>
		<mba:when test="${cm.cache['NO_TRANSACTIONS_FOUND'] eq 'Y'}">
		</mba:when>
		<mba:otherwise>
					<mba:forEach items="${ValueObject1}" var="miniStatement" varStatus="loop" >
					<mba:choose>					
					<mba:when test='${loop.last}'>
					{
							"date": "<mba:out value="${miniStatement.transactionDate}"/>",
							"dateTime": "<mba:out value="${miniStatement.transactionDateTime}"/>",
							"remarks" : "<mba:out value="${miniStatement.transactionRemarks}"/>",
							"amountType" : "<mba:out value="${miniStatement.amountType}"/>",
							"amount": "<mba:out value="${miniStatement.amount}"/>",
							"instrumentID": "<mba:out value="${miniStatement.instrumentId}"/>",
							"referenceID": "<mba:out value="${miniStatement.lastTxnId}"/>",
							"index":"${loop.index}",
							"runningBalance":"<mba:out value="${miniStatement.transactionBalance}"/>"
					}
					</mba:when>
					<mba:otherwise>
					{
							"date": "<mba:out value="${miniStatement.transactionDate}"/>",
							"dateTime": "<mba:out value="${miniStatement.transactionDateTime}"/>",
							"remarks" : "<mba:out value="${miniStatement.transactionRemarks}"/>",
							"amountType" : "<mba:out value="${miniStatement.amountType}"/>",
							"amount": "<mba:out value="${miniStatement.amount}"/>",
							"instrumentID": "<mba:out value="${miniStatement.instrumentId}"/>",
							"referenceID": "<mba:out value="${miniStatement.lastTxnId}"/>",
							"index":"${loop.index}",
							"runningBalance":"<mba:out value="${miniStatement.transactionBalance}"/>"
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
		</mba:otherwise>
	</mba:choose>
	],
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}