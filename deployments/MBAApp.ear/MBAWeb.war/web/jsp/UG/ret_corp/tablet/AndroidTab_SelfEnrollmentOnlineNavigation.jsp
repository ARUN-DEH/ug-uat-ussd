<%@ include file="CommonInclude.jsp"%>
<mba:cget name="SECTIONID" var="flag" />
<mba:choose>
	<!-- SelfEnrollmentOnlineDebit -->
	<mba:when test="${flag eq 'LGDC'}">
		<jsp:forward page="AndroidTab_SelfEnrollmentOnlineDebit.jsp"></jsp:forward>
	</mba:when>

	<!-- SelfEnrollmentOnlineCredit -->
	<mba:when test="${flag eq 'LGCC'}">
		<jsp:forward page="AndroidTab_SelfEnrollmentOnlineCredit.jsp"></jsp:forward>
	</mba:when>

	<!-- SelfEnrollmentOnlineOTP -->
	<mba:otherwise>
		<jsp:forward page="AndroidTab_SelfEnrollmentOnlineOTP.jsp"></jsp:forward>
	</mba:otherwise>
</mba:choose>