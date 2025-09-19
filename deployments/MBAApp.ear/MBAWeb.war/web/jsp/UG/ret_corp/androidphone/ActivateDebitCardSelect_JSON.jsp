<%@ include file="CommonInclude.jsp"%>
{
	"accountNumber": "<mba:out value="${ValueObject1[account_input2].accountNumber}" entity="ACCOUNTID" />",
	
	"debitCardList" : [
	
		<mba:forEach items="${ValueObject3}" var="variable" varStatus="position">
		<mba:choose>
			<mba:when test='${position.last}'>
			{
				"debitCardIndex": "<mba:out value="${position.index}"  />",
				"debitCardNumber": "<mba:out value="${variable}"  entity="DEBITCARDNO" />"
			}
			</mba:when>
			<mba:otherwise>
			{
					
		       	"debitCardIndex": "<mba:out value="${position.index}"  />",
				"debitCardNumber": "<mba:out value="${variable}"  entity="DEBITCARDNO" />"
				       	
	       	},
		</mba:otherwise>
		</mba:choose>
		</mba:forEach>

			],
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}