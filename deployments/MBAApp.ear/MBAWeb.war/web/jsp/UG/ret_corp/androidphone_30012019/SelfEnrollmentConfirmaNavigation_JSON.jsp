<%@ include file="CommonInclude.jsp" %>
{
<mba:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<mba:cget name="SECTIONID" var="flag" />
	<mba:choose>
		<mba:when test="${flag eq 'LGOTP'}">
			"authMode":"LGOTP",
			<mba:fpmtc property="regenerateOTPTimeoutInSeconds" fileName="mBanking.properties"/>
			"regenerateOTPTimeoutInSeconds":<mba:out name="regenerateOTPTimeoutInSeconds" object="cache"/>,
			"SMSOTPMessage":"<mba:out name="SMS_ON_SCREEN" object="cache"/>",
		</mba:when>
		<mba:when test="${flag eq 'LGCC' && buildtype ne 'OTP'}">
			"authMode":"LGCC",
		</mba:when>
		<mba:when test="${flag eq 'LGDC' && buildtype ne 'OTP'}">
			"authMode":"LGDC",
		</mba:when>
		<mba:when test="${flag eq 'LGCC' && buildtype eq 'OTP'}">
			"authMode":"LGOTP_LGCC",
			<mba:fpmtc property="regenerateOTPTimeoutInSeconds" fileName="mBanking.properties"/>
			"regenerateOTPTimeoutInSeconds":<mba:out name="regenerateOTPTimeoutInSeconds" object="cache"/>,
			"SMSOTPMessage":"<mba:out name="SMS_ON_SCREEN" object="cache"/>",
		</mba:when>
		<mba:when test="${flag eq 'LGDC' && buildtype eq 'OTP'}">
			"authMode":"LGOTP_LGDC",
			<mba:fpmtc property="regenerateOTPTimeoutInSeconds" fileName="mBanking.properties"/>
			"regenerateOTPTimeoutInSeconds":<mba:out name="regenerateOTPTimeoutInSeconds" object="cache"/>,
			"SMSOTPMessage":"<mba:out name="SMS_ON_SCREEN" object="cache"/>",
		</mba:when>
	</mba:choose>
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
