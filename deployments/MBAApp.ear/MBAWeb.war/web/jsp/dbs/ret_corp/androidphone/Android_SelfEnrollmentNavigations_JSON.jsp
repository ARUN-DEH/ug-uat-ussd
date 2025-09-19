<%@ include file="CommonInclude.jsp" %>
{
<mba:cget name="PAGE_ID" var="page_id" />

<mba:if test="${not empty page_id}">

<mba:choose>

	<mba:when test="${page_id eq 'sms_ussd'}">
	
			<jsp:forward page="Android_SetPassword_JSON.jsp"></jsp:forward>
		
	</mba:when>
		
	<mba:when test="${page_id eq 'security_questions' }">
	
	<jsp:forward page="Android_AlreadyEbankSecQues_JSON.jsp"></jsp:forward>
	
</mba:when>	

	<mba:otherwise>
			<jsp:forward page="Android_SelfEnrollOtherChannelsSuccess_JSON.jsp"></jsp:forward>		
	</mba:otherwise>
	
</mba:choose>

</mba:if>

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
