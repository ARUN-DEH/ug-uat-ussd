<%@ include file="CommonInclude.jsp"%>
{ "interestPayoutOption": [
<mba:forEach items="${interestPayoutOption}" var="cocd" varStatus="position">
	<mba:choose>
		<mba:when test='${position.last}'>
			{
			"interestPayoutOptionDesc":"<mba:out value="${cocd.description}" />",

				"interestPayoutOptionCode":"<mba:out value="${cocd.code}" />"
						}
		</mba:when>
		<mba:otherwise>
			{
				"interestPayoutOptionDesc":"<mba:out value="${cocd.description}" />",

				"interestPayoutOptionCode":"<mba:out value="${cocd.code}" />"
				},
			</mba:otherwise>
	</mba:choose>
</mba:forEach>
],
"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
"mbParam":"<mba:mbparam />" 
}
