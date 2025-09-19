<%@ include file="CommonInclude.jsp"%>
{
	<mba:choose>
	<mba:set value="${sessionScope['NEWACCOUNTID']}" var="NEWACCOUNTID"></mba:set>
		<mba:when test="${ not empty NEWACCOUNTID }">            
 				 "accountNumber":"<mba:out value="${NEWACCOUNTID}" entity="ACCOUNTID" />",
 				"accountNickName": "",		
	    </mba:when>
	<mba:otherwise>
		"accountNumber": "<mba:out value="${ValueObject1[account_input2].accountNumber}" entity="ACCOUNTID" />",
		"accountNickName": "<mba:out value="${ValueObject1[account_input2].accountNickName}"  />",
	</mba:otherwise>
	</mba:choose>
	
	"nameOnCard":"<mba:out name="name_on_card_input" object="cache" />",
	"cardType":"${CRTP[card_type_input].description }",
	"requestMode":"${REQUEST_MODE_FLAG}",
	"auth":"<mba:authorization/>",
	<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>

	<mba:choose>
					<mba:when test="${NORULES eq 'N'}">
					
					<mba:set var="selectedRule" value="${WFRULE[0]}"></mba:set>  
	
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
	
	

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
 
}