<%@ include file="CommonInclude.jsp"%>
{ 
		
		"currencyList": [
<mba:forEach items="${currencyList}" var="cocd" varStatus="position">
	<mba:choose>
		<mba:when test='${position.last}'>
			{
			"currencyname":"<mba:out value="${cocd}" />",
			"currencyCode":"<mba:out value="${cocd}" />"
			
						}
		</mba:when>
		<mba:otherwise>
			{
				"currencyname":"<mba:out value="${cocd}" />",
				"currencyCode":"<mba:out value="${cocd}" />"
				

			
				},
			</mba:otherwise>
				</mba:choose>
		</mba:forEach>
	] ,
	
	
	

    	
			
		"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}
