<%@ include file="CommonInclude.jsp" %>
<mba:set var="ShowSuccess" value="${SHOW_SUCCESS_PAGE}"/>
	<mba:choose>
			<mba:when test="${ShowSuccess=='N'}">
			<jsp:forward page="AndroidTab_OtherChannelSmsUssdPwd.jsp"></jsp:forward>
			</mba:when>
			<mba:otherwise>
			<jsp:forward page="AndroidTab_OtherChannelSuccess.jsp"></jsp:forward>
			</mba:otherwise>
	</mba:choose>