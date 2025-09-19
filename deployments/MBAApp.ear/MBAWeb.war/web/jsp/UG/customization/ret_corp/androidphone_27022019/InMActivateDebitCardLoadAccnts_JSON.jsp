<%@ include file="CommonInclude.jsp"%>
{
	"accountsList" : [
	
		<mba:forEach items="${ValueObject1}" var="variable" varStatus="position">
		<mba:choose>
			<mba:when test='${position.last}'>
			{
				"accountIndex": "<mba:out value="${position.index}"  />",
				<mba:choose>
					<mba:when test="${not empty PRIMARY_ACCOUNTID && variable.accountNumber eq PRIMARY_ACCOUNTID}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"accountNumber": "<mba:out value="${variable.accountNumber}" entity="ACCOUNTID" />",
				"accountNickName": "<mba:out value="${variable.accountNickName}"  />"
			}
			</mba:when>
			<mba:otherwise>
			{
					
		       	"accountIndex": "<mba:out value="${position.index}"  />",
		       	<mba:choose>
					<mba:when test="${not empty PRIMARY_ACCOUNTID && variable.accountNumber eq PRIMARY_ACCOUNTID}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"accountNumber": "<mba:out value="${variable.accountNumber}" entity="ACCOUNTID" />",
				"accountNickName": "<mba:out value="${variable.accountNickName}"  />"
				       	
	       	},
		</mba:otherwise>
		</mba:choose>
		</mba:forEach>

			],
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}