<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{

					 "name":"<mba:out object="cache" name="UserName" scope="session"/>",

					"amount":"<mba:out name="AMOUNT" object="cache" />",
				
					"duration":"<mba:out name="DURATION_MONTHS" object="cache" /> Months <mba:out name="DURATION_DAYS" object="cache" /> Days ",
					
					"debitAccount":"<mba:out name="Debit_Account" object="cache" entity="ACCOUNTID"/>",
						
					"accountNickName": "<mba:out value="${ACCOUNT_NICKNAME}"/>", 
				
					"date":"<mba:out name="DATE" object="cache" />",
					
					"idenNumber":"<mba:out name="IDNO" object="cache" />",
					
	

	<mba:set var="branch" value="${cm.cache['Selected_Branch']}"></mba:set> 

	
					"branchName":"<mba:out value="${branch.branchName}" />",
				
					"taxOperative":"<mba:out name="TaxOperative" object="cache" />",
					
					"transType":"<mba:out name="TRANSFER_TYPE" object="cache" />",
					
					"prinicipalMaturity":"<mba:out name="PrincipalMaturity" object="cache" />",

		
					"instructionType":"<mba:out name="INSTRUCTION_TYPE" object="cache" />",
					
				
				
					"frequency":"<mba:out name="INOUTFLOW_DISPLAY" object="cache" />",
					 "requestMode":"${REQUEST_MODE_FLAG}",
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

						"online":"<mba:out value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_ONLINE']}" />",
						"offline":"<mba:out value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_OFFLINE']}" />",
		
	
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
  "mbParam":"<mba:mbparam/>"
}
