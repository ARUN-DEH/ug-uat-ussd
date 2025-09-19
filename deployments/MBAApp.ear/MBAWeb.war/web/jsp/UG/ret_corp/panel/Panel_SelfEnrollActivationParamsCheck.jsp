<%@ include file="CommonInclude.jsp" %>
<mba:cget name="R_ACTIVATION" var="flag" />

	<mba:choose>
		<mba:when test="${flag eq 'Y'}">
			<jsp:include page="Panel_SelfEnrollActivation_CapExceeded.jsp"></jsp:include>
		</mba:when>
		<mba:otherwise>
			<jsp:include page="Panel_SelfEnrollSetMPINRq.jsp"></jsp:include>
		</mba:otherwise>
	</mba:choose>
	
