<%@ include file="CommonInclude.jsp"%>
{
	
"InMPrepaidCardList":[
						<mba:forEach items="${ValueObject5}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "InMPrepaidCardNumber":"<mba:out value="${accounts.cardNo}" />",
			          
			            "InMPrepaidCardIndex":"<mba:out value="${position.index}"/>"
			}
						</mba:when>
						<mba:otherwise>
			{
			            "InMPrepaidCardNumber":"<mba:out value="${accounts.cardNo}" />",
			          
			            "InMPrepaidCardIndex":"<mba:out value="${position.index}"/>"
						
			},		
						</mba:otherwise>
						</mba:choose>
			             </mba:forEach>
						 ],
						 
						
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}