<%@include file="CommonInclude.jsp" %>
{
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

	
			"userIDWlt":"<mba:out name="USER_ID_WLT" object="cache" />",
			"firstName":"<mba:out name="FIRST_NAME" object="cache" />",
			"middleName":"<mba:out name="MIDDLE_NAME" object="cache" />",
			"lastName":"<mba:out name="LAST_NAME" object="cache" />",
			"mobileNO":"<mba:out name="MOBILE_NO" object="cache" />",
			"phoneNO":"<mba:out name="PHONE_NO" object="cache" />",
		
						
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}