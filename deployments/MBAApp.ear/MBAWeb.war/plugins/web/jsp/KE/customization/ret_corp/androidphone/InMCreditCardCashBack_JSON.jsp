<%@ include file="CommonInclude.jsp" %>
{

		"creditCardList": [		
				<mba:choose>
				<mba:when test="${empty(ValueObject4)}">
				</mba:when>
				<mba:otherwise>
				
					<mba:forEach items="${ValueObject4}" var="accounts" varStatus="position">			
					<mba:choose>					
					<mba:when test='${position.last}'>
					{			
						"creditcardNumber":"<mba:out value="${accounts.accId}" entity="CREDITCARDNO"/>",
						"index":"<mba:out value="${position.index}"/>"
					}
					</mba:when>
					<mba:otherwise>
					{			
						"creditcardNumber":"<mba:out value="${accounts.accId}" entity="CREDITCARDNO"/>",
					    "index":"<mba:out value="${position.index}"/>"
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>				
				</mba:choose>
				],

			
			
		"Vochertype" :  [
	<mba:forEach items="${VOUCHER_TYPE}" var="draftTypeVariable" varStatus="draftTypePosition">
			{
				"Vochertype":"<mba:out value="${draftTypeVariable.description}"  />",
				"index":"<mba:out value="${draftTypeVariable.code}" />"
			}${draftTypePosition.last?'':',' }
		</mba:forEach>
			] ,
	            "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	            "mbParam":"<mba:mbparam/>"
			

				
}