<%@ include file="CommonInclude.jsp"%>
<mba:cget name="SECTIONID" var="flag" />
<mba:choose>
	<!-- SelfEnrollmentOnlineDebit -->
	<mba:when test="${flag eq 'LGDC'}">
		<jsp:forward page="SelfEnrollmentOnlineDebit.jsp"></jsp:forward>
	</mba:when>

	<!-- SelfEnrollmentOnlineCredit -->
	<mba:when test="${flag eq 'LGCC'}">
		<jsp:forward page="SelfEnrollmentOnlineCredit.jsp"></jsp:forward>
	</mba:when>

	<!-- SelfEnrollmentOnlineOTP -->
	<mba:otherwise>
		<jsp:forward page="SelfEnrollmentOnlineOTP.jsp"></jsp:forward>
	</mba:otherwise>
</mba:choose>
