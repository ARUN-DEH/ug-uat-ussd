<%@ include file="CommonInclude.jsp" %>
{
        "depositAccount":"<mba:out name="Deposit_Account" object="cache" entity="ACCOUNTID"/>",
        "renewalDisplay":"<mba:out name="RENEWAL_DISPLAY" object="cache" />",
				
	<mba:set var="redeem" value="${Redeem_Account}"></mba:set>   
	<mba:set var="transferTo" value="${TransferTo}"></mba:set> 
    <mba:set var="dummyVal" value="NULL"></mba:set>
    

	   <mba:choose>
	   <mba:when test="${not empty (redeem)}">
		
		"redeemAccount":"<mba:out name="Redeem_Account" object="cache" entity="ACCOUNTID"/>",
		 "transferTo":"Account",
		
	  </mba:when>
	  </mba:choose>
	  
	   
		 "durationMonths":"<mba:out name="DURATION_MONTHS" object="cache" />",
		 "durationDays":" <mba:out name="DURATION_DAYS" object="cache" />",
	     "instructionType":" <mba:out name="INSTRUCTION_TYPE" object="cache" />",
	     "inOutFlow":"<mba:out name="INOUTFLOW_DISPLAY" object="cache" />",
		 
	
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
				
	"auth":"<mba:authorization/>",
	<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
	
    <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_ONLINE']}" />
    <c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_OFFLINE']}" />
	
	
	"online":"<mba:out name="FDR_ONLINE" object="cache" />",
	"offline":"<mba:out name="FDR_OFFLINE" object="cache" />",
    "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"  
	
}