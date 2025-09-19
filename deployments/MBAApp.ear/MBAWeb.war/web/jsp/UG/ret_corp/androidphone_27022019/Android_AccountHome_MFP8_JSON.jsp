<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
<mba:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

<mba:choose>
	<mba:when test="${not empty(SECONDARY_AUTH_MODE)}">
	
		<mba:choose>
			<mba:when test="${SEC_AUTH_MODE  eq 'SMS OTP'}">
				<jsp:forward page="Android_SMS_OTP_JSON.jsp"></jsp:forward>	
			</mba:when>
		</mba:choose>
		<mba:choose>
			<mba:when test ="${SEC_AUTH_MODE  eq  'Security Question and Answers' && securityQueFlag eq 'Q'}">
				<jsp:forward page="Android_SetSecurityQuestionAndAnswers_JSON.jsp"></jsp:forward>	
			</mba:when>
			<mba:when test ="${SEC_AUTH_MODE  eq  'Security Question and Answers' && IS_USER_REGISTERED eq 'N'}">
				<jsp:forward page="Android_SetSecurityQuestionAndAnswers_JSON.jsp"></jsp:forward>	
			</mba:when>	
			<mba:when test ="${SEC_AUTH_MODE  eq  'Security Question and Answers'}">
				<jsp:forward page="Android_SecurityQuestionAndAnswers_JSON.jsp"></jsp:forward>	
			</mba:when>>
		</mba:choose>
		<mba:choose>
			<mba:when test="${SEC_AUTH_MODE  eq 'RSA Secure ID'}">
			<mba:out name="SEC_AUTH_MODE" object="cache" />
				<jsp:forward page="Android_RSA_Secure_ID_JSON.jsp"></jsp:forward>	
			</mba:when>
		</mba:choose>
	
	</mba:when>
</mba:choose>

<mba:choose>
	<mba:when test="${TOUCH_ID_INCORRECT_PWD  eq 'Y'}">
		<jsp:forward page="Android_Password_Challenge_JSON.jsp"></jsp:forward>	
	</mba:when>
</mba:choose>

<mba:choose>
	<mba:choose>
			<mba:when test="${securityQueFlag eq 'T'}">
				{
				<jsp:forward page="Android_TnC_Accept_Reject_JSON.jsp"></jsp:forward>	
				}
			</mba:when>
			<mba:when test="${securityQueFlag eq 'Q' }">
				{
				<jsp:forward page="Android_SetSecurityQuestionAndAnswers_JSON.jsp"></jsp:forward>	
				}
			</mba:when>
		
			<mba:when test="${FORCEPWDCHANGE  eq 'TRUE' && fn:containsIgnoreCase(buildtype, 'PWD') }">
				{
				   <jsp:forward page="Android_ForceChangePassword_JSON.jsp"></jsp:forward>		
				}	
			</mba:when>
			
			<mba:when test="${not empty(SWITCH_USER_PROFILES)}">
				{
					<jsp:forward page="Android_Switch_Profile.jsp"></jsp:forward>	
				}
			</mba:when>
			<mba:otherwise>
			{
				"doesRelationExistsFalse":"true",
				"doesRelationExists": "false",
				"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
				"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",
				"mbParam":"<mba:mbparam/>"
			}
			</mba:otherwise>
	</mba:choose>
</mba:choose>