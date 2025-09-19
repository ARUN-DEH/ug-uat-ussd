<%@ include file="CommonInclude.jsp"%>
{
	
	"accountsList" : [
	
		<mba:forEach items="${ValueObject1}" var="variable" varStatus="position">
			{
				"accountIndex": "<mba:out value="${position.index}"  />",
					"accountNickName": "<mba:out value="${variable.accountNickName}"  />",
					"accountNumber": "<mba:out value="${variable.accountNumber}" entity="ACCOUNTID" />",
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
	"reasonsList" : [
			<mba:forEach items="${RBAD}" var="variable" varStatus="position">
				<mba:choose>
				<mba:when test='${position.last}'>
				{
					"reasonIndex":"<mba:out value="${position.index}"  />",
					"reasonDescription":"<mba:out value="${variable.description}" />"
				}
				</mba:when>
				<mba:otherwise>
				{					
		       		"reasonIndex":"<mba:out value="${position.index}"  />",
					"reasonDescription":"<mba:out value="${variable.description}" />"				       	
	       		},
			</mba:otherwise>
			</mba:choose>
			</mba:forEach>

			],
	
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}