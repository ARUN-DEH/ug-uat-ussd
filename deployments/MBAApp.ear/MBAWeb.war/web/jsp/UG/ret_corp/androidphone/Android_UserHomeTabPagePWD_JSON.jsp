<%@ include file="CommonInclude.jsp" %>
{
				<mba:choose>
				<mba:when test="${not empty(SECONDARY_AUTH_MODE)}">

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
			
				</mba:when>
				<mba:when test="${SEC_QUE_FLAG eq 'Q'}">

	"questions":[
				<mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
				<mba:choose>
				<mba:when test='${rowCounter.last}'>
					{
						"questionDescription":"<mba:out value="${questions.questionDescription}"/>",
						"questionId":"<mba:out value="${questions.questionId}"/>",
						"index":"<mba:out value="${rowCounter.index}"/>"
					}
				</mba:when>
				</mba:otherwise>
					{
						"questionDescription":"<mba:out value="${questions.questionDescription}"/>",
						"questionId":"<mba:out value="${questions.questionId}"/>",
						"index":"<mba:out value="${rowCounter.index}"/>"
					},
				</mba:otherwise>
				</mba:choose>
				</mba:forEach>
				],

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
			
				</mba:when>
				<mba:when test="${FORCEPWDCHANGE  eq 'TRUE'}">

	"expired":"<mba:out name="EXPIRED" object="cache"/>",
		  
	


				
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
		   
					</mba:when>

					<mba:when test="${FORCEPWDCHANGE  eq 'FALSE'}">

						
						
				
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"

					</mba:when>
					</mba:choose>

}