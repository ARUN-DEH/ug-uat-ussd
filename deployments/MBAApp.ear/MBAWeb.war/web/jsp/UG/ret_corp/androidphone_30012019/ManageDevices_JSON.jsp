<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="cdeviceIDX" name="cdeviceIDX" />
{

 "deviceDetails" :[
						<mba:forEach items="${DEVICE_LIST}" var="device" varStatus="position">
						{
							"index":"<mba:out value="${position.index}" />",						
							"deviceName":"<mba:out value="${device[1]}" />",						
							"deviceId":"<mba:out value="${device[2]}" />",
						<mba:choose>
						<mba:when test="${cdeviceIDX == position.index}">
							"isLoggedIn":true
						</mba:when>
						<mba:otherwise>
							"isLoggedIn":false
						</mba:otherwise>
						</mba:choose>		
						}
						<mba:if test="${!position.last}">
						,	
						</mba:if>
				</mba:forEach>
		],
		
		"sessKey" :"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
}		
