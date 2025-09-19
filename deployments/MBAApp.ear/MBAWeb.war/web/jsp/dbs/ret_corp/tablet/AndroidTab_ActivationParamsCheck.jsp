<%@ include file="CommonInclude.jsp" %>
<mba:cget name="R_ACTIVATION" var="flag" />

<AndroidTab_ActivationParamsCheck>
	<mba:choose>
		<mba:when test="${flag eq 'Y'}">
			<jsp:forward page="AndroidTab_ActivationCapExceeded.jsp"></jsp:forward>
		</mba:when>
		<mba:otherwise>
			<jsp:forward page="AndroidTab_ActivationSecurityQ.jsp"></jsp:forward>
		</mba:otherwise>
	</mba:choose>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
</AndroidTab_ActivationParamsCheck>