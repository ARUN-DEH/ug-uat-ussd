<%@ include file="CommonInclude.jsp"%>
{
	"billersList" : [
	
	<mba:forEach items="${BILLERS_LIST}" var="variable" varStatus="position">
			{
				"billerNickName":"<mba:out value="${variable.billerNickName}"/>",
				"billerName": "<mba:out value="${variable.billerName}"  />",
				"billerId":"<mba:out value="${variable.regBillerId}"/>",
				"consumerCode":"<mba:out value="${variable.consumerCode}"/>"
			}${position.last?'':',' }
		</mba:forEach>
			],

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}