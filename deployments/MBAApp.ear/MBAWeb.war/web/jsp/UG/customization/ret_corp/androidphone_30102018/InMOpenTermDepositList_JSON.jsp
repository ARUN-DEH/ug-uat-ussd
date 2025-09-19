<%@ include file="CommonInclude.jsp"%>
{ "currencyList": [
<mba:forEach items="${currencyList}" var="cocd" varStatus="position">
	<mba:choose>
		<mba:when test='${position.last}'>
			{
			"currencyDesc":"<mba:out value="${cocd.description}" />",

				"currencyCode":"<mba:out value="${cocd.code}" />"
						}
		</mba:when>
		<mba:otherwise>
			{
				"currencyDesc":"<mba:out value="${cocd.description}" />",

				"currencyCode":"<mba:out value="${cocd.code}" />"
				},
			</mba:otherwise>
	</mba:choose>
</mba:forEach>
], "tenureList": [
<mba:forEach items="${TenureList}" var="cocd" varStatus="position">
	<mba:choose>
		<mba:when test='${position.last}'>
			{
			"tenureTDDesc":"<mba:out value="${cocd.description}" />",

				"tenureTDCode":"<mba:out value="${cocd.code}" />"
						}
		</mba:when>
		<mba:otherwise>
			{
				"tenureTDDesc":"<mba:out value="${cocd.description}" />",

				"tenureTDCode":"<mba:out value="${cocd.code}" />"
				},
			</mba:otherwise>
	</mba:choose>
</mba:forEach>
], "maturityInstructionsTD": [
<mba:forEach items="${maturityInstructionsTDList}" var="cocd"
	varStatus="position">
	<mba:choose>
		<mba:when test='${position.last}'>
			{
			"maturityInstructionsTDDesc":"<mba:out value="${cocd.description}" />",
			"maturityInstructionsTDCode":"<mba:out value="${cocd.code}" />"
						}
		</mba:when>
		<mba:otherwise>
			{
				"maturityInstructionsTDDesc":"<mba:out value="${cocd.description}" />",
				"maturityInstructionsTDCode":"<mba:out value="${cocd.code}" />"
				},
			</mba:otherwise>
	</mba:choose>
</mba:forEach>
], 
"sessKey":"<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam":"<mba:mbparam />" 
}
