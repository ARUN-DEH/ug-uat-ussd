<%@ include file="CommonInclude.jsp"%>
<mba:cget name="PAGE_ID" var="page_id" />
<mba:choose>
	<!-- AndroidTab_ExistingEBSetPassword -->
	<mba:when test="${page_id eq 'sms_ussd' }">
		<jsp:forward page="AndroidTab_ExistingEBSetPassword.jsp"></jsp:forward>
	</mba:when>

	<!-- AndroidTab_ExistingEBSetSecurityQuestions -->
	<mba:when test="${page_id eq 'security_questions' }">
		<jsp:forward page="AndroidTab_ExistingEBSetSecurityQuestions.jsp"></jsp:forward>
	</mba:when>

	<mba:otherwise>
		<jsp:forward page="Common_Error.jsp"></jsp:forward>
	</mba:otherwise>
</mba:choose>
