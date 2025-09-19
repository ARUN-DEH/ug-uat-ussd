<%@ include file="CommonInclude.jsp"%>
{ 
		"cardtypelist" :  [
	<mba:forEach items="${CARD_TYPE_LIST}" var="draftTypeVariable" varStatus="draftTypePosition">
			{
				"cardtypedesc":"<mba:out value="${draftTypeVariable.description}"  />",
				"index":"<mba:out value="${draftTypeVariable.code}" />"
			}${draftTypePosition.last?'':',' }
		</mba:forEach>
			] ,
			"PrepaidcardUnblocklist" : [
		<mba:forEach items="${PrepaidcardUnblocklist}" var="variable" varStatus="position">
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
			"PrepaidcardBlocklist" : [
		<mba:forEach items="${PrepaidcardBlocklist}" var="variable" varStatus="position">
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
				"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}