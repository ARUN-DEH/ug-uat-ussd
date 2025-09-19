<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{		
"notificationDetailsList":[
			<mba:forEach items="${ValueObject7}" var="notification" varStatus="rowCounter" begin="0">
			{						<mba:choose>
			
				    					<mba:when test="${cfn:containsIgnoreCase(notification.notificationChannel, 'sms')}">
				    							"notificationChannel":"sms",
				    					</mba:when>
									
				    					<mba:when test="${cfn:containsIgnoreCase(notification.notificationChannel, 'email')}">
												"notificationChannel":"email",
				    					</mba:when>

				    					<mba:when test="${cfn:containsIgnoreCase(notification.notificationChannel, 'fax')}">
				    								"notificationChannel":"fax",
				    					</mba:when>
				    					
				    					<mba:otherwise>
				    								"notificationChannel":"",
				    					</mba:otherwise>
				    			</mba:choose>
								<mba:choose>
								<mba:when test="${notification.notificationAddress ne null}">
								    "notificationAddress":"<mba:out value="${notification.notificationAddress}"/>"
				                 </mba:when>
				                  <mba:otherwise>
				                     "notificationAddress":""
							      </mba:otherwise>
			                    </mba:choose>
			}${!rowCounter.last ? ',' : ''}
			</mba:forEach>
],			
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}