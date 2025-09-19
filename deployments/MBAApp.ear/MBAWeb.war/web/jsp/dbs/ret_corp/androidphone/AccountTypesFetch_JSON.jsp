<%@ include file="CommonInclude.jsp" %>
{
	"userID" : "<mba:out value="${USER_CORP_PRINCIPAL}" scope="session" />",	
	"accountTypeList":[		
					<mba:forEach items="${ACCOUNT_TYPES}" var="accountType" varStatus="position">
					    {
					         "accountTypeCode":"<mba:out value="${accountType.key}" />",
							 "accountTypeDescription":"<mba:out value="${accountType.value}" />"
					    }${position.last?'':',' }
	                </mba:forEach>		
				 					
					],	
           "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
           "mbParam":"<mba:mbparam/>"
}