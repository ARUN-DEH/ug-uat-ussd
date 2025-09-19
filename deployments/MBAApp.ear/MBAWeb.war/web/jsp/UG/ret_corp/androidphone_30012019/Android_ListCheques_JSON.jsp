<%@ include file="CommonInclude.jsp" %>
{
"chequeBookList":[
<mba:forEach items="${ValueObject2}" var="cheque" varStatus="loop">

	<mba:choose>
			<mba:when test='${loop.last}'>
			{
						"chequeStartingNumber":"<mba:out value="${cheque.chequeStartingNumber}"/>",
						"numberOfLeaves":"<mba:out value="${cheque.numberOfLeaves}"/>",
						"index":"<mba:out value="${loop.index}"/>"
			}
			</mba:when>
			<mba:otherwise>
				{
										 
						"chequeStartingNumber":"<mba:out value="${cheque.chequeStartingNumber}"/>",
						"numberOfLeaves":"<mba:out value="${cheque.numberOfLeaves}"/>",
						"index":"<mba:out value="${loop.index}"/>"
						
				},		
			</mba:otherwise>				
			</mba:choose>
			</mba:forEach>
],

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}