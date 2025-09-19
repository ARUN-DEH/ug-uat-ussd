<%@ include file="CommonInclude.jsp" %>
{
							
			<mba:set var="sms" value="SMS"></mba:set>
	   		<mba:set var="email" value="Email"></mba:set>
	   		<mba:set var="fax" value="FAX"></mba:set>
	   		<mba:set var="select" value="SELECT"></mba:set>
"notificationDetailsList":[
			<mba:forEach items="${ValueObject7}" var="notification" varStatus="rowCounter" begin="0">
				<mba:choose>
			<mba:when test='${rowCounter.last}'>
			{
							<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq select}">
				    		"notificationChannel":"select",
				    					</mba:when>
				    					</mba:choose>
							
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq sms}">
				    	"notificationChannel":"sms",
				    					</mba:when>
				    					</mba:choose>
									
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq email}">
						"notificationChannel":"email",
				    					</mba:when>
				    					</mba:choose>
									
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq fax}">
				    	"notificationChannel":"fax",
				    					</mba:when>
				    					</mba:choose>
								
								"notificationAddress":"<mba:out value="${notification.notificationAddress}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq select}">
				    		"notificationChannel":"select",
				    					</mba:when>
				    					</mba:choose>
							
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq sms}">
				    	"notificationChannel":"sms",
				    					</mba:when>
				    					</mba:choose>
									
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq email}">
						"notificationChannel":"email",
				    					</mba:when>
				    					</mba:choose>
									
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq fax}">
				    	"notificationChannel":"fax",
				    					</mba:when>
				    					</mba:choose>
								
								"notificationAddress":"<mba:out value="${notification.notificationAddress}"/>"
									
				},	
</mba:otherwise>	
			</mba:choose>
			</mba:forEach>
			],
			"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"


		

	}

	
