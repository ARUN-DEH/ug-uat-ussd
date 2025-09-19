<%@ include file="CommonInclude.jsp" %>
<mba:set var="ShowSuccess" value="${SHOW_SUCCESS_PAGE}"/>
<!-- MBK panel Self Enrollment start -->
	<mba:choose>
	    <!-- For the set password screen of sms and ussd(Android_SetPassword) -->
		 <mba:when test="${ShowSuccess=='N'}">
			<jsp:forward page="Panel_RegisterOtherChannelsSetPassword.jsp"></jsp:forward>
		</mba:when>
		
		
		
		
		<!-- For Displaying Channel Selection Success screen  -->
		<mba:when test="${ShowSuccess=='Y'}">
			<jsp:forward page="Panel_RegisterOtherChannelsSuccess.jsp"></jsp:forward>
		</mba:when>
		
		
		
		<mba:otherwise>
		<jsp:forward page="Common_Error.jsp"></jsp:forward>
		
		</mba:otherwise>
	</mba:choose>
<!-- MBK panel Self Enrollment end -->