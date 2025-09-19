<%@ include file="CommonInclude.jsp"%>
{
	"accountNumber": "<mba:out value="${ValueObject1[account_input_atmpin].accountNumber}" entity="ACCOUNTID" />",
	"accountNickname":"<mba:out value="${ValueObject1[account_input_atmpin].accountNickName}" />",
	"reasonsList" : [
		<mba:forEach items="${PINR}" var="variable" varStatus="position">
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