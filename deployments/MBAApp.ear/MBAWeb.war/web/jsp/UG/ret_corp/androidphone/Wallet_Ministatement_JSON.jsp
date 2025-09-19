<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{
	"transactions": [
	<mba:choose>
		<mba:when test="${empty(TRANSACTION_RECORDS)}">
		</mba:when>
		<mba:otherwise>
					<mba:forEach items="${TRANSACTION_RECORDS}" var="miniStatement" varStatus="loop" >
					<mba:choose>					
					<mba:when test='${loop.last}'>
					{
							"date": "<mba:out value="${miniStatement.TRANSACTIONDATE}"/>",
							"remarks" : "<mba:out value="${miniStatement.TRANSACTIONREMARKS}"/>",
							"amountType" : "<mba:out value="${miniStatement.AMOUNTTYPE}"/>",
							"amount": "<mba:out value="${miniStatement.AMOUNT}"/>"
							
							
					}
					</mba:when>
					<mba:otherwise>
					{
							"date": "<mba:out value="${miniStatement.TRANSACTIONDATE}"/>",
							"remarks" : "<mba:out value="${miniStatement.TRANSACTIONREMARKS}"/>",
							"amountType" : "<mba:out value="${miniStatement.AMOUNTTYPE}"/>",
							"amount": "<mba:out value="${miniStatement.AMOUNT}"/>"
							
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