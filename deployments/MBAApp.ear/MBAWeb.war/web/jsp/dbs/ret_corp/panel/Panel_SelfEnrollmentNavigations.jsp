<%@ include file="CommonInclude.jsp" %>
<mba:cget name="PAGE_ID" var="page_id" />
<!-- MBK panel Self Enrollment start -->
	<mba:choose>
	    <!-- For the set password screen of sms and ussd(Android_SetPassword) -->
		<mba:when test="${page_id eq 'sms_ussd' }">
			<jsp:forward page="Panel_SetPassword.jsp"></jsp:forward>
		</mba:when>
		
		
		
		
		<!-- For Displaying security questions screen  -->
			<mba:when test="${page_id eq 'security_questions' }">
			<jsp:forward page="Panel_AlreadyEbankSecQues.jsp"></jsp:forward>
		</mba:when>
		
		
		
		<mba:otherwise>
		<jsp:forward page="Common_Error.jsp"></jsp:forward>
		
		</mba:otherwise>
	</mba:choose>
<!-- MBK panel Self Enrollment end -->
