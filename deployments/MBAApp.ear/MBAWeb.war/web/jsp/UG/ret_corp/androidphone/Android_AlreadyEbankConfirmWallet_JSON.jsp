<%@ include file="CommonInclude.jsp" %>
{
<mba:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

<mba:set var="channels" value="${INDIVIDUAL_IDS}"/>	
<mba:set var="ShowSuccess" value="${SHOW_SUCCESS_PAGE}"/>

<mba:choose>

	<mba:when test="${channels.containsKey('G')}">	
			
			"errorMessage":"User is already registered to Wallet channel. Please click below to login with your credentials",
			
	</mba:when>	
	
			<mba:otherwise>
			
			"userIDWlt":"<mba:out name="USER_ID_WLT" object="cache" />",
			"firstName":"<mba:out name="FIRST_NAME" object="cache" />",
			"middleName":"<mba:out name="MIDDLE_NAME" object="cache" />",
			"lastName":"<mba:out name="LAST_NAME" object="cache" />",
			"mobileNO":"<mba:out name="MOBILE_NO" object="cache" />",
			"phoneNO":"<mba:out name="PHONE_NO" object="cache" />",
			</mba:otherwise>
</mba:choose>

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}