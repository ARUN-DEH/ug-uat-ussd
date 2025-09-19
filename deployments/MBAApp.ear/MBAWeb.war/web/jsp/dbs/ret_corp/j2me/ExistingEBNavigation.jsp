<%@ include file="CommonInclude.jsp"%>
<mba:cget name="PAGE_ID" var="page_id" />
<mba:choose>
	<!-- ExistingEBSetPassword -->
	<mba:when test="${page_id eq 'sms_ussd' }">
		<jsp:forward page="ExistingEBSetPassword.jsp"></jsp:forward>
	</mba:when>

	<!-- ExistingEBSetSecurityQuestions -->
	<mba:when test="${page_id eq 'security_questions' }">
		<jsp:forward page="ExistingEBSetSecurityQuestions.jsp"></jsp:forward>
	</mba:when>

	<mba:otherwise>
		<jsp:forward page="Common_Error.jsp"></jsp:forward>
	</mba:otherwise>
</mba:choose>
