<%@ include file="CommonInclude.jsp"%>

{

"stateorregion":"<mba:out value="${stateorregion}"/>",
"selectedstateorregion":"<mba:out value="${selectedstateorregion}"/>",

"contactDetailsResult":[
<mba:forEach items="${ValueObject4}" var="variable" varStatus="position">
	<mba:choose>
	<mba:when test='${position.last}' >
	{
	"city":"<mba:out value="${variable.name}"/>",
	"phNo":"<mba:out value="${variable.contactNumber}"/>"
	}
	</mba:when>
	
	<mba:otherwise>
	{
	"city":"<mba:out value="${variable.name}"/>",
	"phNo":"<mba:out value="${variable.contactNumber}"/>"
	},	
	</mba:otherwise>
	</mba:choose>
</mba:forEach>
],
	
    "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
	
}