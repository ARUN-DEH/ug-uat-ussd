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
				"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}
