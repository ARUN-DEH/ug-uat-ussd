<%@ include file="CommonInclude.jsp" %>
<mba:cget name="SECTIONID" var="flag" />
<!-- MBK_008 Android Self Enrollment start -->
<!-- MBK Android Self Enrollment start -->
	<mba:choose>
		<mba:when test="${flag eq 'LGOTP' }">
			<jsp:forward page="Android_InquireRegistrationStatusOTP.jsp"></jsp:forward>
		</mba:when>
		<!-- Android_SelfEnrollmentOnlineCredit -->
		<mba:when test="${flag eq 'LGCC' }">
			<jsp:forward page="Android_InquireRegistrationStatusCredit.jsp"></jsp:forward>
		</mba:when>
		
		<mba:when test="${flag eq 'LGDC' }">
			<jsp:forward page="Android_InquireRegistrationStatusDebit.jsp"></jsp:forward>
		</mba:when>
		
		<mba:otherwise>
		<jsp:forward page="Android_InquireRegistrationStatusOTP.jsp"></jsp:forward>
		
		</mba:otherwise>
	</mba:choose>
<!-- MBK_008 Android Self Enrollment end -->
