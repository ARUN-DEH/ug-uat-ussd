<%@ include file="CommonInclude.jsp" %>
{
				
	"cardtype":"<mba:out name="Cardtype" object="cache"/>",	
	
	"creditCardList" : [
		<mba:forEach items="${creditCardlist}" var="variable" varStatus="position">
			<mba:choose>
			<mba:when test='${position.last}'>
			{
				"index":"<mba:out value="${position.index}"  />",
				"creditcardNumber":"<mba:out value="${variable}"   entity="CARD_NUMBER"/>"
			}
			</mba:when>
			<mba:otherwise>
			{					
		       	"index":"<mba:out value="${position.index}"  />",
				"creditcardNumber":"<mba:out value="${variable}"   entity="CARD_NUMBER"/>"			       	
	       	},
		</mba:otherwise>
		</mba:choose>
		</mba:forEach>

			],
	
	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}								