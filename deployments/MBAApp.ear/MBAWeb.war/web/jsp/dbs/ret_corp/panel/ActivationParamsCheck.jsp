<%@ include file="CommonInclude.jsp" %>
<mba:cget name="R_ACTIVATION" var="flag" />

	<mba:choose>
		<mba:when test="${flag eq 'Y'}">
			<jsp:include page="Activation_CapExceeded.jsp"></jsp:include>
		</mba:when>
		<mba:otherwise>
			<jsp:include page="Panel_Activation_SecurityQuestionRq.jsp"></jsp:include>
		</mba:otherwise>
	</mba:choose>
	
