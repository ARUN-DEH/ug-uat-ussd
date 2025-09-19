<%@ include file="CommonInclude.jsp"%>

{

"custCareNumbersList":[
<mba:forEach items="${custCareNumbersList}" var="variable" varStatus="position">
	<mba:choose>
	<mba:when test='${position.last}' >
	{
	"content":"<mba:out value="${variable.key}"/>",
	"value":"<mba:out value="${variable.value}"/>"
	}
	</mba:when>
	
	<mba:otherwise>
	{
	"content":"<mba:out value="${variable.key}"/>",
	"value":"<mba:out value="${variable.value}"/>"
	},	
	</mba:otherwise>
	</mba:choose>
</mba:forEach>
],

"Regions":[
<mba:forEach items="${ValueObject2}" var="variable" varStatus="position">
	<mba:choose>
	<mba:when test='${position.last}' >
	{
	"content":"<mba:out value="${variable.displayName}"/>",
	"value":"<mba:out value="${variable.value}"/>"
	}
	</mba:when>
	
	<mba:otherwise>
	{
	"content":"<mba:out value="${variable.displayName}"/>",
	"value":"<mba:out value="${variable.value}"/>"
	},	
	</mba:otherwise>
	</mba:choose>
</mba:forEach>
],

"States":[
<mba:forEach items="${ValueObject3}" var="variable" varStatus="position">
	<mba:choose>
	<mba:when test='${position.last}' >
	{
	"content":"<mba:out value="${variable.displayName}"/>",
	"value":"<mba:out value="${variable.value}"/>"
	}
	</mba:when>
	
	<mba:otherwise>
	{
	"content":"<mba:out value="${variable.displayName}"/>",
	"value":"<mba:out value="${variable.value}"/>"
	},	
	</mba:otherwise>
	</mba:choose>
</mba:forEach>
],
	
    "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
	
}