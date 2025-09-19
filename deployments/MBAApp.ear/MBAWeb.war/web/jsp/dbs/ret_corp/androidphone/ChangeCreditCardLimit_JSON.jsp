<%@ include file="CommonInclude.jsp" %>
{

		"ccList": [		
				<mba:choose>
				<mba:when test="${empty(ValueObject4)}">
				</mba:when>
				<mba:otherwise>
				
					<mba:forEach items="${ValueObject4}" var="accounts" varStatus="position">			
					<mba:choose>					
					<mba:when test='${position.last}'>
					{			
						"creditCardNo":"<mba:out value="${accounts.accId}" entity="CREDITCARDNO"/>",
						"index":"<mba:out value="${accounts.accId}" />|<mba:out value="${accounts.accountIndex}"/>"
					}
					</mba:when>
					<mba:otherwise>
					{			
						"creditCardNo":"<mba:out value="${accounts.accId}" entity="CREDITCARDNO"/>",
					    "index":"<mba:out value="${accounts.accId}" />|<mba:out value="${accounts.accountIndex}"/>"
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>				
				</mba:choose>
				],

				"limitSize":"<mba:out name="LIMIT_SIZE" object="cache"/>",
				
				"remarksSize":"<mba:out name="REMARKS_SIZE" object="cache" />",
	            "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	            "mbParam":"<mba:mbparam/>"
			

				
}