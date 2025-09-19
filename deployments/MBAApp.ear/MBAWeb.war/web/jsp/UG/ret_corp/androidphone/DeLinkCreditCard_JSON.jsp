<%@ include file="CommonInclude.jsp" %>
{


"ccList": [		
				<mba:choose>
				<mba:when test="${empty(ValueObject4)}">
				</mba:when>
				<mba:otherwise>
				
					<mba:forEach items="${ValueObject4}" var="ccSummary" varStatus="position">			
					<mba:choose>					
					<mba:when test='${position.last}'>
					{			
						"creditCardNo":"<mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/>",
						"index":"<mba:out value="${ccSummary.accId}" />|<mba:out value="${ccSummary.accountIndex}" />"
					}
					</mba:when>
					<mba:otherwise>
					{			
						"creditCardNo":"<mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/>",
						"index":"<mba:out value="${ccSummary.accId}" />|<mba:out value="${ccSummary.accountIndex}" />"
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>				
				</mba:choose>
		],
    "remarksSize":"<mba:out name="REMARKS_SIZE" object="cache" />",		
				
    "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}