<%@ include file="CommonInclude.jsp" %>
{
"chequeBookList":[
<mba:forEach items="${ValueObject2}" var="cheque" varStatus="loop">

	<mba:choose>
			<mba:when test='${loop.last}'>
			{
						"instrumentId":"<mba:out value="${cheque.instrumentId}"/>",
						"instrumentAmount":"<mba:out value="${cheque.instrumentAmount}"/>",
						"creditDate":"<mba:out value="${cheque.creditDate}"/>",
						"branchId":"<mba:out value="${cheque.branchId}"/>",
						"instrumentBankCode":"<mba:out value="${cheque.instrumentBankCode}"/>",
						"instrumentBranchCode":"<mba:out value="${cheque.instrumentBranchCode}"/>",
						"remarks":"<mba:out value="${cheque.remarks}"/>",
						"index":"<mba:out value="${loop.index}"/>"
			}
			</mba:when>
			<mba:otherwise>
				{
										 
						"instrumentId":"<mba:out value="${cheque.instrumentId}"/>",
						"instrumentAmount":"<mba:out value="${cheque.instrumentAmount}"/>",
						"creditDate":"<mba:out value="${cheque.creditDate}"/>",
						"branchId":"<mba:out value="${cheque.branchId}"/>",
						"instrumentBankCode":"<mba:out value="${cheque.instrumentBankCode}"/>",
						"instrumentBranchCode":"<mba:out value="${cheque.instrumentBranchCode}"/>",
						"remarks":"<mba:out value="${cheque.remarks}"/>",
						"index":"<mba:out value="${loop.index}"/>"
						
				},		
			</mba:otherwise>				
			</mba:choose>
			</mba:forEach>
],

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}

  
  