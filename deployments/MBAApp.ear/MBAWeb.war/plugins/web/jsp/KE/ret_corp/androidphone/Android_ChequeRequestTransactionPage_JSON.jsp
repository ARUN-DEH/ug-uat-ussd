<%@ include file="CommonInclude.jsp" %>
{
					"accountNo":"<mba:out name="AccountIDCHK" object="cache" entity="ACCOUNTID"/>",
					"noOfChequeLeaves":"<mba:out name="Leaves" object="cache"/>",
					"accountToBeCharged":"<mba:out name="ChargeAccountIDCHK" object="cache" entity="ACCOUNTID"/>",		
					"name":"<mba:out name="AddresseeName" object="cache"/>",
					"address1":"<mba:out name="Address1" object="cache"/>",
					"address2":"<mba:out name="Address2" object="cache"/>",
					"address3":"<mba:out name="Address3" object="cache"/>",
					"address4":"<mba:out name="Address4" object="cache"/>",
					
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
		
	"selectRule":"<mba:set var="selectedRule"
					value="${WFRULE[WFRULEINDEX]}"></mba:set>",
	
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
				 	"selectUser":"Select User",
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

					"auth":"<mba:authorization/>",
					<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
					"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
					"mbParam": "<mba:mbparam />"
					}