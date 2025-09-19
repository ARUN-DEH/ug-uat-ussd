<%@ include file="CommonInclude.jsp"%>
{
"beneficiaryList" : [
	
	<mba:forEach items="${BENF_LIST}" var="variable" varStatus="position">
			{
				"benfNickName":"<mba:out value="${variable.beneficiaryNickName}"/>",
				"benfId": "<mba:out value="${variable.beneficiaryId}"  />",
				"benfIdentifier":"<mba:out value="${variable.bankIdentifier}"/>",
				"payeeListId":"<mba:out value="${variable.payeeListId}"/>",
				"benfCurr":"<mba:out value="${variable.cpCurrency}"/>",
				"benfAccNum":"<mba:out value="${variable.beneficiaryAccountNumber}"/>",
				"entityType":"<mba:out value="${variable.cpEntityId}"/>"
			}${position.last?'':',' }
		</mba:forEach>

			],
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}