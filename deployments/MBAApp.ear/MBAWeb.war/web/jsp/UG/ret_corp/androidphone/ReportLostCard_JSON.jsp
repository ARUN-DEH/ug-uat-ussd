<%@ include file="CommonInclude.jsp" %>
{
				
			
"creditCardList":[
						<mba:forEach items="${CREDIT_CARD_VO}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "creditcardNumber":"<mba:out value="${accounts.accId}" entity="CREDITCARDNO"/>",
			          
			            "index":"<mba:out value="${position.index}"/>"
			}
						</mba:when>
						<mba:otherwise>
			{
			            "creditcardNumber":"<mba:out value="${accounts.accId}" entity="CREDITCARDNO"/>",
			          
			            "index":"<mba:out value="${position.index}"/>"
						
			},		
						</mba:otherwise>
						</mba:choose>
			             </mba:forEach>
						 ],
					
	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}								