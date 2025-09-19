<%@ include file="CommonInclude.jsp" %>
{
"flag":"security_questions",
<mba:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />

<mba:choose>	   
<mba:when test="${securityQueFlag eq 'Q' }">
	"pageName":"Android_AlreadyEbankSecQues",
	"eventExecuted":"SelfEnroll_AlreadyEbanking_SecQues_Submit",
		<mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
		<mba:choose>					
			<mba:when test='${rowCounter.last}'>
				{
					"questionDescription":"<mba:out value="${questions.questionDescription}"/>",
					"questionId":"<mba:out value="${questions.questionId}"/>"
				}
			</mba:when>
			<mba:otherwise>
				{
					"questionDescription":"<mba:out value="${questions.questionDescription}"/>",
					"questionId":"<mba:out value="${questions.questionId}"/>"
				},
			</mba:otherwise>
		</mba:choose>
		</mba:forEach>
</mba:when>

<mba:otherwise>
		"pageName":"Android_ChannelsSuccess",
		"eventExecuted":"SelfEnrollOtherChannelsSuccessOk",
		<mba:forEach var="channal" items="${resultMap}"  varStatus="counter"> 	
		<mba:choose>
		<mba:when test='${counter.last}'>
			{
			"content":"<mba:out value="${channal.key}"/>",
			"value":"<mba:out value="${channal.value}"/>"
			},
		</mba:when>
		
			<mba:otherwise>
				{
					"content":"<mba:out value="${channal.key}"/>",
					"value":"<mba:out value="${channal.value}"/>"
				}
		</mba:otherwise>
		</mba:choose>
</mba:forEach>

</mba:otherwise>
</mba:choose>
}