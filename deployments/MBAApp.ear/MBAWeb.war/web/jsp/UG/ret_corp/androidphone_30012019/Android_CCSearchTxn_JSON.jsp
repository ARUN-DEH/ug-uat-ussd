<%@ include file="CommonInclude.jsp" %>
{
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>


"ccList":[
		<mba:forEach items="${ValueObject4}" var="ccSummary" varStatus="position">
		<mba:choose>
		<mba:when test='${position.last}'>
	{
		"creditCardNo":"<mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/>",
		"index":"${position.index}"
	}
		</mba:when>
		<mba:otherwise>
	{
		"creditCardNo":"<mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/>",
	"index":"${position.index}"
	},
		</mba:otherwise>
		</mba:choose>
		</mba:forEach>
		],
				
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}