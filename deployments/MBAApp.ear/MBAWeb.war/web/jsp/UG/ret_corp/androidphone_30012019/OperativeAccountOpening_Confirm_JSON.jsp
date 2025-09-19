<%@ include file="CommonInclude.jsp" %>

{				
	"processDate":"<mba:out name="PROCESS_DATE" object="cache" />",
	"amount":"<mba:out name="USERENTEREDAMOUNT" object="cache" />",
	"currency":"<mba:out name="USERCHOSENCURRENCYDESC" object="cache" />",
	"accountNumber":"<mba:out name="USERCHOSENACCID" object="cache" entity="ACCOUNTID" />",
	"accountNickName":"<mba:out name="USERCHOSENACCNTNICKNAME" object="cache" />",
	"branchName":"<mba:out name="OPERATIVEBRANCHDESC" object="cache" />",
	"userName":"<mba:out name="USERNAME" object="cache" />",
	"userAddress":"<mba:out name="ADDRESS" object="cache" />",
	"city":"<mba:out name="CITY" object="cache" />",
	"pincode":"<mba:out name="PINCODE" object="cache" />",
	"country":"<mba:out name="COUNTRYNAME" object="cache" />",
	"auth":"<mba:authorization/>",
	<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>

	<mba:if test="${REQUEST_MODE_FLAG eq 'F' ||REQUEST_MODE_FLAG eq 'B' }" >
		"isOnline":"false",
	</mba:if>
	<mba:if test="${REQUEST_MODE_FLAG eq 'O' }" >
		"isOnline":"true",
	</mba:if>
	<mba:if test="${REQUEST_MODE_FLAG eq 'B' }" >
		"isOnline":"true",
	</mba:if>
	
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