<%@ include file="CommonInclude.jsp"%>
<mba:cget name="SECTIONID" var="flag" />
<mba:choose>
	<!-- SelfEnrollmentInquireDebit -->
	<mba:when test="${flag eq 'LGDC'}">
		<jsp:forward page="AndroidTab_InquireRegistrationStatusDebit.jsp"></jsp:forward>
	</mba:when>

	<!-- SelfEnrollmentInquireCredit -->
	<mba:when test="${flag eq 'LGCC'}">
		<jsp:forward page="AndroidTab_InquireRegistrationStatusCredit.jsp"></jsp:forward>
	</mba:when>

	<!-- SelfEnrollmentInquireOTP -->
	<mba:otherwise>
		<jsp:forward page="AndroidTab_SelfEnrollmentInquireOTP.jsp"></jsp:forward>
	</mba:otherwise>
</mba:choose>
