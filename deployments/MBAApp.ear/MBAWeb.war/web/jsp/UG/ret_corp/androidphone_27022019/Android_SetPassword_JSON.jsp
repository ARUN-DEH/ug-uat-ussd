<%@ include file="CommonInclude.jsp" %>
{
<mba:set var="NewChannels" value="${NEW_REG_FLAVORS}"/>	
<mba:cget name="PAGE_ID" var="page_id" />

	<mba:if test="${page_id eq 'sms_ussd'}">
	
		"flag":"sms_ussd",
		"pageName":"Android_SetPassword",
		"eventExecuted":"SelfEnroll_OtherChannels_Submit",	
		
	<mba:if test="${NewChannels.contains('S')}">
	
		"pwdFields":"<mba:out name="PWD_FIELDS" object="cache"/>",
	     "weakPwdRule":"<mba:out name="WEAK_PWD_RULE" object="cache"/>",
	     "fairPwdRule":"<mba:out name="FAIR_PWD_RULE" object="cache"/>",
		 "strongPwdRule":"<mba:out name="STRONG_PWD_RULE" object="cache"/>",
		 "vStrongPwdRule":"<mba:out name="VSTRONG_PWD_RULE" object="cache"/>",
		 "minLengthOfPassword":"<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>", 
		"smspassword":"",
		"smspassword_confirm":"",
		
	</mba:if>
	
	<mba:if test="${NewChannels.contains('U')}"> 
	"ussdpin":"",
	"ussdpin_confirm":"",
	</mba:if>
		
	</mba:if>


"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
