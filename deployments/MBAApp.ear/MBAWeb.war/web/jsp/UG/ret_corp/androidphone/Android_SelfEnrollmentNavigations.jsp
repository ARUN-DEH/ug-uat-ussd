<%@ include file="CommonInclude.jsp" %>
<mba:cget name="PAGE_ID" var="page_id" />
<!-- MBK Android Self Enrollment start -->
	<mba:choose>
	    <!-- For the set password screen of sms and ussd(Android_SetPassword) -->
		<mba:when test="${page_id eq 'sms_ussd' }">
			<jsp:forward page="Android_SetPassword.jsp"></jsp:forward>
		</mba:when>
		
		
		
		
		<!-- For Displaying security questions screen  -->
			<mba:when test="${page_id eq 'security_questions' }">
			<jsp:forward page="Android_AlreadyEbankSecQues.jsp"></jsp:forward>
		</mba:when>
		
		
		
		<mba:otherwise>
		<jsp:forward page="Android_Error.jsp"></jsp:forward>
		
		</mba:otherwise>
	</mba:choose>
<!-- MBK Android Self Enrollment end -->
