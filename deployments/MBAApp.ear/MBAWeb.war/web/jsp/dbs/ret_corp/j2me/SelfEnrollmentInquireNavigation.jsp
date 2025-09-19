<%@ include file="CommonInclude.jsp"%>
<mba:cget name="SECTIONID" var="flag" />
<mba:choose>
	<!-- SelfEnrollmentInquireDebit -->
	<mba:when test="${flag eq 'LGDC'}">
		<jsp:forward page="SelfEnrollmentInquireDebit.jsp"></jsp:forward>
	</mba:when>

	<!-- SelfEnrollmentInquireCredit -->
	<mba:when test="${flag eq 'LGCC'}">
		<jsp:forward page="SelfEnrollmentInquireCredit.jsp"></jsp:forward>
	</mba:when>

	<!-- SelfEnrollmentInquireOTP -->
	<mba:otherwise>
		<jsp:forward page="SelfEnrollmentInquireOTP.jsp"></jsp:forward>
	</mba:otherwise>
</mba:choose>
