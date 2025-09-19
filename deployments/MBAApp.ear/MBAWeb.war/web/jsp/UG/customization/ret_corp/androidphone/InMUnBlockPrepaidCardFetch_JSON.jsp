<%@ include file="CommonInclude.jsp" %>
{
				
	"cardtype":"<mba:out name="Cardtype" object="cache"/>",	
	
	"InMPrepaidCardList" : [
		<mba:forEach items="${InMPrepaidCardList}" var="variable" varStatus="position">
			<mba:choose>
			<mba:when test='${position.last}'>
			{
				"InMPrepaidCardIndex":"<mba:out value="${position.index}"  />",
				"InMPrepaidCardNumber":"<mba:out value="${variable}"   entity="CARD_NUMBER"/>"
			}
			</mba:when>
			<mba:otherwise>
			{					
		       	"InMPrepaidCardIndex":"<mba:out value="${position.index}"  />",
				"InMPrepaidCardNumber":"<mba:out value="${variable}"   entity="CARD_NUMBER"/>"			       	
	       	},
		</mba:otherwise>
		</mba:choose>
		</mba:forEach>

			],
	
	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}								