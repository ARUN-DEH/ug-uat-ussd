<%@ include file="CommonInclude.jsp"%>
{
"accountsList" : [
	
	<mba:forEach items="${ValueObject1}" var="variable" varStatus="position">
			{
				"accountIndex":"<mba:out value="${position.index}"  />",
				"accountId": "<mba:out value="${variable.accountNumber}"  />",
				"accountNumber":"<mba:out value="${variable.accountNumber}" entity="ACCOUNTID" />",
				"accountNickname":"<mba:out value="${variable.accountNickName}" />",
				<mba:choose>
					<mba:when test="${not empty PRIMARY_ACCOUNTID && variable.accountNumber  eq PRIMARY_ACCOUNTID}">
						"selected":"true"
					</mba:when>
					<mba:otherwise>
						"selected":"false"
					</mba:otherwise>
				</mba:choose>
			}${position.last?'':',' }
		</mba:forEach>

			],
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}