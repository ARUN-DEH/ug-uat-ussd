<%@ include file="CommonInclude.jsp" %>
{			<mba:choose>
			<mba:when test="${not empty isActivatedUser && isActivatedUser eq 'true'}">
				"isActivatedUser":true,
			</mba:when>
			<mba:otherwise>
			<mba:cget name="R_ACTIVATION" var="R_ACTIVATION" />	
			<mba:cget var="activeDeviceCount" name="USER_ACTIVATED_DEVICE_COUNT" />
			<mba:cget var="maxActiveDeviceCount" name="MAX_ACTIVE_DEVICES" />			
			"maxDeviceCount":"${maxActiveDeviceCount}",
			"userActivatedDeviceCount":"${activeDeviceCount}",
			"isMBUser":"True",
			<mba:fpmtc property="regenerateOTPTimeoutInSeconds" fileName="mBanking.properties"/>
			"regenerateOTPTimeoutInSeconds":<mba:out name="regenerateOTPTimeoutInSeconds" object="cache"/>,
			"SMSOTP":"<mba:out name="SMS_ON_SCREEN" object="cache"/>",	
			</mba:otherwise>
			</mba:choose>	
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"mbParam":"<mba:mbparam/>"
}

	
