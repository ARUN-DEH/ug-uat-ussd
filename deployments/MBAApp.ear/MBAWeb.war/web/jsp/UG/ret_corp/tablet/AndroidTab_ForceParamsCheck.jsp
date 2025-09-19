<%@ include file="CommonInclude.jsp" %>
<mba:cget name="FORCEPWDCHANGE" var="flag" />
<AndroidTab_ForceParamsCheck>
	<mba:choose>
		<mba:when test="${flag eq 'FALSE' or empty(flag)}">
			<jsp:forward page="AndroidTab_Dashboard.jsp"></jsp:forward>
		</mba:when>
		<mba:otherwise>
			<mba:choose>
			<mba:when test="${BUILD_TYPE eq 'OTP'}">
			<jsp:forward page="AndroidTab_Forcepassword.jsp"></jsp:forward>
			</mba:when>
			<mba:otherwise>
			<mba:choose>
			<mba:when test="${LGIN_PWD_EXP eq 'TRUE'}">
			<jsp:forward page="AndroidTab_Forcepassword_Bld.jsp"></jsp:forward>
			</mba:when>
				<mba:otherwise>
				<jsp:forward page="AndroidTab_Forcepassword.jsp"></jsp:forward>
				</mba:otherwise>
			</mba:choose>
			</mba:otherwise>
			</mba:choose>
		</mba:otherwise>
		
		
	</mba:choose>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
</AndroidTab_ForceParamsCheck>