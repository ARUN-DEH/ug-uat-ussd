<%@ include file="CommonInclude.jsp"%>
{


	"cardList" : [
	<mba:forEach items="${ValueObject4}" var="variable" varStatus="position">
	<mba:choose>
			<mba:when test='${position.last}'>
			{
				"cardIndex":"<mba:out value="${position.index}"  />",
				"cardNumber":"<mba:out value="${variable.cardNo}" entity="CREDITCARDNO" />"
			}
			</mba:when>
			<mba:otherwise>
			{					
		       	"cardIndex":"<mba:out value="${position.index}"  />",
				"cardNumber":"<mba:out value="${variable.cardNo}" entity="CREDITCARDNO" />"			       	
	       	},
			</mba:otherwise>
		</mba:choose>
		</mba:forEach>

			],

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}