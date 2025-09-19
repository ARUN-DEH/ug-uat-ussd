<%@ include file="CommonInclude.jsp" %>
<mba:cget name="PAGE_ID" var="page_id" />
<!-- MBK iPhone Self Enrollment start -->
	<mba:choose>
	    <!-- For the set password screen of sms and ussd -->
		<mba:when test="${page_id eq 'sms_ussd' }">
			<jsp:forward page="iPhone_SetPassword.jsp"></jsp:forward>
		</mba:when>
		
		
		
		
		<!-- For Displaying security questions screen  -->
			<mba:when test="${page_id eq 'security_questions' }">
			<jsp:forward page="iPhone_AlreadyEbankSecQues.jsp"></jsp:forward>
		</mba:when>
		
		
		
		<mba:otherwise>
		<jsp:forward page="iPhone_Error.jsp"></jsp:forward>
		
		</mba:otherwise>
	</mba:choose>
<!-- MBK iPhone Self Enrollment end -->
