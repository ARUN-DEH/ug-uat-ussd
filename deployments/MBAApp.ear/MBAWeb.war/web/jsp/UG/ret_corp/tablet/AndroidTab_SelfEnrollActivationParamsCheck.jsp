<%@ include file="CommonInclude.jsp" %>
<mba:cget name="R_ACTIVATION" var="flag" />

	<mba:choose>
		<mba:when test="${flag eq 'Y'}">
			<jsp:include page="AndroidTab_ActivationCapExceeded.jsp"></jsp:include>
		</mba:when>
		<mba:otherwise>
			<jsp:include page="AndroidTab_SetMPINRq.jsp"></jsp:include>
		</mba:otherwise>
	</mba:choose>
	
