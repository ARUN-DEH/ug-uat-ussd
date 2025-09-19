<%@ include file="CommonInclude.jsp" %>

{

"billersList":[
			<mba:forEach items="${ValueObject2}" var="billers" varStatus="position">
							<mba:choose>
			<mba:when test='${position.last}'>
			{
									
						"billerName":"<mba:out value="${billers.key}"/>",
						<mba:set var="billerVO" value="${billers.value}" />
						"billerDesc":"<mba:out value="${billerVO.billerTypeInfoDesc}"/>",						
						"billerLogo":"${billerVO.billerLogo}",						
		"billerIndex":"<mba:out value="${position.index}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
		"billerName":"<mba:out value="${billers.key}"/>",
						<mba:set var="billerVO" value="${billers.value}" />
						"billerDesc":"<mba:out value="${billerVO.billerTypeInfoDesc}"/>",						
						"billerLogo":"${billerVO.billerLogo}",					
		"billerIndex":"<mba:out value="${position.index}"/>"
			},
</mba:otherwise>
</mba:choose>
			</mba:forEach>
			],
	
	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}