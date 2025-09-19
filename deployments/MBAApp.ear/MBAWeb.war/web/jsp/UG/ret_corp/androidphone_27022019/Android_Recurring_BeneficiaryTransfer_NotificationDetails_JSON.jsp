<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
			<mba:set var="sms" value="SMS"></mba:set>
	   		<mba:set var="email" value="Email"></mba:set>
	   		<mba:set var="fax" value="FAX"></mba:set>
	   		
	"notificationDetailsList":[
			<mba:forEach items="${ValueObject7}" var="notification" varStatus="rowCounter" begin="0">
						{
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq sms}">
				    						"notificationChannel":"sms",
				    					</mba:when>
									
				    					<mba:when test="${notification.notificationChannel eq email}">
				    						"notificationChannel":"email",	
				    					</mba:when>
									
				    					<mba:when test="${notification.notificationChannel eq fax}">
				    						"notificationChannel":"fax",	
				    					</mba:when>
				    					
				    					<mba:otherwise>
				    						"notificationChannel":"",
				    					</mba:otherwise>
				    					
				    					</mba:choose>
											"notificationAddress":"<mba:out value="${notification.notificationAddress}"/>"
							}${!rowCounter.last ? ',' : ''}
			</mba:forEach>
			],
			
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}

	
