<%@ include file="CommonInclude.jsp" %>
{
"beneficiaryName":"<mba:out name="BNF_NAME" object="cache"/>",
"beneficiaryNickName":"<mba:out name="BNF_NICK_NAME" object="cache"/>",
"beneficiaryAccountNumber":"<mba:out name="BNF_ACCT_NUMBER" object="cache" entity="PAYEEACCOUNTID"/>",
				
	<mba:if test="${USERTYPE eq '2'}">	
	        "beneficiaryAccessType":"<mba:out name="ACCESS_TYPE" object="cache"/>",			
        </mba:if>
        
"beneficiaryRoutingNo":"<mba:out name="Routing_Num" object="cache"/>",
									
	"beneficiaryNotificationList":[
	<mba:forEach items="${ValueObject8}" var="notificationDetails" varStatus="rowCounter">
			{
					"beneficiaryNotificationChannel":"${notificationDetails.notificationChannel}",
					"beneficiaryNotificationAddress":"${notificationDetails.notificationAddress}"
			}
		${!rowCounter.last ? ',' : ''}			
	</mba:forEach>
	],

	<mba:choose>
	      <mba:when test="${NORULES eq 'N'}">
			      "wfRule":[
			            <mba:forEach items="${WFRULE}" var="rule" varStatus="position">
							<mba:choose>
								<mba:when test='${position.last}'>
									{
							
									"ruleId":"<mba:out value="${rule.ruleId}"/>",							
									"ruleValue":"<mba:out value="${rule.ruleAuthority}"/>",
									"noOfApprovers":"<mba:out value="${rule.noOfApprovers}"/>",
									"followHierarchy":"<mba:out value="${rule.followHierarchyFlag}"/>"
			
									}
								</mba:when>
								<mba:otherwise>
									{
									
									"ruleId":"<mba:out value="${rule.ruleId}"/>",							
									"ruleValue":"<mba:out value="${rule.ruleAuthority}"/>",
									"noOfApprovers":"<mba:out value="${rule.noOfApprovers}"/>",
									"followHierarchy":"<mba:out value="${rule.followHierarchyFlag}"/>"
									
									},
								</mba:otherwise>				
							</mba:choose>
			           </mba:forEach>
			      ],
	     	 "selectRule":"<mba:set var="selectedRule" value="${WFRULE[WFRULEINDEX]}"></mba:set>",
		     "ruleAuthority": [{
	                       "rules": [{
	                                       "ruleId": "<mba:out value="${selectedRule.ruleId}"></mba:out>",
	                                       "ruleValue": "<mba:out value="${selectedRule.ruleAuthority}"></mba:out>",
	                                       "noOfApprovers": "<mba:out value="${selectedRule.noOfApprovers}"></mba:out>",
	                                       "followHierarchy": "<mba:out value="${selectedRule.followHierarchyFlag}"></mba:out>"
	                       }]
	          }],
	      	"userRoleDetails":[
	      	<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
	         {
				<mba:choose>
					<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">                           
						"roleDetailDesc":"<mba:out value="${roleDetails[0].roleDesc}" />",
					</mba:when>
					<mba:otherwise>
						"roleDetailDesc":"Select User",
					</mba:otherwise>
				</mba:choose>
				"userRole":[
				{
					"userId":"ALL",
				 	"userRoleDesc":"ALL ROLE",
				  	"userIdValue":"ALL"
				},
					<mba:forEach items="${roleDetails}" var="role" varStatus="position">
					{
						<mba:choose>
							<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
								"userId":"<mba:out value="${role.userId}" />",
							</mba:when>
							<mba:otherwise>
								"userId":"<mba:out value="${role.userId}-${role.roleDesc}" />",
								"userRoleDesc":"<mba:out value="${role.roleDesc}" />",
							</mba:otherwise>
						</mba:choose>
						"userIdValue":"<mba:out value="${role.userId}" />"
					}                 
						${!position.last ? ',' : ''}
					</mba:forEach>
				]
			}
				${!rowCounter.last ? ',' : ''}
			</mba:forEach>
	       ],
	                  </mba:when>
	</mba:choose>
	
		"confirmPageData" : [
				   
	                   
	                   "ID_BILLER:<mba:out name="BNF_NAME" object="cache"/>",
	                   "ID_NICK_NAME:<mba:out name="BNF_NICK_NAME" object="cache"/>",
	                   "ID_ACCOUNT_NUMBER:<mba:out name="BNF_ACCT_NUMBER" object="cache" entity="PAYEEACCOUNTID"/>"
				     
					   	
					   
					], 
				
"auth":"<mba:authorization/>",	

<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>		
	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}
