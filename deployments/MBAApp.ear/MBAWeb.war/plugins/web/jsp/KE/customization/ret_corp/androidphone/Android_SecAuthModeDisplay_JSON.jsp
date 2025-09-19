<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />

<mba:choose>
	<mba:when test="${not empty(SEC_AUTH_MODE)}">
		<mba:choose>
			<mba:when test="${SECONDARY_AUTH_MODE  eq 'SMS OTP'}">
				<jsp:include page="Android_SMS_OTP_Authorization_JSON.jsp"></jsp:include>	
			</mba:when>
		</mba:choose>
		<mba:choose>
			<mba:when test ="${SECONDARY_AUTH_MODE  eq  'Security Question and Answers'}">
				<jsp:include page="Android_SecurityQuestionAndAnswers_Authorization_JSON.jsp"></jsp:include>	
			</mba:when>
		</mba:choose>
		<mba:choose>
			<mba:when test="${SECONDARY_AUTH_MODE  eq 'RSA Secure ID'}">
				<jsp:include page="Android_RSA_Secure_ID_Authorization_JSON.jsp"></jsp:include>	
			</mba:when>
		</mba:choose>
		<mba:choose>
			<mba:when test="${SECONDARY_AUTH_MODE  eq 'Transaction Password'}">
				<jsp:include page="Android_TXN_PWD_Authorization_JSON.jsp"></jsp:include>	
			</mba:when>
		</mba:choose>
	</mba:when>
</mba:choose>

