<%@ include file="CommonInclude.jsp" %>
{

"account":[
             <mba:forEach items="${ValueObject1}" var="accounts" varStatus="loop">
			<mba:choose>
			<mba:when test='${loop.last}'>
			{
					  "accountNumberMasked":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
					  "accountNumber":"<mba:out value="${accounts.accountNumber}"/>",
					  "index":"<mba:out value="${loop.index}"/>"
			}
			</mba:when>
			<mba:otherwise>
			{
	
					  "accountNumberMasked":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
					  "accountNumber":"<mba:out value="${accounts.accountNumber}"/>",
					  "index":"<mba:out value="${loop.index}"/>"
			},
            </mba:otherwise>				
			</mba:choose>    
			</mba:forEach>
			],
                
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}